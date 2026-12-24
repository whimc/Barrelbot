"""Create a dormant 1.20.4 puzzle and upgrade the same throwaway world to 26.3."""
import argparse
import shutil
import tempfile
from pathlib import Path

from gameplay import BB, BOT, MANAGER, manager
from server import Server

INSTRUCTOR = "@e[type=item_display,tag=whimc.instructor,limit=1]"
FUNCTION = "@e[type=item_display,tag=whimc.function_display,limit=1]"


def create(s, pack):
    def book(name):
        path = pack / "data/whimc/functions/barrelbot/instructions" / name / "give.mcfunction"
        return path.read_text().split("give @s ")[1].strip()

    s.batch("fill 6 199 6 12 199 12 stone",
            f"execute positioned 10 200 9 rotated 0 0 run function {BB}dev/spawn_manager",
            f"execute positioned 8 200 9 rotated 0 0 run function {BB}dev/spawn_bot",
            *(f"item replace block 8 200 9 container.{i} with {book(name)}"
              for i, name in enumerate(["move_forward", "turn_left", "move_forward"])),
            "setblock 7 199 8 lime_concrete",
            f"execute positioned 9 200 10 run function {BB}block/instructor/initialize",
            "item replace block 9 200 10 container.0 with " + book("move_forward"),
            "item replace block 9 200 10 container.3 with " + book("turn_right"),
            f"execute as {INSTRUCTOR} at @s run function {BB}no_smuggle/define_items",
            f"execute positioned 9 200 11 run function {BB}dev/create_function",
            "item replace block 9 200 11 container.0 with " + book("move_forward"),
            """data modify storage whimc:storage item set value {id:"minecraft:paper",Count:1b,tag:{display:{Name:'{"text":"Stride"}'}}}""",
            f"execute as {FUNCTION} at @s run function {BB}functions/interact/swap_item",
            "setblock 11 200 9 chest",
            """item replace block 11 200 9 container.0 with paper{display:{Name:'{"text":"Stride"}'}}""",
            "item modify block 11 200 9 container.0 whimc:barrelbot/set_function_item",
            'data modify storage whimc:storage puzzle_names set value [{puzzle_id:1,Name:"Test Puzzle"}]')


def verify(s):
    s.check("dormant puzzle and name", f"if entity {MANAGER}", f"if entity {BOT}",
            f"if entity {INSTRUCTOR}", f"if entity {FUNCTION}",
            'if data storage whimc:storage puzzle_names[{Name:"Test Puzzle"}]',
            "unless entity @e[tag=whimc.barrelbot.puzzle_manager.active]")
    s.check("original program and supplies", "if block 10 200 9 stone_button",
            "if data block 8 200 9 Items[2]", "if data block 9 200 10 Items[1]")
    if not s.classic:
        s.check("converted instructions and models",
                'if data block 8 200 9 Items[0].components."minecraft:custom_data".barrelbot{instruction:"move_forward"}',
                'if data block 8 200 9 Items[0].components."minecraft:custom_model_data".floats[0]',
                f'if data entity {BOT} item.components."minecraft:custom_model_data".floats[0]',
                'if data block 9 200 10 Items[0].components."minecraft:custom_data".barrelbot.puzzle_item')
    s.batch(manager("start_execution"))
    s.check("execution display", "if entity @e[tag=whimc.execution_display_cursor]",
            "if entity @e[tag=whimc.execution_display_item]")
    s.batch(manager("step"))
    s.check("advance", "if block 8 200 8 barrel", "if block 8 200 9 air")
    s.batch(manager("step"), manager("step"))
    s.check("reach goal", "if block 7 200 8 barrel", "if entity @e[tag=whimc.success]")
    s.batch(manager("stop_execution"))
    s.check("reset", "if block 8 200 9 barrel", "if data block 8 200 9 Items[2]",
            "unless entity @e[tag=whimc.execution_display]", "unless entity @e[tag=whimc.success]")
    if not s.classic:
        s.batch("data modify block 8 200 9 Items set value []",
                "item replace block 8 200 9 container.0 from block 11 200 9 container.0",
                manager("start_execution"), manager("step"))
        s.check("invoke legacy function", "if block 8 200 8 barrel")
        s.batch(manager("stop_execution"), "data modify block 9 200 10 Items set value []",
                manager("reset_puzzle"))
        s.check("full reset restores old Instructor snapshot",
                'if data block 9 200 10 Items[{Slot:0b}].components."minecraft:custom_data".barrelbot.puzzle_item',
                'if data block 9 200 10 Items[{Slot:3b}].components."minecraft:custom_model_data"{floats:[130002.0f]}',
                'if data block 9 200 10 Items[{Slot:3b}].components."minecraft:custom_name"{text:"Turn Right"}')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--classic-jar", type=Path, required=True)
    parser.add_argument("--classic-pack", type=Path, required=True, help="Extracted df395fe data pack")
    parser.add_argument("--classic-java", required=True, help="Path to Java 21 executable")
    parser.add_argument("--jar", type=Path, required=True, help="26.3 vanilla server")
    parser.add_argument("--pack", type=Path, required=True, help="26.3 data pack ZIP")
    parser.add_argument("--eula", type=Path, required=True)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="barrelbot-upgrade-") as directory:
        root = Path(directory)
        shutil.copyfile(args.eula, root / "eula.txt")
        packs = root / "world/datapacks"
        shutil.copytree(args.classic_pack, packs / "barrelbot")
        for classic in (True, False):
            if not classic:
                (packs / "barrelbot").rename(root / "original")
                shutil.copyfile(args.pack, packs / "barrelbot.zip")
            version = "1.20.4" if classic else "26.3"
            print("Running", version)
            s = Server(root, args.classic_jar if classic else args.jar, classic,
                       args.classic_java if classic else "java")
            try:
                s.wait("Done (", 120)
                if not any(f"Starting minecraft server version {version}" in line for line in s.log):
                    raise RuntimeError(f"Expected {version}")
                s.load_chunks()
                s.batch("tick freeze")
                if classic:
                    create(s, packs / "barrelbot")
                verify(s)
                s.batch("tick unfreeze", "save-all flush")
            finally:
                s.close()
            errors = [line for line in s.log if "/ERROR]" in line or "<--[HERE]" in line]
            for line in errors:
                print(line)
            if classic:
                # Known text-display error in the unmodified 1.20.4 pack only.
                errors = [line for line in errors if not line.endswith("Display entityNot a string")]
            if errors or not all(s.results.values()) or s.process.returncode != 0:
                raise SystemExit(f"Failed {version} checks")
            print(f"Passed {len(s.results)} checks on {version}")


if __name__ == "__main__":
    main()
