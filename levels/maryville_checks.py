"""Single-use gameplay probes for a fresh, disposable Maryville deployment."""
from __future__ import annotations

import json

from items import BB, at_manager
from maryville import KITS, STATIONS, placed


# F/L/R = forward/left/right, P = place, C = cake call, . = wait one step.
# [ and 3 start infinite and three-cycle loops, G/B test gold below/black ahead.
# ] closes one IF or loop. The second value is the manager step budget.
ROUTES = {
    "1": ("FFFF", 4),
    "2": ("FF L FFF R FFFF R FFF L FF", 18),
    "3": ("3 F L FF R FF R FF L F ]", 36),
    "5": ("[ F G R ] ]", 22),
    "6": ("[ B R ] F ]", 96),
    # Place Block targets the cell ahead at bot height. Leave a rail beside the bot.
    "8": ("[ F L P R ]", 61),
    "9": ("F L FF R FFFF R FF L FF", 15),
    # Wait off the beam paths, including three repetitions of two empty slots.
    "10": ("..F [ .... FFFF R FF 3 .. ] . L FF R FF ]", 86),
    "12": ("R FF L F R F L FF L F R F L FF R", 59),
}


def _token(entry):
    action = entry.get("instruction")
    if action == "loop":
        return {-1: "[", 3: "3"}[entry["cycles"]]
    if action == "if":
        return {"if block ~ ~-1 ~ gold_block": "G",
                "positioned ~ ~-1 ~ if block ^ ^ ^1 minecraft:black_concrete": "B"}.get(entry["condition"])
    return {"move_forward": "F", "turn_left": "L", "turn_right": "R",
            "place_block": "P", "end_code_block": "]", "function": "C"}.get(action)


def _address(x, z, container):
    return " ".join(map(str, placed(x, z, container["pos"])))


def _load(slug, x, z, kit):
    """Split the real Instructor stacks, preserving their bindings and book conditions."""
    box, = kit["instructors"]
    source = _address(x, z, box)
    supply = {}
    for entry in box["stock"]:
        supply.setdefault(_token(entry), []).extend([entry["slot"]] * entry["count"])

    program, _ = ROUTES[slug]
    if slug == "12":
        # Keep the first F in the shared box. Each bot reuses its starter cake.
        box, = kit["functions"]
        yield from _program(_address(x, z, box), program, source, supply, starter="F")
        lanes = ("FFF C FFFFF C F", "FFF C FFF C FFF", "F C FF C FF C")
        if len(kit["bots"]) != len(lanes):
            raise ValueError("Three lanes need three bots")
        for bot, route in zip(kit["bots"], lanes):
            yield from _program(_address(x, z, bot), route, source, supply, starter="C")
    else:
        bot, = [b for b in kit["bots"] if not b["dispenser"]]
        yield from _program(_address(x, z, bot), program, source, supply)


def _program(dest, route, source, supply, starter=None):
    slots = route.replace(" ", "")
    if len(slots) > 27:
        raise ValueError(f"Program exceeds 27 slots at {dest}")
    reuse = slots.index(starter) if starter else None
    if reuse:
        yield f"item replace block {dest} container.{reuse} from block {dest} container.0"
    for slot, token in enumerate(slots):
        if token == "." or slot == reuse:
            continue
        if not supply.get(token):
            raise ValueError(f"Missing {token} at {source}")
        origin = supply[token].pop()
        yield f"item replace block {dest} container.{slot} from block {source} container.{origin}"
        yield f"data modify block {dest} Items[{{Slot:{slot}b}}].count set value 1"


def _stock_checks(x, z, kit):
    for box in kit["instructors"]:
        source = _address(x, z, box)
        for stack in box["stock"]:
            match = f'Slot:{stack["slot"]}b,count:{stack["count"]},id:"minecraft:{stack["item"]}"'
            data = {k: stack[k] for k in ("instruction", "condition", "cycles") if k in stack}
            if data:
                match += ',components:{"minecraft:custom_data":{barrelbot:' + json.dumps(data) + '}}'
            yield f"execute unless data block {source} Items[{{{match}}}] run return 0"


def probes():
    result = {}
    for slug, _, x, z, _ in STATIONS:
        kit = KITS[slug]
        run = at_manager(x, 4, z)
        lines = list(_stock_checks(x, z, kit))
        checks = ["if entity @s[tag=whimc.success]"]
        if slug in ROUTES:
            lines.extend(_load(slug, x, z, kit))
            _, steps = ROUTES[slug]
            if slug == "8":
                checks.extend(f"if block {x} 4 {z-i} black_stained_glass" for i in range(1, 16))
            if slug == "12":
                checks.extend(f"if block {x+i} 4 {z-21} barrel" for i in (-6, -1, 4))
        elif slug == "if_demo":
            steps = 4
            checks = [f"if block {x+2} 4 {z-2} barrel", f"if block {x-1} 4 {z-2} air"]
        else:
            # Design challenges have no prescribed path. Check the blank starting state.
            steps = 0
            bot, = kit["bots"]
            start = _address(x, z, bot)
            checks = [f"if block {start} barrel", f"unless data block {start} Items[]",
                      "unless entity @s[tag=whimc.success]"]
        if steps:
            lines.append(run + f"function {BB}manager/start_execution")
            lines.extend([run + f"function {BB}manager/step"] * steps)
        lines.append(run + "execute " + " ".join(checks) + f" run say MARY_PASS_{slug}")
        result[slug] = lines
    return result
