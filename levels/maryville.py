"""Rebuild one clean classroom copy of each Maryville lesson from relative block plans."""
from __future__ import annotations

import json
from pathlib import Path

import items
import lab

PLANS = Path(__file__).with_name("maryville")
KITS = json.loads((PLANS / "kits.json").read_text(encoding="utf-8"))
GEOMETRY = json.loads((PLANS / "geometry.json").read_text(encoding="utf-8"))

# slug, title, Run button X and Z, student prompt. The button is always at Y=4.
STATIONS = [
    ("1", "First steps", 2096, 2330, "Put four arrows in four slots. Can you reach lime?"),
    ("2", "Turns", 2130, 2330, "Go around the barrier. Turns change direction in place."),
    ("3", "Zigzags", 2164, 2330, "Look for three repeats. Finish on the observer."),
    ("4", "Build a loop", 2198, 2330, "Design a flat route that needs a loop. Swap with a partner."),
    ("5", "Gold signals", 2096, 2292, "Can the floor tell you when to turn? Test for gold."),
    ("if_demo", "IF demo", 2130, 2292, "Watch what happens when the next tile is white. Reset to stop."),
    ("6", "Spiral", 2164, 2292, "Use the color ahead to steer. Reach the observer."),
    ("7", "Design a decision", 2198, 2292, "Build a route that needs a loop and an IF. Trade routes."),
    ("8", "Bridge the gap", 2232, 2292, "Cross the gap to lime. What can the bot place ahead?"),
    ("9", "Laser crossing", 2096, 2254, "Watch the rotating beam. Plan when to cross."),
    ("10", "Laser maze", 2130, 2254, "Avoid all three lasers. Reach the observer."),
    ("11", "Build a challenge", 2164, 2254, "Design a course for a friend. You can even dig down."),
    ("12", "Three routes", 2198, 2254, "Edit the shared function to guide all three bots to lime."),
]


def stock(stack):
    """Translate lesson tokens to new v16 stacks. Never carry an old binding or ID."""
    action = stack.get("instruction")
    if action == "loop":
        if stack["cycles"] == -1:
            return items.book("loop/give_infinite")
        return items.book("loop/counter", cycles=stack["cycles"])
    if action == "if":
        return items.book("if", condition=stack["condition"], description=stack["description"])
    if action == "function":
        name = json.dumps(stack["name"])
        return (f'cake[custom_name={name},enchantment_glint_override=true,'
                f'custom_data={{barrelbot:{{instruction:"function",function_id:{name}}}}}]')
    if action:
        return items.book(action)
    if stack.get("block") == "barrelbot":
        template = items.INSTRUCTIONS.parent / "block/barrelbot/give.mcfunction"
        return template.read_text(encoding="utf-8").strip().removeprefix("give @s ")
    if stack["item"] in {"black_concrete", "white_concrete"}:
        return stack["item"]
    raise ValueError(stack)


def placed(x, z, offset):
    return x + offset[0], 4 + offset[1], z + offset[2]


def slots(container):
    # Gaps in the fire sequence of the laser dispensers are intentional.
    for entry in container:
        yield entry["slot"], stock(entry), entry["count"]


def station(slug, title, x, z, prompt):
    plan, kit = GEOMETRY[slug], KITS[slug]
    left, bottom, back, right, top, front = plan["bounds"]
    label = ("M" + slug + "  " if slug != "if_demo" else "") + title
    # Raised clearance for the editor and a detached panel outside the board.
    bounds = dict(min_x=x + left, min_y=4 + bottom, min_z=z + back,
                  max_x=x + right, max_y=4 + max(3, top), max_z=z + front)
    for x0, y0, z0, x1, y1, z1, material in plan["blocks"]:
        yield f"fill {x+x0} {4+y0} {z+z0} {x+x1} {4+y1} {z+z1} {material}"
    wall = z + back - 3
    yield f"fill {x-6} 4 {wall} {x+6} 9 {wall} deepslate_tiles"
    yield f"fill {x-7} 10 {wall} {x+7} 10 {wall} dark_oak_slab"
    yield f"fill {x-6} 5 {wall} {x+6} 5 {wall} oxidized_cut_copper"
    for offset in (-7, 7):
        yield f"fill {x+offset} 4 {wall} {x+offset} 9 {wall} stripped_spruce_log"
        yield f"setblock {x+offset} 8 {wall+1} ochre_froglight"
    yield lab.panel(x+.5, 8.3, wall+1.08, lab.text_component(label, "#FFDA83", True), 2.1, 280)
    yield lab.panel(x+.5, 6.5, wall+1.08, lab.text_component(prompt), 1.65, 193)
    yield from items.manager(x, 4, z, label, bounds)
    yield (items.at_manager(x, 4, z) + "execute on passengers run data modify entity @s "
           "data.success_function set value " + json.dumps(kit["goal"]))
    for bot in kit["bots"]:
        bx, by, bz = placed(x, z, bot["pos"])
        action = "block/dispenser_bot/initialize" if bot["dispenser"] else "dev/spawn_bot"
        yield (f"execute positioned {bx} {by} {bz} rotated {lab.YAW[bot['facing']]} 0 "
               f"run function {items.BB}{action}")
        for slot, item, count in slots(bot["program"]):
            yield items.put(bx, by, bz, slot, item, count)
        if bot["locked"]:
            yield from items.lock_bot(bx, by, bz)
    for box in kit["functions"]:
        fx, fy, fz = placed(x, z, box["pos"])
        yield f"execute positioned {fx} {fy} {fz} run function {items.BB}dev/create_function"
        cake = {"id": "minecraft:cake", "count": 1, "components": {"minecraft:custom_name": box["name"]}}
        yield "data modify storage whimc:storage item set value " + json.dumps(cake)
        yield (f"execute positioned {fx+.5} {fy+1.5} {fz+.5} "
               "as @e[tag=whimc.function_display,distance=..0.01,limit=1] "
               f"at @s run function {items.BB}functions/interact/swap_item")
        for slot, item, count in slots(box["program"]):
            yield items.put(fx, fy, fz, slot, item, count)
    for box in kit["instructors"]:
        supplies = list(slots(box["stock"]))
        yield from items.instructor(*placed(x, z, box["pos"]), supplies, yaw=lab.YAW[box["facing"]])
    yield from items.save_supplies(x, 4, z)


def build(emit):
    if set(KITS) != set(GEOMETRY) or set(KITS) != {s[0] for s in STATIONS}:
        raise ValueError("Maryville layouts, kits and station list differ")
    for spec in STATIONS:
        emit("maryville/" + spec[0], list(station(*spec)))


def verify():
    for slug, title, x, z, _ in STATIONS:
        kit = KITS[slug]
        conditions = [f"if block {x} 4 {z} stone_button", f"if block {x} 4 {z+4} air",
                      f"if score @s {items.PUZZLE_ID} matches 1..",
                      f"if data entity @s text.extra[0]"]
        for bot in kit["bots"]:
            bx, by, bz = placed(x, z, bot["pos"])
            conditions.append(f"if block {bx} {by} {bz} barrel")
            if bot["locked"]:
                conditions.append(f'if data block {bx} {by} {bz} components."minecraft:lock"')
            for entry in bot["program"]:
                conditions.append(f'if data block {bx} {by} {bz} Items[{{Slot:{entry["slot"]}b}}]')
        for box in kit["instructors"]:
            ix, iy, iz = placed(x, z, box["pos"])
            conditions.extend([f"if block {ix} {iy} {iz} yellow_shulker_box",
                               f"if block {ix} {iy+1} {iz} air",
                               f'if data block {ix} {iy} {iz} Items[0].components."minecraft:custom_data".barrelbot.instructor_id'])
        for box in kit["functions"]:
            fx, fy, fz = placed(x, z, box["pos"])
            conditions.append(f"if data block {fx} {fy} {fz} Items[0]")
        yield (items.at_manager(x, 4, z) + "execute " + " ".join(conditions) +
               f' on passengers if data entity @s data{{success_function:"{kit["goal"]}"}} run say MARY_OK_{slug}')
