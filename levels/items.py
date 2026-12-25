"""Commands shared by the Barrelbot course generators. All positions are block coordinates."""
from __future__ import annotations

import json
from functools import lru_cache
from pathlib import Path

BB = "whimc:barrelbot/"
PUZZLE_ID = "whimc.barrelbot.puzzle_id"
TYPE_ID = "whimc.barrelbot.puzzle_type_id"
INSTRUCTIONS = (Path(__file__).resolve().parents[1] / "build" / "barrelbot_data_pack"
                 / "data" / "whimc" / "function" / "barrelbot" / "instructions")


def template(instruction):
    if instruction == "loop/give_infinite":
        path = INSTRUCTIONS / "loop/give_infinite.mcfunction"
    else:
        path = INSTRUCTIONS / instruction / "give.mcfunction"
    return path.read_text(encoding="utf-8").strip()


@lru_cache(maxsize=None)
def book(instruction: str, **args) -> str:
    """Read the v16 /give template, keeping its model, name, lore and instruction data."""
    command = template(instruction)
    for key, value in args.items():
        escaped = json.dumps(str(value), ensure_ascii=False)[1:-1]
        command = command.replace("$(" + key + ")", escaped)
    command = command.removeprefix("$")
    if not command.startswith("give @s book[") or not command.endswith("] 1") or "$(" in command:
        raise ValueError(f"Unexpected or incomplete instruction template for {instruction}")
    return command.removeprefix("give @s ").removesuffix(" 1")


def put(x, y, z, slot, item, count=1) -> str:
    """Set a numbered slot in an existing barrel or box."""
    if not 0 <= slot < 27 or not 1 <= count <= 64:
        raise ValueError(f"Invalid slot {slot} or stack size {count} at {x} {y} {z}")
    return f"item replace block {x} {y} {z} container.{slot} with {item} {count}"


def at_manager(x, y, z) -> str:
    """Prefix a command to run as the manager at one button, even with adjacent puzzles."""
    return (f"execute positioned {x + 0.5} {y + 0.5} {z + 0.5} "
            "as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=..0.1,limit=1] at @s run ")


def manager(x, y, z, name: str, bounds: dict) -> list[str]:
    """Allocate a fresh puzzle and type through Barrelbot, then register its final bounds."""
    run = at_manager(x, y, z)
    box = json.dumps(bounds, separators=(",", ":"))
    label = json.dumps({"Name": name}, ensure_ascii=False)
    return [
        f"execute positioned {x} {y} {z} rotated 0 0 run function {BB}dev/spawn_manager",
        run + "execute on passengers if entity @s[tag=whimc.barrelbot.puzzle_storage] "
              "run data modify entity @s data.bounding_box set value " + box,
        run + "data modify storage whimc:storage puzzle_names append value " + label,
        run + "execute store result storage whimc:storage puzzle_names[-1].puzzle_id int 1 "
              "run scoreboard players get @s " + TYPE_ID,
        run + f"function {BB}puzzle_instance/register",
        run + f"function {BB}manager/refresh_label",
    ]


def instructor(x, y, z, stacks, yaw=0) -> list[str]:
    """Place a yellow box and fill (slot, item, count) stacks. Call save_supplies after stocking."""
    commands = [f"execute positioned {x} {y} {z} rotated {yaw} 0 run function {BB}block/instructor/initialize"]
    used = set()
    for slot, item, count in stacks:
        if slot in used:
            raise ValueError(f"Duplicate Instructor slot {slot} at {x} {y} {z}")
        used.add(slot)
        commands.append(put(x, y, z, slot, item, count))
    return commands


def save_supplies(x, y, z) -> list[str]:
    """Bind and snapshot all Instructor items inside the puzzle at this button."""
    run = at_manager(x, y, z)
    return [
        run + f"function {BB}manager/assign_instructors",
        run + f"function {BB}dev/save_instructors with storage whimc:macro Pos",
    ]


# A Scout call is linked using the same paper and item modifier as the interactive editor.
_SCOUT = ('data modify storage whimc:storage item set value '
          '{id:"minecraft:paper",count:1,components:{"minecraft:custom_name":"Scout",'
          '"minecraft:enchantment_glint_override":true}}')
_PAD = "align xyz positioned ~ ~ ~1 if entity @a[gamemode=!spectator,dx=0,dy=0,dz=0]"
_CODES = {
    "F": "move_forward", "L": "turn_left", "R": "turn_right", "E": "end_code_block",
    "?": "if_block", "H": "grab_cake", "M": "mine_ice",
}


def stack(token: str) -> tuple[str, int]:
    """Translate a program token to an item and stack size. A number is one stacked counter."""
    if token.isdigit():
        return book("counter_loop"), int(token)
    if token == "PAD":
        return book("if", condition=_PAD, description="Player on pad behind me"), 1
    if token == "S":
        return "minecraft:stone", 1
    if token == "W":
        return "minecraft:oak_planks", 1
    if token == "C":
        return 'minecraft:paper[minecraft:custom_name="Scout"]', 1
    return book(_CODES[token]), 1


def fill_program(x, y, z, sequence: str) -> list[str]:
    """Replace the program in an existing bot or function, preserving token order."""
    commands = [f"data modify block {x} {y} {z} Items set value []"]
    for slot, token in enumerate(sequence.split()):
        commands.append(put(x, y, z, slot, *stack(token)))
        if token == "C":
            commands.extend([_SCOUT, f"item modify block {x} {y} {z} container.{slot} {BB}set_function_item"])
    return commands


def named_scout(x, y, z) -> list[str]:
    """Create an editable function with a linked Scout paper and name display."""
    return [
        f"execute positioned {x} {y} {z} run function {BB}dev/create_function",
        _SCOUT,
        f"execute positioned {x + 0.5} {y + 1.5} {z + 0.5} "
        "as @e[type=item_display,tag=whimc.function_display,distance=..0.01,limit=1] "
        f"at @s run function {BB}functions/interact/swap_item",
    ]


def lock_bot(x, y, z) -> list[str]:
    """Apply the wand's permanent lock to a preset program."""
    return [
        f"execute positioned {x + 0.5} {y + 0.5} {z + 0.5} "
        "as @e[type=item_display,tag=whimc.barrelbot,distance=..0.01,limit=1] "
        f"at @s run function {BB}editor/edit_wand/edit_mode/pages/lock_bot/nested_execute_0",
    ]


def guard(x, y, z) -> list[str]:
    """A locked check-in bot moves north only if someone stands on the pad to its south."""
    return [
        f"execute positioned {x} {y} {z} rotated 0 0 run function {BB}dev/spawn_bot",
        *fill_program(x, y, z, "PAD F E"),
        *lock_bot(x, y, z),
    ]
