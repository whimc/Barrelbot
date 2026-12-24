"""Check copy, linked update and undo against neighboring puzzle footprints."""
from gameplay import BB


def collisions(s):
    dev = f"execute as barreltester at @s run function {BB}dev/"
    paste, update, undo = (dev + name for name in ("clone/paste_puzzle", "propagate_changes", "clone/undo"))
    done = "unless score $clone_paste_active whimc.dummy matches 1"
    skipped = "if score $copy_count whimc.dummy matches 0"
    copied = "if score $copy_count whimc.dummy matches 1"
    registry = "storage whimc:storage puzzle_instances"

    def edge(x, field, value):
        return (f"execute positioned {x}.5 200.5 8.5 as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,"
                f"distance=..0.1,limit=1] on passengers run data modify entity @s data.bounding_box.{field} set value {value}")

    # The write area is X=17..21. Both buttons lie outside it. A single shared column must block the copy.
    s.batch("kill @e[type=!player,tag=!kmc.utility,y=190,dy=40,x=0,dx=31,z=0,dz=31]",
            "fill 1 198 1 28 216 28 air", "fill 1 199 1 28 199 28 stone",
            f"data modify {registry} set value []", "gamemode creative barreltester", "clear barreltester",
            "tp barreltester 23.5 200 8.5", dev + "spawn_manager",
            "tp barreltester 7.5 200 8.5", dev + "spawn_manager",
            f"execute positioned 9 200 8 run function {BB}dev/spawn_bot",
            "setblock 7 199 7 gold_block", "setblock 19 199 7 iron_block", "setblock 21 199 8 diamond_block",
            "tp barreltester 19.5 200 8.5", paste)
    untouched = (done, skipped, "if data storage whimc:clone status.failures[0].reason",
                 "if block 19 200 8 air", "if block 19 199 7 iron_block",
                 "if block 21 199 8 diamond_block", "if block 23 200 8 stone_button")
    s.check("paste respects a neighbor's outermost column", *untouched, timeout=5)

    # A detached marker may be the only loaded part of an older puzzle. Its corners can be reversed.
    s.batch(edge(23, "min_x", 22),
            'summon marker 27.5 200.5 8.5 {Tags:["whimc.barrelbot.puzzle_storage","test.orphan"],'
            'data:{bounding_box:{min_x:28,min_y:202,min_z:10,max_x:21,max_y:199,max_z:6}}}', paste)
    s.check("paste respects an unregistered marker with reversed bounds", *untouched, timeout=5)
    s.batch("kill @e[tag=test.orphan]",
            'summon marker 17.5 200.5 8.5 {Tags:["whimc.barrelbot.puzzle_storage","test.orphan"]}', paste)
    s.check("paste protects a remaining puzzle marker without bounds", *untouched, timeout=5)

    # The registered button sits outside the loaded area. A corner of the footprint reaches the destination.
    s.batch("kill @e[tag=test.orphan]",
            f"data modify {registry} append value " + '{id:900001,type:900001,source:0,x:400,y:200,z:12,'
            'dimension:"minecraft:overworld",uuid:[I;1,2,3,4],'
            'bounds:{min_x:21,min_y:199,min_z:10,max_x:402,max_y:202,max_z:14}}', paste)
    s.check("paste respects a registered footprint across unloaded chunks", *untouched, timeout=5)
    s.batch(f"data modify {registry}[{{id:900001}}].bounds.min_y set value 206",
            f"data modify {registry}[{{id:900001}}].bounds.max_y set value 210", paste)
    s.check("snapshot space cannot overlap an upper puzzle", *untouched, timeout=5)
    s.batch(f'data modify {registry}[{{id:900001}}].dimension set value "minecraft:the_nether"',
            f"data modify {registry} append value " + '{id:900002,type:900002,x:19,y:200,z:8}', paste)
    present = (done, "if block 19 200 8 stone_button", "if block 19 199 7 gold_block",
               "if block 21 200 8 barrel", "if block 23 200 8 stone_button")
    s.check("adjacent paste ignores other worlds and unverified legacy coordinates",
            *present, copied, timeout=5)
    s.batch(f"data remove {registry}[{{id:900001}}]", f"data remove {registry}[{{id:900002}}]")

    # The pasted blocks and entities still match their snapshot, but another course now owns the edge.
    s.batch(edge(23, "min_x", 21), undo)
    s.check("undo refuses a newly overlapping neighbor", *present, skipped, timeout=5)
    s.batch(edge(23, "min_x", 22), undo)
    s.check("undo can be retried after separating the puzzles", done, copied,
            "if block 19 200 8 air", "if block 19 199 7 iron_block", "if block 21 199 8 diamond_block",
            "if block 23 200 8 stone_button", timeout=5)

    s.batch(paste)
    s.check("recreate adjacent target", *present, copied, timeout=5)
    s.batch("setblock 7 199 7 copper_block", edge(7, "max_x", 8), update)
    s.check("shrinking a source cannot strand its copy's outer bot", *present, skipped,
            "positioned 21.5 200.5 8.5 if entity @e[tag=whimc.barrelbot,distance=..0.1]", timeout=5)
    s.batch("setblock 22 199 8 lapis_block", edge(7, "max_x", 10), update)
    s.check("expansion cannot overwrite another puzzle's edge", *present, skipped,
            "if block 22 199 8 lapis_block", timeout=5)
    s.batch(edge(23, "min_x", 23), update)
    s.check("expansion succeeds when the complete write area is available", done, copied,
            "if block 19 199 7 copper_block", "if block 22 199 8 stone",
            "if block 21 200 8 barrel", "if block 23 200 8 stone_button", timeout=5)

    # Old buttons sometimes have extra, unmounted metadata at the exact anchor, one block higher.
    target = "@e[tag=whimc.barrelbot.puzzle_manager,x=19,y=200,z=8,dx=0,dy=0,dz=0,limit=1]"
    orphan = "@e[tag=test.co_located,limit=1]"
    s.batch('summon marker 19.5 200.5 8.5 {Tags:["whimc.barrelbot.puzzle_storage","test.co_located"],'
            'data:{success_function:"touch_green",bounding_box:{min_x:17,min_y:200,min_z:6,max_x:22,max_y:203,max_z:10}}}',
            'summon marker 19.5 200.5 8.5 {Tags:["whimc.barrelbot.puzzle_storage","test.empty"],'
            'data:{success_function:"touch_green"}}', "setblock 7 199 7 emerald_block", update)
    s.check("detached legacy metadata at the same button survives an authorized update", done, copied,
            "if block 19 199 7 emerald_block", f"if data entity {orphan} data.bounding_box{{min_y:200}}",
            "if entity @e[tag=test.empty]", timeout=5)
    s.batch(dev + "link_puzzle", dev + "inspect_puzzle")
    s.check("inspection reports all three markers including the owner's passenger",
            "if data storage whimc:diagnostics manager{markers:3}", "if score $bot_count whimc.dummy matches 1")
    s.batch("tp barreltester 7.5 200 8.5", dev + "link_puzzle",
            f"scoreboard players set {orphan} whimc.barrelbot.puzzle_id 91001",
            "setblock 7 199 7 redstone_block", update)
    s.check("a scored marker at that same location blocks replacement", done, skipped,
            "if block 19 199 7 emerald_block", timeout=5)
    s.batch(f"scoreboard players reset {orphan} whimc.barrelbot.puzzle_id",
            f"data modify entity {orphan} data.bounding_box.max_x set value 24", update)
    s.check("an unowned but different footprint still blocks replacement", done, skipped,
            "if block 19 199 7 emerald_block", timeout=5)
    s.batch("kill @e[tag=test.co_located]", "kill @e[tag=test.empty]",
            f"execute as {target} on passengers run data modify entity @s data.clone_source_uuid set value [I;1,2,3,4]",
            update)
    s.check("an explicit source UUID mismatch blocks numeric ID reuse", done, skipped,
            "if block 19 199 7 emerald_block", timeout=5)
