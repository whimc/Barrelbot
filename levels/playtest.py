"""Gameplay checks run only in a temporary copy after packaging."""
import re
from contextlib import ExitStack

import items
import lab
import maryville
import maryville_checks
import menu


def build(emit):
    for slug, lines in maryville_checks.probes().items():
        emit("test/maryville/" + slug, lines)
    for slug, _, x, z, _ in lab.STATIONS:
        lines = lab.solve(slug)
        emit("test/lab/" + slug, lines)
        if slug in ("6", "7", "8"):
            # Run exactly the same program with the orange pad vacant.
            single = lines.copy()
            single[-2] = (items.at_manager(x, 4, z) +
                          f"execute unless entity @s[tag=whimc.success] if block {x-1} 4 {z-2} barrel "
                          f"if block {x+1} 4 {z-1} barrel run say PAD_BLOCKED_{slug}")
            emit("test/single/" + slug, single)


def play(server):
    from player import Player

    missed = []
    # The probes advance dozens of steps in one tick. Keep the shipped world at vanilla limits.
    server.batch("gamerule minecraft:max_command_sequence_length 1000000")
    for slug, _, x, z, _ in maryville.STATIONS:
        output = server.batch("function barrelcourse:test/maryville/" + slug)
        if not re.search(r"\] MARY_PASS_" + slug + "$", output, re.M):
            missed.append("Maryville " + slug)
        if slug in maryville_checks.ROUTES or slug == "if_demo":
            server.batch(items.at_manager(x, 4, z) + f"function {items.BB}manager/stop_execution")

    with ExitStack() as clients:
        for name in ("barreltester", "partner"):
            clients.callback(Player(server.port, name).close)
            server.wait(name + " joined the game")
        for number, section, (slug, _, x, z, _) in menu.choices():
            server.batch(f"execute as barreltester run trigger courses set {number}")
            server.check(f"travel to {section} {slug}",
                         f"positioned {x+.5} 4 {z+4.5} if entity @a[name=barreltester,distance=..0.25]",
                         timeout=2)
            if section != "Lab":
                continue
            paired = slug in ("6", "7", "8")
            if paired:
                server.batch(f"tp barreltester {x-.5} 4 {z+.5}")
                solo = server.batch(f"function barrelcourse:test/single/{slug}")
                if not re.search(r"\] PAD_BLOCKED_" + slug + "$", solo, re.M):
                    missed.append("Lab pad " + slug)
                server.batch(f"tp partner {x+1.5} 4 {z+.5}")
            output = server.batch(f"function barrelcourse:test/lab/{slug}")
            if not re.search(r"\] LAB_SOLVED_" + slug + "$", output, re.M):
                missed.append("Lab " + slug)
    if missed or not all(server.results.values()):
        raise RuntimeError(f"Check failed. Missing gameplay responses: {missed}")
    print("Passed 9 Maryville solutions, IF movement, 3 design kits and 12 Lab routes.")
