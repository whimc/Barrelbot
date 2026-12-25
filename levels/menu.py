"""Only travel and student hints are kept in the playable world's course pack."""
import json

import lab
import maryville


def choices():
    for i, spec in enumerate(maryville.STATIONS, 11):
        yield i, "Maryville", spec
    for i, spec in enumerate(lab.STATIONS, 31):
        yield i, "Lab", spec


def button(caption, number, color):
    return {"text": f"[{caption}] ", "color": color,
            "click_event": {"action": "run_command", "command": f"/trigger courses set {number}"}}


def say(message):
    return "tellraw @s " + json.dumps(message, separators=(",", ":"))


def heading(section, spec):
    slug, title, *_ = spec
    number = "" if slug == "if_demo" else slug.upper() + " "
    return f"{section}  /  {number}{title}"


def build(emit):
    emit("menu", [
        say({"text": "BARRELBOT    /    Choose a course", "color": "gold", "bold": True}),
        say({"text": "Browse 12 lessons and the IF demo. ", "extra": [button("Maryville", 2, "aqua")]}),
        say({"text": "Try a new challenge. ", "extra": [button("Puzzle Lab", 3, "green")]}),
        say({"text": "Use /trigger courses to return to this menu.", "color": "yellow"}),
    ])
    groups = {2: [], 3: []}
    dispatch = ["execute if score @s courses matches 1 run function barrelcourse:menu"]
    for number, section, spec in choices():
        slug, title, x, z, hint = spec
        store = groups[2 if section == "Maryville" else 3]
        caption = heading(section, spec).split("  /  ")[1]
        color = "aqua" if section == "Maryville" else "green"
        if section == "Lab" and slug in ("6", "7", "8"):
            caption += " (pair)"
            color = "gold"
        elif slug.endswith("p"):
            caption += " (practice)"
        store.append(button(caption, number, color))
        destination = f"visit/{section.lower()}/{slug}"
        emit(destination, [
            "execute if entity @s[tag=whimc.in_puzzle] run function whimc:barrelbot/no_smuggle/return_all_items",
            f"execute in minecraft:overworld run tp @s {x+.5} 4 {z+4.5} 180 11",
            "scoreboard players set @s course_wait 20",
            say({"text": heading(section, spec), "color": color, "bold": True}),
            say({"text": hint, "color": "yellow"}),
            say({"text": "", "extra": [button("Maryville", 2, "aqua"), button("Lab", 3, "green")]}),
        ])
        dispatch.append(f"execute if score @s courses matches {number} run function barrelcourse:{destination}")
    for number, links in groups.items():
        pages = [say({"text": "Click a destination in chat.", "color": "white"})]
        pages.extend(say({"text": "", "extra": links[i:i+2]}) for i in range(0, len(links), 2))
        pages.append(say(button("Back", 1, "yellow")))
        emit(f"list/{number}", pages)
        dispatch.append(f"execute if score @s courses matches {number} run function barrelcourse:list/{number}")
    emit("dispatch", dispatch + ["scoreboard players reset @s courses"])
    emit("tick", [
        "execute as @a[tag=!barrelcourse.welcomed] run function barrelcourse:menu",
        "tag @a[tag=!barrelcourse.welcomed] add barrelcourse.welcomed",
        "execute as @a[scores={courses=1..}] at @s run function barrelcourse:dispatch",
        "scoreboard players enable @a courses",
        "execute as @a[scores={course_wait=1}] at @s if entity @e[tag=whimc.barrelbot.puzzle_manager,distance=..7] run function whimc:barrelbot/dev/link_puzzle",
        "scoreboard players remove @a[scores={course_wait=1..}] course_wait 1",
    ])
