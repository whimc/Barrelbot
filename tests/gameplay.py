"""Cross-version puzzle scenarios and regression tests for the 26.3 migration."""

MANAGER = "@e[type=text_display,tag=whimc.barrelbot.puzzle_manager,limit=1]"
BOT = "@e[type=item_display,tag=whimc.barrelbot,limit=1]"
BB = "whimc:barrelbot/"


def manager(action):
    return f"execute as {MANAGER} at @s run function {BB}manager/{action}"


def instruction(slot, spec, classic):
    count = 1
    if isinstance(spec, tuple):
        spec, count = spec
    if spec.startswith("minecraft:"):
        item = spec
    else:
        name, _, args = spec.partition(",")
        data = '{barrelbot:{instruction:"' + name + '"' + ("," + args if args else "") + "}}"
        item = "book" + (data if classic else "[minecraft:custom_data=" + data + "]")
    return f"item replace block 8 200 9 container.{slot} with {item} {count}"


def puzzles(s):
    def setup(*program, extra=(), steps=0):
        s.batch("kill @e[type=!player,tag=!kmc.utility,y=190,dy=40,x=0,dx=31,z=0,dz=31]",
                "fill 1 198 1 28 206 28 air", "setblock 10 199 9 stone",
                f"execute positioned 10 200 9 rotated 0 0 run function {BB}dev/spawn_manager",
                f"execute positioned 8 200 9 rotated 0 0 run function {BB}dev/spawn_bot",
                *(instruction(i, item, s.classic) for i, item in enumerate(program) if item),
                *extra, manager("start_execution"), *([manager("step")] * steps))

    s.batch("tick freeze")
    fwd, left, right, end = "move_forward", "turn_left", "turn_right", "end_code_block"
    setup(fwd, left, fwd, extra=["setblock 7 199 8 lime_concrete"])
    s.check("load program and show cursor", "if entity @e[tag=whimc.execution_display_item]",
            "if entity @e[tag=whimc.execution_display_cursor]", "if entity @e[tag=whimc.execution_display_base]",
            "if entity @e[tag=whimc.barrelbot.puzzle_manager.active]")
    s.batch(manager("step"))
    s.check("advance one cell", "if block 8 200 8 barrel", "if block 8 200 9 air")
    s.batch(manager("step"), manager("step"))
    s.check("turn and reach lime goal", "if block 7 200 8 barrel", "if entity @e[tag=whimc.success]")
    s.batch(manager("stop_execution"))
    s.check("reset and retain program", "if block 8 200 9 barrel", "if data block 8 200 9 Items[2]",
            "unless entity @e[tag=whimc.execution_display]", "unless entity @e[tag=whimc.success]")
    setup(right, fwd, steps=2)
    s.check("right turn", "if block 9 200 9 barrel")
    setup("move_down", steps=1)
    s.check("vertical motion", "if block 8 199 9 barrel")
    wall = ["setblock 8 200 8 stone"]
    setup(fwd, "climb", extra=wall, steps=2)
    s.check("blocked move and climb", "if block 8 201 9 barrel", "if block 8 200 8 stone")
    setup("loop,cycles:2", fwd, end, steps=2)
    s.check("counted loop", "if block 8 200 7 barrel")
    setup(("counter_loop", 2), fwd, end, steps=2)
    s.check("stacked counter", "if block 8 200 7 barrel")
    setup("loop,cycles:-1", fwd, end, steps=4)
    s.check("infinite loop", "if block 8 200 5 barrel")
    setup('loop,condition:"if block ^ ^ ^1 air"', fwd, end, left, fwd,
          extra=["setblock 8 200 6 stone"], steps=6)
    s.check("while loop exits at wall", "if block 7 200 7 barrel")
    for goal, expected in [("air", "7 200 9"), ("stone", "8 200 8")]:
        setup(f'if,condition:"if block ^ ^ ^1 {goal}"', left, end, fwd, steps=4)
        s.check("if " + goal, f"if block {expected} barrel")
    for name, block in [("if_block", "stone"), ("if_not_block", "dirt")]:
        setup(name, "minecraft:" + block, left, end, fwd, extra=wall, steps=5)
        s.check(name, "if block 7 200 9 barrel")
    setup("grab", left, "place", extra=wall, steps=3)
    s.check("grab and drop", "if block 7 200 9 stone", "if block 8 200 8 air")
    s.batch(manager("stop_execution"))
    s.check("restore displaced block", "if block 8 200 8 stone", "if block 7 200 9 air")
    setup("grab_cake", extra=["setblock 8 200 8 jack_o_lantern"], steps=1)
    s.check("restricted grab", "if block 8 201 9 jack_o_lantern")
    setup("place_block", steps=1)
    s.check("place glass", "if block 8 200 8 black_stained_glass")
    setup("mine_ice", "mine_ice", "mine_ice", extra=["setblock 8 200 7 blue_ice"], steps=3)
    s.check("mine ice", "if block 8 201 9 ice", "if block 8 200 7 air")
    setup("death_ray", extra=[f"execute positioned 8 200 7 run function {BB}block/dispenser_bot/initialize"], steps=1)
    s.check("dispenser and death ray", "if entity @e[tag=whimc.dispenser_bot,tag=whimc.barrelbot.short_circuited]")
    setup(fwd, extra=["setblock 8 199 8 observer",
                      'data modify entity @e[tag=whimc.barrelbot.puzzle_storage,limit=1] data.success_function set value "touch_observer"'], steps=1)
    s.check("observer goal", "if entity @e[tag=whimc.success]")
    s.batch(manager("stop_execution"))
    if not s.classic:
        modern_regressions(s, setup)
    s.batch("tick unfreeze")


def modern_regressions(s, setup):
    fwd, left, right, end = "move_forward", "turn_left", "turn_right", "end_code_block"
    # A partial scoreboard can leave adjacent bots sharing zero as a display owner.
    bot_id = "whimc.barrelbot.bot_id"
    first = "@e[tag=whimc.barrelbot,x=8,y=200,z=9,dx=0,dy=0,dz=0,limit=1]"
    second = first.replace("x=8", "x=9")
    third = first.replace("x=8", "x=11")
    setup(fwd, extra=[
        f"execute positioned 9 200 9 run function {BB}dev/spawn_bot",
        f"execute positioned 11 200 9 run function {BB}dev/spawn_bot",
        f"scoreboard players reset {first} {bot_id}",
        f"scoreboard players set {second} {bot_id} 0",
        f"scoreboard players operation $saved {bot_id} = {third} {bot_id}",
    ])
    s.check("recover distinct cursor owners without replacing a valid bot ID",
            f"if score {first} {bot_id} matches 1..", f"if score {second} {bot_id} matches 1..",
            f"unless score {first} {bot_id} = {second} {bot_id}",
            f"if score {third} {bot_id} = $saved {bot_id}")
    s.batch(f"execute as {first} at @s run function {BB}bot/reset",
            "execute store result score $cursors whimc.dummy if entity @e[tag=whimc.execution_display_cursor]")
    s.check("resetting one recovered bot leaves the other two cursors", "if score $cursors whimc.dummy matches 2")

    setup(None, fwd, steps=2)
    s.check("skip empty slot without repeating the next item", "if block 8 200 8 barrel")
    setup("counter_loop", fwd, end, steps=3)
    s.check("one stacked counter repeats indefinitely", "if block 8 200 6 barrel")
    setup('if,condition:"if block ^ ^ ^1 stone"', "counter_loop", fwd, end, left, end,
          right, fwd, steps=3)
    s.check("skip nested loop and rest of false branch", "if block 9 200 9 barrel")

    setup("grab", left, "place", "grab", fwd, extra=["setblock 8 200 8 gold_block"], steps=5)
    s.batch(manager("stop_execution"))
    s.check("re-grab retains original location", "if block 8 200 8 gold_block",
            "if block 7 200 9 air", "unless entity @e[tag=whimc.barrelbot.dropped_block]")
    setup("grab_cake", fwd, extra=["setblock 8 199 8 stone", "setblock 8 200 8 cake"], steps=2)
    s.batch(manager("stop_execution"))
    s.check("cake survives reset after moving", "if block 8 200 8 cake", "if block 8 200 9 barrel")

    setup(extra=[
        f"execute positioned 9 200 9 run function {BB}dev/spawn_bot",
        'data modify entity @e[tag=whimc.barrelbot.puzzle_storage,limit=1] data.success_function set value "defer"',
        'execute as @e[tag=whimc.barrelbot,x=8,y=200,z=9,dx=0,dy=0,dz=0] on passengers run data modify entity @s data.success_function set value "touch_green"',
        'execute as @e[tag=whimc.barrelbot,x=9,y=200,z=9,dx=0,dy=0,dz=0] on passengers run data modify entity @s data.success_function set value "touch_blue"',
        "setblock 8 199 9 lime_concrete",
    ], steps=1)
    s.check("deferred goals require both bots", "unless entity @e[tag=whimc.success]")
    s.batch("setblock 9 199 9 light_blue_concrete", manager("step"))
    s.check("mixed green and blue goals", "if entity @e[tag=whimc.success]")

    # Use the display interaction handler directly so GameTest also covers lock
    # state when no player client is connected.
    toggle = f"execute as @e[tag=whimc.function_display] at @s run function {BB}functions/interact/swap_item"
    setup(extra=[f"execute positioned 9 200 9 run function {BB}dev/create_function",
                 "item replace block 9 200 9 container.0 with book",
                 'data modify storage whimc:storage item set value {id:"minecraft:honeycomb",count:1}',
                 toggle])
    s.batch(manager("reset_puzzle"))
    s.check("locked function survives reset", "if data block 9 200 9 Items[0]",
            'if data block 9 200 9 components."minecraft:lock"',
            "if entity @e[tag=whimc.barrelbot.function.locked]")
    s.batch(toggle, manager("reset_puzzle"))
    s.check("unlock allows reset", "unless data block 9 200 9 Items[0]",
            'unless data block 9 200 9 components."minecraft:lock"')

    setup(extra=[f"execute positioned 9 200 9 run function {BB}block/instructor/initialize",
                 "item replace block 9 200 9 container.5 with book 3",
                 f"execute as @e[tag=whimc.instructor] at @s run function {BB}no_smuggle/define_items",
                 "data modify block 9 200 9 Items set value []"])
    s.batch(manager("reset_puzzle"))
    s.check("restore instructor slot, count and binding",
            'if data block 9 200 9 Items[{Slot:5b,count:3,components:{"minecraft:custom_data":{barrelbot:{puzzle_item:1b}}}}]')

    # Vanilla updates the live stacks in a 1.20.4 world, but the backup under
    # custom_data still contains numeric models and JSON-encoded text components.
    snapshot = """[{Slot:3b,id:"minecraft:book",count:1,components:{"minecraft:custom_model_data":130002,"minecraft:custom_name":'{"text":"Turn Right","italic":false}',"minecraft:lore":['{"text":"Instruction","color":"blue"}'],"minecraft:custom_data":{barrelbot:{instruction:"turn_right",puzzle_item:1b}}}}]"""
    setup(extra=[f"execute positioned 9 200 9 run function {BB}block/instructor/initialize",
                 'data modify entity @e[tag=whimc.instructor,limit=1] item.components."minecraft:custom_data".Items set value ' + snapshot])
    s.batch(manager("reset_puzzle"))
    s.check("restore legacy Instructor even when empty",
            'if data block 9 200 9 Items[{Slot:3b}].components."minecraft:custom_model_data"{floats:[130002.0f]}',
            'if data block 9 200 9 Items[0].components."minecraft:custom_name"{text:"Turn Right"}',
            'if data block 9 200 9 Items[0].components."minecraft:lore"[{color:"blue",text:"Instruction"}]')
