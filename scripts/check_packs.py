"""Validate data resources and cross-references, then check the actual release ZIPs."""
import json
import re
import zipfile
from pathlib import Path

from package_release import DATA_PACK, RESOURCE_PACK, ROOT, read_version

DATA = DATA_PACK / "data"
CALL = re.compile(r"(?:^|[ /$])function (#?[a-z0-9_.-]+:[a-z0-9_./$()-]+)")
PREDICATE = re.compile(r"(?:predicate[= ]!?)([a-z0-9_.-]+:[a-z0-9_./-]+)")


def require(ok, message):
    if not ok:
        raise ValueError(message)


def target(kind, key, source):
    if "$(" in key:
        return  # Runtime macros are exercised by GameTest.
    if key.startswith("#"):
        kind = "tags/" + kind
        key = key[1:]
    namespace, _, name = key.partition(":")
    if not name:
        name, namespace = namespace, "minecraft"
    extension = ".mcfunction" if kind == "function" else ".json"
    path = DATA / namespace / kind / (name + extension)
    require(path.is_file(), f"{source}: missing {kind} {key}")


def check_data():
    meta = json.loads((DATA_PACK / "pack.mcmeta").read_text())["pack"]
    require(meta["min_format"] == meta["max_format"] == [121, 0], "Expected 26.3 data format 121.0")
    for name in ("load", "tick"):
        target("tags/function", f"minecraft:{name}", DATA)
    count = 0
    for path in DATA.rglob("*"):
        if not path.is_file() or path.name.startswith("."):
            continue
        name = path.relative_to(DATA).as_posix()
        require(re.fullmatch(r"[a-z0-9_./-]+", name), f"Invalid resource path {name}")
        text = path.read_text(encoding="utf-8")
        if path.suffix == ".mcfunction":
            count += 1
            for line in text.splitlines():
                if line.lstrip().startswith("#"):
                    continue
                for key in CALL.findall(line):
                    target("function", key, path)
                for key in PREDICATE.findall(line):
                    target("predicate", key, path)
            continue
        require(path.suffix == ".json", f"Unexpected data file {name}")
        obj = json.loads(text)
        if "/tags/function/" in name:
            require(obj["values"], f"Empty function tag {name}")
            for value in obj["values"]:
                target("function", value, path)
        elif "/advancement/" in name:
            if "function" in obj.get("rewards", {}):
                target("function", obj["rewards"]["function"], path)
        elif "/predicate/" in name or "/item_modifier/" in name:
            require("type" in obj, f"Missing 26.3 type in {name}")
    print(f"Verified data pack and static references across {count} functions.")


def check_archive(source):
    archive = ROOT / "dist" / f"{source.name}_v{read_version()}.zip"
    expected = {p.relative_to(source).as_posix(): p for p in source.rglob("*")
                if p.is_file() and not any(x.startswith(".") for x in p.relative_to(source).parts)}
    expected["LICENSE"] = ROOT / "LICENSE"
    with zipfile.ZipFile(archive) as zipped:
        require(sorted(zipped.namelist()) == sorted(expected), f"Wrong files in {archive}")
        for name, path in expected.items():
            require(zipped.read(name) == path.read_bytes(), f"Stale {name} in {archive}")
    print(f"Verified {archive.name} ({len(expected)} files).")


if __name__ == "__main__":
    check_data()
    for pack in (DATA_PACK, RESOURCE_PACK):
        check_archive(pack)
