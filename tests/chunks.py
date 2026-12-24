"""Queue readiness and temporary chunk ownership on the disposable 26.3 server."""
from gameplay import BB


def chunks(s):
    run = f"execute as barreltester at @s run function {BB}"
    tick = f"function {BB}clone_paste/tick"
    done = "unless score $clone_paste_active whimc.dummy matches 1"
    clean = ("unless data storage whimc:storage added_chunks[0]",
             "unless data storage whimc:storage source_chunks[0]",
             "unless data storage whimc:storage pending_chunks[0]")
    # Stage explicit positions because teleporting the test player there would load the target.
    begin = run + "clone_paste/begin"
    queue = "data modify storage whimc:storage clone_paste_queue set value "
    start = run + "clone_paste/start"
    undo = run + "dev/clone/undo"
    count = "execute store result score $tickets whimc.dummy run forceload query"
    s.batch("kill @e[type=!player,tag=!kmc.utility,y=190,dy=40,x=0,dx=31,z=0,dz=31]",
            "fill 1 198 1 28 216 28 air", "fill 1 199 1 28 199 28 stone",
            "data modify storage whimc:storage puzzle_instances set value []",
            "gamemode creative barreltester", "clear barreltester", "tp barreltester 15.5 200 15.5",
            run + "dev/spawn_manager", f"execute positioned 14 200 15 run function {BB}dev/spawn_bot",
            "setblock 13 199 13 gold_block", "setblock 17 199 13 iron_block",
            "setblock 13 199 17 quartz_block", "setblock 17 199 17 lapis_block", count)
    s.check("remote copy starts with four local tickets and an unloaded target",
            "if score $tickets whimc.dummy matches 4",
            *(f"unless loaded {x} 270 {z}" for x in (-2050, -2046) for z in (-2050, -2046)))

    # Both five-by-five footprints straddle X and Z seams, including negative coordinates.
    s.batch(begin, queue + "[{x:-2048,y:270,z:-2048}]", start)
    s.check("paste waits for all remote chunks", done, "if score $copy_count whimc.dummy matches 1",
            *clean, timeout=40)
    s.batch(count)
    s.check("paste releases only temporary chunk tickets", "if score $tickets whimc.dummy matches 4")
    s.batch("forceload add -2050 -2050 -2046 -2046")
    s.check("remote copy persists in all four chunks", "if block -2048 270 -2048 stone_button",
            "if block -2049 270 -2048 barrel", "if block -2050 269 -2050 gold_block",
            "if block -2046 269 -2050 iron_block", "if block -2050 269 -2046 quartz_block",
            "if block -2046 269 -2046 lapis_block", timeout=15)

    # Keep one external ticket. Inject an unreachable extra required chunk to simulate
    # an incomplete load and advance the timeout counter without waiting 30 seconds.
    try:
        s.batch("forceload remove -2050 -2050 -2046 -2046", "forceload add -2050 -2050",
                "tick freeze", undo, tick)
        s.check("undo checks inherited chunks without owning them",
                "if data storage whimc:storage required_chunks[3]",
                "if data storage whimc:storage added_chunks[2]",
                "unless data storage whimc:storage added_chunks[3]",
                "unless data storage whimc:storage added_chunks[{x:-2064,z:-2064}]")
        s.batch("data modify storage whimc:storage required_chunks prepend value {x:8192,z:8192}",
                "scoreboard players set $clone_paste_wait whimc.dummy 598", tick)
        s.check("one missing chunk prevents undo", "if score $clone_paste_wait whimc.dummy matches 599",
                "if block -2048 270 -2048 stone_button")
    finally:
        s.batch("tick unfreeze")
    s.check("timed out undo is retryable", done, "if score $copy_count whimc.dummy matches 0",
            "if data storage whimc:clone skipped[0]",
            'if data storage whimc:clone status{state:"Finished",job:"undo",skipped:1,'
            'failures:[{x:-2048,z:-2048,reason:"Timed out waiting for the chunk at X 8192, Z 8192."}]}',
            *clean, timeout=4)
    s.batch(count, "execute store success score $external whimc.dummy run forceload query -2050 -2050")
    s.check("timeout keeps the inherited ticket and releases all three new tickets",
            "if score $tickets whimc.dummy matches 5", "if score $external whimc.dummy matches 1")
    s.batch(undo)
    s.check("retry restores remote terrain", done, "if score $copy_count whimc.dummy matches 1",
            "if block -2048 270 -2048 air", "if block -2050 269 -2050 air", *clean, timeout=15)
    s.batch("forceload remove -2050 -2050")

    # Source chunk (1,1) is currently visible to the player but no longer forced.
    try:
        s.batch("tick freeze", "forceload remove 16 16", begin, queue + "[{x:24,y:200,z:24}]",
                start, tick, "data modify storage whimc:storage source_required_chunks prepend value "
                "{x:8192,z:8192}", tick, tick)
        s.check("an incomplete source holds back a loaded destination",
                "if data storage whimc:storage source_chunks[{x:16,z:16}]",
                "if score $clone_paste_wait whimc.dummy matches 2", "if block 24 200 24 air")
        s.batch("scoreboard players set $clone_paste_wait whimc.dummy 599")
    finally:
        s.batch("tick unfreeze")
    s.check("source timeout leaves the destination unchanged", done, "if block 24 200 24 air",
            "if score $copy_count whimc.dummy matches 0", *clean, timeout=4)
    s.batch(count, "forceload add 16 16")
    s.check("source timeout releases the temporary source ticket", "if score $tickets whimc.dummy matches 3")

    # Repeat the paste, then let Minecraft unload even the manager's chunk. Propagation
    # must discover the target from the registry and wait for its entities to return.
    remote = '@e[type=text_display,tag=whimc.barrelbot.puzzle_manager,x=-2048,y=270,z=-2048,dx=0,dy=0,dz=0,limit=1]'
    registered = 'storage whimc:storage puzzle_instances[{x:-2048,y:270,z:-2048}]'
    s.batch(begin, queue + "[{x:-2048,y:270,z:-2048}]", start)
    s.check("paste registers a remote target", done, f"if data {registered}.uuid",
            "if score $copy_count whimc.dummy matches 1", timeout=30)
    s.check("registered target has unloaded before propagation", f"unless entity {remote}",
            *(f"unless loaded {x} 270 {z}" for x in (-2050, -2046) for z in (-2050, -2046)), timeout=40)
    s.batch(f"execute store result score $registered whimc.dummy run data get {registered}.id",
            "setblock 13 199 13 emerald_block", "setblock 17 199 17 copper_block",
            run + "dev/propagate_changes")
    s.check("propagation reloads a registered copy", done, *clean,
            'if data storage whimc:clone status{job:"update",completed:1,skipped:0}', timeout=30)
    s.batch(count, "forceload add -2050 -2050 -2046 -2046")
    s.check("remote update keeps the ID and releases all temporary tickets",
            "if score $tickets whimc.dummy matches 4",
            "if block -2050 269 -2050 emerald_block", "if block -2046 269 -2046 copper_block",
            f"if score {remote} whimc.barrelbot.puzzle_id = $registered whimc.dummy", timeout=15)
    s.batch("forceload remove -2050 -2050 -2046 -2046")
