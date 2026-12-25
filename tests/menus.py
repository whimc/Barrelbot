"""Use real 26.3 interaction packets to exercise the wand in a disposable world."""
import json
import math
import re
import time

from gameplay import BB
from player import string, varint


def entity_id(s, player, selector):
    """Map a test entity's NBT UUID to the runtime entity ID the client received."""
    deadline = time.monotonic() + 3
    while time.monotonic() < deadline:
        reply = s.batch(f"execute as barreltester at @s run data get entity {selector} UUID")
        match = re.search(r"\[I;\s*(-?\d+,\s*-?\d+,\s*-?\d+,\s*-?\d+)\]", reply)
        if match:
            uid = tuple(map(int, match[1].split(",")))
            if uid in player.entities:
                return player.entities[uid]
        time.sleep(0.05)
    raise RuntimeError(f"Client did not receive {selector}")


def interact(player, target):
    # Main hand, hit at the interaction's origin, no secondary action.
    player.send(26, varint(target) + bytes(3))


def check_book(s):
    """Assert the actual 26.3 book components, including editable command templates."""
    book = 'if data entity barreltester Inventory[{id:"minecraft:written_book"}].components."minecraft:written_book_content".pages'
    s.check("wand issues Dev Book with working contents and return links",
            *(book + f'[0].raw.extra[{i}].click_event{{action:"change_page",page:{i+2}}}' for i in range(8)),
            *(book + f'[{i}].raw.extra[-1].click_event{{action:"change_page",page:1}}' for i in range(1, 9)),
            "if items entity barreltester weapon.offhand emerald", timeout=2)

    def action(index, command, *, copy=False):
        kind, field = ("copy_to_clipboard", "value") if copy else ("run_command", "command")
        event = json.dumps({"action": kind, field: command}, separators=(",", ":"))
        return book + f"[{index}].raw.extra[{{click_event:{event}}}]"

    def command(index, path, **options):
        return action(index, f"/function {BB}{path}", **options)

    s.check("Dev Book authoring tools", action(1, "/loot give @s loot whimc:edit_wand"),
            *(command(1, "dev/" + key) for key in
              ("spawn_bot", "convert_to_dispenser", "convert_to_barrel", "create_function")),
            command(1, "dev/link_function_item", copy=True),
            *(command(2, "dev/" + key) for key in
              ("link_puzzle", "spawn_manager", "lock_puzzle_items", "reset_all_puzzles",
               "toggle_edit_mode", "inspect_puzzle")),
            *(command(5, f"block/{key}/give") for key in
              ("puzzle_button", "barrelbot", "dispenser_bot", "function", "instructor")))
    args = ' {condition:"if block ^ ^ ^1 air",description:"Air ahead"}'
    s.check("Dev Book instruction links and templates",
            *(command(3, f"instructions/{key}/give") for key in
              ("move_down", "move_forward", "turn_left", "turn_right", "end_code_block")),
            command(3, "instructions/loop/give_infinite"),
            command(3, "instructions/loop/counter/give {cycles:3}", copy=True),
            command(3, "instructions/loop/while/give" + args, copy=True),
            command(3, "instructions/if/give" + args, copy=True),
            *(command(6, f"instructions/{key}/give") for key in
              ("climb", "grab_cake", "grab", "place", "place_block", "mine_ice", "death_ray",
               "if_block", "if_not_block", "counter_loop")))
    s.check("Dev Book clone and maintenance links",
            *(command(4, "dev/" + key) for key in
              ("clone/preview_puzzle", "clone/paste_puzzle", "cascade_clone", "clone/preview_cascade",
               "clone/paste_cascade", "review_updates", "propagate_changes", "clone/undo",
               "clone_status", "puzzle_registry_status")),
            action(8, f"/execute positioned ~ ~-1 ~ run function {BB}dev/repair_barrelbot_here", copy=True),
            *(command(8, "dev/" + key, copy=True) for key in
              ("repair_puzzle_bounds", "delete_bot", "delete_function", "delete_puzzle")))
    for value in ("touch_observer", "defer", "touch_green"):
        goal = (f"execute if function {BB}dev/require_linked_puzzle as @e[type=text_display,"
                "tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,limit=1] "
                f"on passengers run data modify entity @s data.success_function set value {value}")
        s.batch("execute as barreltester at @s run " + goal)
        s.check("Dev Book goal " + value, action(7, "/" + goal),
                "if entity @e[type=marker,tag=whimc.barrelbot.puzzle_storage,x=8,y=200,z=10,dx=0,dy=0,dz=0,"
                'nbt={data:{success_function:"' + value + '"}}]')


def menus(s, player):
    """Visit every wand page, starting from the course placed by interactions()."""
    base = '@e[type=item_display,tag=whimc.editor_base,limit=1]'
    clicker = '@e[type=interaction,tag=whimc.editor_click,limit=1]'
    page_path = 'item.components."minecraft:custom_data".Page'
    no_menu = ("unless entity @a[tag=whimc.in_edit_menu]", "unless entity @e[tag=whimc.editor_base]",
               "unless entity @e[tag=whimc.edit_button_display]", "unless entity @e[tag=whimc.editor_click]")
    goal = "if entity @e[type=marker,tag=whimc.barrelbot.puzzle_storage,x=8,y=200,z=10,dx=0,dy=0,dz=0,"
    bot = "if entity @e[type=marker,tag=whimc.barrelbot.marker,x=7,y=200,z=10,dx=0,dy=0,dz=0,"

    def page(name):
        return f'if data entity {base} {page_path}{{key:"{name}"}}'

    def open_menu(name, x, key, swap=False):
        # Look along +Z from outside container range. With the wand, this reaches
        # the centre of the block six metres away, above the legacy barrel.
        nonlocal target, pitch
        pitch = 0 if swap else 11
        s.batch(f"tp barreltester {x}.5 200 4.5 0 {pitch}")
        time.sleep(0.2)
        if swap:
            player.send(41, varint(7) + bytes(10))
        else:
            player.use(0, pitch)
        s.check(name, page(key), timeout=2)
        target = entity_id(s, player, clicker)

    def click(x, y):
        # Menus face the original view. Aim at the centre of the expected icon
        # in its local plane, 1.25 blocks from the eyes, then send a right click.
        angle = math.radians(pitch)
        up = y * math.cos(angle) - 1250 * math.sin(angle)
        forward = 1250 * math.cos(angle) + y * math.sin(angle)
        player.look(math.degrees(math.atan2(-x, forward)),
                    math.degrees(math.atan2(-up, math.hypot(x, forward))))
        interact(player, target)

    pitch, target = 0, None
    s.batch("clear barreltester", "loot give barreltester loot whimc:edit_wand",
            "item replace entity barreltester weapon.offhand with emerald")
    open_menu("wand utilities", 8, "general", swap=True)
    # The preceding clone checks select a copy. Link the original course here.
    s.batch(f"execute as barreltester at @s run function {BB}dev/link_puzzle")
    click(300, 100)
    check_book(s)
    s.batch("data remove storage whimc:storage InspectBounds")
    click(0, 100)
    s.check("inspect from wand", "if data storage whimc:storage InspectBounds.min_x", timeout=2)
    click(0, -250)
    s.check("open instruction palette", page("instructions"), timeout=2)
    rows = [
        ["move_forward", "turn_right", "turn_left", "move_down", "climb", "death_ray", "place_block"],
        ["grab_cake", "grab", "place", "mine_ice", "counter_loop", "if_block", "if_not_block"],
        ['if,condition:"if block ^ ^ ^1 air"', 'loop,condition:"if block ^ ^ ^1 air"',
         "loop,cycles:3", "loop,cycles:-1", "end_code_block"],
    ]
    for y, row in zip((200, 0, -200), rows):
        checks = []
        for i, name in enumerate(row):
            click((len(row) - 1 - i * 2) * 100, y)
            instruction, comma, parameters = name.partition(",")
            spec = f'instruction:"{instruction}"' + comma + parameters
            checks.append('if data entity barreltester Inventory[{id:"minecraft:book",components:'
                          '{"minecraft:custom_data":{barrelbot:{' + spec + '}}}}]')
        s.check({200: "wand movement and actions", 0: "wand blocks and tests",
                 -200: "wand conditions and loops"}[y], *checks, timeout=2)
    click(600, -200)
    s.check("back from instructions", page("general"), timeout=2)
    click(-300, -250)
    s.check("open block palette", page("blocks"), timeout=2)
    for x in (600, 300, 0, -300, -600):
        click(x, -100)
    s.check("all five construction items",
            *(f'if data entity barreltester Inventory[{{id:"minecraft:{name}"}}]'
              for name in ("stone_button", "barrel", "dispenser", "shulker_box", "yellow_shulker_box")),
            timeout=2)
    click(600, -450)
    s.check("back from blocks", page("general"), timeout=2)
    click(300, -250)
    s.check("clone tools", page("clone"),
            *(f'if data entity {base} {page_path}.Buttons[{{command:"function {BB}dev/clone/{name}"}}]'
              for name in ("preview_puzzle", "paste_puzzle", "preview_cascade", "paste_cascade", "undo")),
            timeout=2)
    preview = "@e[type=block_display,tag=whimc.clone_preview]"
    click(300, 100)
    s.check("wand previews a single copy", f"if entity {preview}",
            "unless block 8 200 4 stone_button", timeout=2)
    s.batch(f"kill {preview}", "scoreboard players set barreltester whimc.barrelbot.cascade.z 2")
    click(0, -250)
    s.check("wand previews a cascade", f"if entity {preview}", timeout=2)
    s.batch(f"kill {preview}")
    click(300, -250)
    s.check("cascade settings leaves menu for chat", *no_menu, timeout=2)

    open_menu("wand scans a bot", 7, "barrelbot")
    click(300, -250)
    s.check("lock bot", 'if data block 7 200 10 components."minecraft:lock"', timeout=2)
    click(300, -250)
    click(0, -250)
    s.check("unlock bot and convert", 'unless data block 7 200 10 components."minecraft:lock"',
            "if entity @e[tag=whimc.dispenser_bot,x=7,y=200,z=10,dx=0,dy=0,dz=0]", timeout=2)
    click(0, -250)
    click(-300, -250)
    s.check("ordinary bot settings", page("bot_success_conditions_0"),
            "unless entity @e[tag=whimc.dispenser_bot,x=7,y=200,z=10,dx=0,dy=0,dz=0]", timeout=2)
    for x, value in ((0, "touch_blue"), (-300, "touch_observer"), (300, "touch_green")):
        click(x, -200)
        s.check("bot goal " + value, bot + 'nbt={data:{success_function:"' + value + '"}}]', timeout=2)
    click(600, -200)
    s.check("back to bot", page("barrelbot"), timeout=2)
    click(-600, -250)
    s.check("exit bot menu", *no_menu, timeout=2)

    open_menu("wand scans a function", 9, "function")
    click(0, -250)
    s.check("lock function", 'if data block 9 200 10 components."minecraft:lock"', timeout=2)
    click(0, -250)
    click(-600, -250)
    s.check("unlock and exit function", 'unless data block 9 200 10 components."minecraft:lock"',
            *no_menu, timeout=2)

    open_menu("wand scans a puzzle", 8, "puzzle")
    click(300, -250)
    s.check("puzzle goal menu", page("success_conditions_0"), timeout=2)
    for x, value in ((0, "touch_observer"), (-300, "defer"), (300, "touch_green")):
        click(x, -200)
        s.check("puzzle goal " + value, goal + 'nbt={data:{success_function:"' + value + '"}}]', timeout=2)
    click(600, -200)
    s.check("back to puzzle", page("puzzle"), timeout=2)
    click(-300, -250)
    s.check("name button opens prompt", "if entity @a[tag=kmc.ui.prompted]", timeout=2)
    player.send(24, varint(0) + varint(1) + string("Pilot's course") + varint(0))
    s.check("name button restores editor", "if entity @a[predicate=whimc:barrelbot/holding_edit_wand]",
            "unless entity @a[tag=kmc.ui.prompted]", page("puzzle"), timeout=2)
    s.batch("item replace block 7 200 10 container.0 with book")
    click(0, -250)
    s.check("reset puzzle from menu", "unless items block 7 200 10 container.0 *", timeout=2)
    click(600, -250)
    s.check("size editor opens and releases player", "if entity @e[tag=whimc.editor_outline]",
            *no_menu, timeout=2)
    open_menu("reopen puzzle while editing", 8, "puzzle")
    click(600, -250)
    s.check("size editor closes", "unless entity @e[tag=whimc.editor_outline]", *no_menu, timeout=2)
    s.batch("clear barreltester", "tp barreltester 20.5 200 10.5 0 0")
