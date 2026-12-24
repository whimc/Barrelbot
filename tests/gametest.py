"""Run shared scenarios via Minecraft's built-in GameTest runner (no network listener)."""
import argparse
import json
import shutil
import subprocess
import tempfile
from pathlib import Path

from gameplay import puzzles


class Scenarios:
    """Compile the same operations as the interactive server test into a test environment."""

    classic = False

    def __init__(self):
        self.commands = []
        self.assertions = {}

    def batch(self, *commands):
        # Setup runs synchronously in one tick, so no freeze/unfreeze is necessary.
        self.commands.extend(c for c in commands if c not in ("tick freeze", "tick unfreeze"))

    def check(self, name, *conditions):
        marker = f"BB_PASS_{len(self.assertions)}!"
        self.assertions[marker] = name
        self.commands.append(f"execute {' '.join(conditions)} run say {marker}")

    def write(self, packs):
        root = packs / "fixture/data/bbtest"
        for folder in ("function", "test_environment", "test_instance"):
            (root / folder).mkdir(parents=True)
        (packs / "fixture/pack.mcmeta").write_text(json.dumps({"pack": {
            "min_format": [121, 0], "max_format": [121, 0], "description": "Test fixture"}}))
        (root / "function/run.mcfunction").write_text("\n".join(self.commands) + "\n")
        (root / "test_environment/puzzles.json").write_text(json.dumps({
            "type": "minecraft:function", "setup": "bbtest:run"}))
        # The empty test hosts the environment. Every gameplay assertion must also
        # produce its own server message below, even when the host test passes.
        (root / "test_instance/puzzles.json").write_text(json.dumps({
            "type": "minecraft:function", "environment": "bbtest:puzzles", "required": True,
            "function": "minecraft:always_pass", "structure": "minecraft:empty",
            "max_ticks": 1, "setup_ticks": 1}))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jar", required=True, type=Path)
    parser.add_argument("--pack", required=True, type=Path)
    args = parser.parse_args()
    cases = Scenarios()
    puzzles(cases)
    with tempfile.TemporaryDirectory(prefix="barrelbot-gametest-") as directory:
        packs = Path(directory) / "packs"
        cases.write(packs)
        shutil.copyfile(args.pack, packs / "barrelbot.zip")
        result = subprocess.run(
            ["java", "-Xmx1500M", "-DbundlerMainClass=net.minecraft.gametest.Main",
             "-jar", str(args.jar.resolve()), "--packs", str(packs), "--tests", "bbtest:puzzles"],
            cwd=directory, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=120)
    failures = [name for marker, name in cases.assertions.items() if marker not in result.stdout]
    if failures or result.returncode or "/ERROR]" in result.stdout or "GAME TESTS COMPLETE" not in result.stdout:
        print(result.stdout)
        raise SystemExit(f"GameTest failed. Missing successful assertions: {failures}")
    print(f"Minecraft 26.3 confirmed {len(cases.assertions)} gameplay cases on the packaged data pack.")


if __name__ == "__main__":
    main()
