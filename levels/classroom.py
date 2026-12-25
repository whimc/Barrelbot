"""Build the classroom in a new, disposable vanilla server. Never imports an existing save."""
from __future__ import annotations

import argparse
import gzip
import hashlib
import io
import json
import re
import shutil
import sys
import tempfile
import time
import zipfile
from contextlib import contextmanager
from pathlib import Path

import lab
import maryville
import menu
import playtest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT / "scripts"))
sys.path.insert(0, str(ROOT / "tests"))
from package_release import package_release, read_version
from server import Server

NAME = "Barrelbot Classroom"
OUTPUT = HERE / "Barrelbot-Classroom-26.3.zip"
AREA = "2080 2224 2344 2340"
TRAVEL = "courses.zip"
RESOURCES = "resourcepacks/resources.zip"
DATA = f"barrelbot_data_pack_v{read_version()}.zip"
FLAT = {"biome": "minecraft:plains", "lakes": False, "features": False, "structure_overrides": [],
        "layers": [{"block": "minecraft:" + b, "height": n} for b, n in
                   [("bedrock", 1), ("stone", 64), ("dirt", 2), ("grass_block", 1)]]}


def course_files(builders, tick=False):
    content = {"pack.mcmeta": json.dumps({"pack": {"min_format": [121, 0], "max_format": [121, 0],
                                                  "description": "Barrelbot Classroom | Java 26.3"}}),
               "LICENSE": (ROOT / "LICENSE").read_text(encoding="utf-8")}
    if tick:
        content["data/minecraft/tags/function/tick.json"] = '{"values":["barrelcourse:tick"]}'

    def emit(name, lines):
        filename = f"data/barrelcourse/function/{name}.mcfunction"
        if filename in content or not re.fullmatch(r"[a-z0-9_/]+", name):
            raise ValueError(name)
        content[filename] = "\n".join(lines) + "\n"

    for build in builders:
        build(emit)
    return content


def course_pack(builders, tick=False):
    content = course_files(builders, tick)
    buffer = io.BytesIO()
    with zipfile.ZipFile(buffer, "w") as pack:
        for name, text in sorted(content.items()):
            pack.writestr(zipfile.ZipInfo(name), text.encode(), compress_type=zipfile.ZIP_DEFLATED)
    return buffer.getvalue()


@contextmanager
def running(directory, args):
    """Test harness binds only to loopback and allowlists only synthetic profiles."""
    settings = (f"level-name={NAME}\nlevel-type=minecraft:flat\ngenerate-structures=false\n"
                f"generator-settings={json.dumps(FLAT)}\ngamemode=creative\n")
    shutil.copyfile(args.eula, directory / "eula.txt")
    server = Server(directory, args.jar, False, level_properties=settings, players=("barreltester", "partner"))
    try:
        server.wait("Done (", timeout=75)
        if not any("Starting minecraft server version 26.3" in line for line in server.log):
            raise RuntimeError("Expected a vanilla Minecraft 26.3 server")
        server.batch("forceload add " + AREA)
        loaded = " ".join(f"if loaded {x} 4 {z}" for x in range(2080, 2345, 16) for z in range(2224, 2341, 16))
        server.check("loaded both courses", loaded, timeout=60)
        if not all(server.results.values()):
            raise RuntimeError("Not all course chunks loaded")
        time.sleep(.5)
        yield server
        server.batch("forceload remove " + AREA, "save-all flush")
    except Exception:
        print("\n".join(server.log[-16:]), file=sys.stderr)
        raise
    finally:
        server.close()
        errors = [line for line in server.log if "/ERROR]" in line or
                  "Command execution stopped due to limit" in line or "<--[HERE]" in line]
        if errors or server.process.returncode:
            raise RuntimeError(f"Server exit {server.process.returncode}\n" + "\n".join(errors[:8]))


def verify(server):
    """Require a separate positive response for every station, both before and after saving."""
    checks = list(maryville.verify()) + lab.verify()
    response = server.batch(*checks)
    missing = [c.split()[-1] for c in checks if not re.search(r"\] " + c.split()[-1] + "$", response, re.M)]
    if missing or len(checks) != 25:
        raise RuntimeError(f"Missing board checks: {missing}")
    print("Verified 13 Maryville and 12 Lab stations.")


def install(directory, args):
    save = directory / NAME
    packs = save / "datapacks"
    packs.mkdir(parents=True)
    data, assets = package_release(read_version(), directory)
    shutil.copyfile(data, packs / DATA)
    (packs / TRAVEL).write_bytes(course_pack([menu.build], tick=True))
    (packs / "build.zip").write_bytes(course_pack([maryville.build, lab.build]))
    with running(directory, args) as s:
        s.batch("gamerule minecraft:advance_time false", "gamerule minecraft:advance_weather false",
                "gamerule minecraft:spawn_mobs false", "gamerule minecraft:respawn_radius 0",
                "time set noon", "weather clear", "setworldspawn 2096 4 2334 180 11",
                "scoreboard objectives add courses trigger", "scoreboard objectives add course_wait dummy")
        s.check("fresh flat surface", "if block 2096 3 2330 grass_block if block 2096 4 2330 air")
        if not all(s.results.values()):
            raise RuntimeError("Unexpected terrain")
        for slug, *_ in maryville.STATIONS:
            s.batch("function barrelcourse:maryville/" + slug)
        s.batch("function barrelcourse:lab/build")
        verify(s)
        s.send('datapack disable "file/build.zip"')
        s.wait("advancements")
        if "file/build.zip" in s.batch("datapack list enabled"):
            raise RuntimeError("Build pack still active")
    (packs / "build.zip").unlink()
    (save / RESOURCES).parent.mkdir(exist_ok=True)
    shutil.copyfile(assets, save / RESOURCES)
    return save


def layout_digest():
    # Hash the generator output before compression so CI can check it on any platform.
    files = course_files([maryville.build, lab.build])
    return hashlib.sha256(json.dumps(files, sort_keys=True).encode()).hexdigest().encode()


def world_files():
    # This list deliberately excludes players, test functions, server config, logs and backups.
    yield "level.dat"
    yield RESOURCES
    yield "datapacks/" + DATA
    yield "datapacks/" + TRAVEL
    for key in ("kmc", "whimc"):
        yield f"data/{key}/command_storage.dat"
    for key in ("custom_boss_events", "game_rules", "random_sequences", "scheduled_events",
                "scoreboard", "stopwatches", "weather", "world_clocks", "world_gen_settings"):
        yield f"data/minecraft/{key}.dat"
    for folder in ("region", "entities", "poi"):
        yield f"dimensions/minecraft/overworld/{folder}/r.4.4.mca"


def write_world(save, dest):
    with zipfile.ZipFile(dest, "w", zipfile.ZIP_DEFLATED) as out:
        out.comment = layout_digest()
        for filename in sorted(world_files()):
            raw = (save / filename).read_bytes()
            if filename == "level.dat":
                # A dedicated server defaults to commands off in singleplayer. Enable teacher tools.
                tag = b"\x01\x00\x0dallowCommands"
                nbt = gzip.decompress(raw)
                if nbt.count(tag + b"\x00") != 1:
                    raise ValueError("Unexpected 26.3 level format")
                raw = gzip.compress(nbt.replace(tag + b"\x00", tag + b"\x01"), mtime=0)
            out.writestr(f"{NAME}/{filename}", raw)


def check_world(path):
    """Offline CI checks for the exact world tree, nested packs and generated course data."""
    with zipfile.ZipFile(path) as world:
        expected = sorted(f"{NAME}/{name}" for name in world_files())
        if sorted(world.namelist()) != expected or world.testzip():
            raise ValueError("Archive contains an unexpected, missing or corrupt world file")
        if world.comment != layout_digest():
            raise ValueError("Layout or supplies changed. Rebuild the classroom.")
        level = gzip.decompress(world.read(f"{NAME}/level.dat"))
        if not all(s in level for s in (b"26.3", b"allowCommands\x01", DATA.encode(), TRAVEL.encode())):
            raise ValueError("Check Minecraft version, teacher commands and active packs")
        for file in (RESOURCES, "datapacks/" + DATA, "datapacks/" + TRAVEL):
            with zipfile.ZipFile(io.BytesIO(world.read(f"{NAME}/{file}"))) as pack:
                if pack.testzip() or "pack.mcmeta" not in pack.namelist() or "LICENSE" not in pack.namelist():
                    raise ValueError(f"Incomplete nested pack: {file}")
                if file.endswith(TRAVEL):
                    files = course_files([menu.build], tick=True)
                    if sorted(pack.namelist()) != sorted(files) or any(
                            pack.read(k) != v.encode() for k, v in files.items()):
                        raise ValueError("Course menu changed. Rebuild the classroom.")
    print("Verified classroom ZIP, layouts, travel menu and bundled packs.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Check the published ZIP without Java")
    parser.add_argument("--jar", type=Path, help="Vanilla Minecraft Java 26.3 server JAR")
    parser.add_argument("--eula", type=Path, help="Your existing server eula.txt")
    args = parser.parse_args()
    if args.check:
        check_world(OUTPUT)
        return
    if not args.jar or not args.eula:
        parser.error("To rebuild, supply --jar and --eula")
    with tempfile.TemporaryDirectory(prefix="barrelbot-courses-") as tmp:
        directory = Path(tmp)
        path = directory / OUTPUT.name
        write_world(install(directory, args), path)
        check_world(path)
        test = directory / "reopen"
        with zipfile.ZipFile(path) as world:
            world.extractall(test)
        (test / NAME / "datapacks/test.zip").write_bytes(course_pack([playtest.build]))
        with running(test, args) as server:
            verify(server)
            playtest.play(server)
        shutil.copyfile(path, OUTPUT)
        print("Wrote", OUTPUT)


if __name__ == "__main__":
    main()
