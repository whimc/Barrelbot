#!/usr/bin/env python3
"""Check 1.20.4 model compatibility and the current data pack's custom items."""

from __future__ import annotations

import argparse
import json
import os
import re
import struct
import subprocess
import tempfile
import zlib
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
BUILD = SCRIPTS.parent / "build"
PACK = BUILD / "barrelbot_resource_pack"
ASSETS = PACK / "assets"
DATA = BUILD / "barrelbot_data_pack" / "data"


def read(path: Path):
    return json.loads(path.read_text(encoding="utf-8"))


def require(condition, message: str):
    if not condition:
        raise ValueError(message)


def check_png(path: Path):
    """Check every chunk's length and CRC, then check the animation frame indices."""
    data = path.read_bytes()
    require(data.startswith(b"\x89PNG\r\n\x1a\n"), f"Invalid PNG header in {path}")
    start = 8
    while start < len(data):
        length = struct.unpack_from(">I", data, start)[0]
        end = start + 8 + length
        chunk = data[start + 4:end]
        require(end + 4 <= len(data) and zlib.crc32(chunk) == struct.unpack_from(">I", data, end)[0],
                f"Corrupt PNG chunk in {path}")
        start = end + 4
    require(data[12:16] == b"IHDR" and data[-8:-4] == b"IEND", f"Incomplete PNG in {path}")
    metadata = path.with_suffix(".png.mcmeta")
    if metadata.exists():
        width, height = struct.unpack_from(">II", data, 16)
        # Barrelbot's animated faces are vertical strips of square frames.
        animation = read(metadata)["animation"]
        require(height % width == 0, f"Invalid frame dimensions in {path}")
        for frame in animation["frames"]:
            index = frame if isinstance(frame, int) else frame["index"]
            require(0 <= index < height // width, f"Invalid frame {index} in {path}")


def check_models() -> dict[tuple[str, int], str]:
    metadata = read(PACK / "pack.mcmeta")["pack"]
    require(metadata["min_format"] == metadata["max_format"] == [97, 1], "Expected 26.3 resource pack format 97.1")
    for path in ASSETS.rglob("*"):
        require(re.fullmatch(r"[a-z0-9._/-]+", path.relative_to(ASSETS).as_posix()), f"Invalid asset path {path}")
        if path.suffix == ".png":
            check_png(path)
        elif path.suffix in {".json", ".mcmeta"}:
            read(path)

    # A model cannot combine textures from different atlases in 26.3. In
    # particular the dispenser's vanilla furnace sides are on the block atlas.
    sprites = {}
    for atlas in ("items", "blocks"):
        for source in read(ASSETS / f"minecraft/atlases/{atlas}.json")["sources"]:
            require(source["type"] in {"single", "minecraft:single"}, f"Invalid sprite source {source}")
            name = source["resource"]
            require(name not in sprites, f"Duplicate atlas entry for {name}")
            namespace, key = name.split(":")
            require((ASSETS / namespace / "textures" / f"{key}.png").is_file(), f"Missing sprite {name}")
            sprites[name] = atlas

    models = {}
    for item in (ASSETS / "minecraft/items").glob("*.json"):
        dispatch = read(item)["model"]
        require(dispatch["type"] == "minecraft:range_dispatch" and dispatch["index"] == 0
                and dispatch["property"] == "minecraft:custom_model_data", f"Invalid dispatch in {item}")
        kind = "block" if item.stem == "barrel" else "item"
        require(dispatch["fallback"]["model"] == f"minecraft:{kind}/{item.stem}", f"Missing fallback for {item}")
        previous = -1
        for entry in dispatch["entries"]:
            value = entry["threshold"]
            require(isinstance(value, int) and value > previous, f"Invalid or duplicate threshold in {item}")
            previous = value
            require(entry["model"]["type"] == "minecraft:model", f"Invalid model type in {item}")
            name = entry["model"]["model"]
            models[item.stem, value] = name
            namespace, key = name.split(":")
            model = read(ASSETS / namespace / "models" / f"{key}.json")
            parent = model.get("parent")
            if parent and not parent.startswith("minecraft:"):
                base, parent_key = parent.split(":")
                require((ASSETS / base / "models" / f"{parent_key}.json").is_file(), f"Missing parent {parent}")
            textures = model["textures"]
            atlases = set()
            for texture in textures.values():
                if texture.startswith("minecraft:block/"):
                    atlases.add("blocks")
                else:
                    require(texture in sprites, f"{name} missing atlas entry for {texture}")
                    atlases.add(sprites[texture])
            require(len(atlases) == 1, f"{name} mixes item and block textures")
            for element in model.get("elements", []):
                for face in element["faces"].values():
                    slot = face["texture"].removeprefix("#")
                    require(slot in textures, f"{name} missing texture slot {slot}")
    return models


def check_usage(models: dict[tuple[str, int], str]):
    # Snapshot of the overrides in build/ at df395fe, the last 1.20.4 build.
    baseline = read(SCRIPTS / "legacy_models.json")
    for item, overrides in baseline.items():
        for index, expected in overrides.items():
            require(models.get((item, int(index))) == expected, f"Lost {item} {index} -> {expected}")

    # These 1.20 block items and template barriers deliberately use vanilla models.
    vanilla = {("dispenser", 130123), ("shulker_box", 130123), ("yellow_shulker_box", 130000), ("barrier", 129999)}
    carrier = re.compile(r'(?:give @s |with |item:\s*\{id:\s*")(?:minecraft:)?([a-z_]+)(?=\[|")')
    value = re.compile(r'custom_model_data"?\s*[:=]\s*\{floats:\s*\[(\d+)(?:\.0)?f?\]')
    for path in DATA.rglob("*.mcfunction"):
        for line in path.read_text(encoding="utf-8").splitlines():
            if "custom_model_data" not in line or line.lstrip().startswith("#"):
                continue
            item, number = carrier.search(line), value.search(line)
            # A legacy Instructor copies a saved model number at runtime. NBT
            # path reads/writes do not introduce a new item-to-model mapping.
            if not item and 'storage whimc:legacy ' in line:
                continue
            require(item and number, f"Unrecognized custom item in {path}")
            key = item[1], int(number[1])
            require(key in models or key in vanilla, f"No explicit model for {key} in {path}")

    print(f"Verified {len(models)} custom models including {sum(map(len, baseline.values()))} legacy mappings.", flush=True)


def run_client(prism: Path, expected: int):
    """Use only installed artifacts. The headless test never reads a launcher profile."""
    from package_release import zip_pack

    mc = read(prism / "meta/net.minecraft/26.3.json")
    version = next(dep["suggests"] for dep in mc["requires"] if dep["uid"] == "org.lwjgl3")
    lwjgl = read(prism / f"meta/org.lwjgl3/{version}.json")
    jars = []
    for dep in [mc["mainJar"], *mc["libraries"], *lwjgl["libraries"]]:
        group, name, version, *classifier = dep["name"].split(":")
        filename = "-".join([name, version, *classifier]) + ".jar"
        path = prism / "libraries" / group.replace(".", "/") / name / version / filename
        if path.is_file():  # Skip native libraries for other operating systems.
            jars.append(str(path.resolve()))
    with tempfile.TemporaryDirectory() as work:
        archive = Path(work) / "resources.zip"
        zip_pack(PACK, archive)
        subprocess.run(["java", "-Djava.awt.headless=true", "--enable-native-access=ALL-UNNAMED",
                        "-cp", os.pathsep.join(jars), str(SCRIPTS / "ResourceSmoke.java"), str(archive), str(expected)],
                       cwd=work, check=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--prism", type=Path, help="Also test the installed Prism Launcher 26.3 client using Java 25")
    args = parser.parse_args()
    models = check_models()
    check_usage(models)
    if args.prism:
        run_client(args.prism, len(models))
