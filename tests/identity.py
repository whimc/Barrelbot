"""A copied world can contain the same IDs and coordinates with different entities."""
from gameplay import BB


def identity(s):
    dev = f"execute as barreltester at @s run function {BB}dev/"
    done = "unless score $clone_paste_active whimc.dummy matches 1"
    reg = "storage whimc:storage puzzle_instances"
    status = "if data storage whimc:clone status"
    pid = "whimc.barrelbot.puzzle_id"
    nether = "execute in minecraft:the_nether "
    manager = "@e[tag=whimc.barrelbot.puzzle_manager,x=23,y=200,z=8,dx=0,dy=0,dz=0,limit=1]"
    source = manager.replace("x=23", "x=12")
    copy = "@e[tag=test.remote,distance=0..,limit=1]"
    mirror = nether + f"as {copy} at @s run "
    register = f"function {BB}puzzle_instance/register"
    s.batch("kill @e[type=!player,tag=!kmc.utility,y=190,dy=40,x=0,dx=31,z=0,dz=31]",
            "fill 1 198 1 28 216 28 air", "fill 1 199 1 28 199 28 stone", f"data modify {reg} set value []",
            "gamemode creative barreltester", "tp barreltester 12.5 200 8.5", dev + "spawn_manager",
            "setblock 12 199 9 gold_block", "tp barreltester 23.5 200 8.5", dev + "clone/paste_puzzle")
    s.check("new paste records a world, stable parent and finished status", done,
            status + '{job:"paste",dimension:"minecraft:overworld",state:"Finished",completed:1,skipped:0}',
            f'if data {reg}[{{x:23,dimension:"minecraft:overworld"}}].uuid',
            f"if data entity {manager} Passengers[0].data.clone_source_uuid", timeout=6)
    s.batch(nether + "run forceload add 23 8")
    try:
        s.check("copied world test chunk arrives", "in minecraft:the_nether if loaded 23 200 8", timeout=25)
        s.batch(f"scoreboard players operation $child {pid} = {manager} {pid}",
                f"scoreboard players operation $type whimc.dummy = {manager} whimc.barrelbot.puzzle_type_id",
                nether + "run setblock 23 199 8 stone", nether + "run setblock 23 200 8 stone_button[face=floor]",
                nether + "run setblock 23 199 9 diamond_block",
                nether + 'run summon text_display 23.5 200.5 8.5 {Tags:["whimc.barrelbot.puzzle_manager","test.remote"]}',
                mirror + f"scoreboard players operation @s {pid} = $child {pid}",
                mirror + "scoreboard players operation @s whimc.barrelbot.puzzle_type_id = $type whimc.dummy",
                mirror + register, mirror + register, "setblock 12 199 9 emerald_block", dev + "review_updates")
        s.check("same ID and location remain separate and read-only review flags conflict",
                f'if data {reg}[{{x:23,dimension:"minecraft:overworld"}}].bounds',
                f'if data {reg}[{{x:23,dimension:"minecraft:the_nether"}}].uuid',
                f"unless data {reg}[3]", 'if data storage whimc:clone review[{link:"duplicate ID • blocked",x:23}]',
                "unless data storage whimc:clone review[1]", "if block 23 199 9 gold_block", done)
        s.batch(dev + "propagate_changes")
        s.check("duplicate target is skipped without editing either world", done,
                status + '{job:"update",completed:0,skipped:1}', status + ".failures[0].reason",
                "if block 23 199 9 gold_block", "in minecraft:the_nether if block 23 199 9 diamond_block",
                timeout=6)
        s.batch(dev + "clone/undo", dev + "clone_status")
        s.check("ambiguous undo remains retryable", done, status + '{job:"undo",skipped:1}',
                "if block 23 200 8 stone_button", timeout=6)
        s.batch(mirror + f"scoreboard players operation @s {pid} = barreltester {pid}", mirror + register,
                dev + "require_linked_puzzle", "scoreboard players set $valid_link whimc.dummy 0",
                "execute as barreltester at @s if function " + BB + "dev/require_linked_puzzle "
                "run scoreboard players set $valid_link whimc.dummy 1", dev + "propagate_changes")
        s.check("duplicate source cannot begin an update", done, "if score $valid_link whimc.dummy matches 0",
                status + '{job:"undo"}', "if block 23 199 9 gold_block")
        s.batch(f"execute as {source} at @s run function {BB}manager/toggle_execution")
        s.check("ambiguous source cannot run the other world's bots",
                "unless entity @e[tag=whimc.barrelbot.puzzle_manager.active]")
        s.batch(mirror + f"function {BB}manager/delete_puzzle", dev + "review_updates")
        s.check("removing the duplicate only unregisters that exact world and manager",
                f'unless data {reg}[{{dimension:"minecraft:the_nether"}}]',
                f'if data {reg}[{{x:12,dimension:"minecraft:overworld"}}].uuid',
                'if data storage whimc:clone review[{link:"linked",chunk:"loaded",x:23}]',
                "if block 23 199 9 gold_block")
        s.batch(dev + "clone/undo")
        s.check("retry now restores the copy and leaves the source intact", done,
                status + '{job:"undo",completed:1,skipped:0}', "if block 23 200 8 air",
                "if block 12 199 9 emerald_block", timeout=6)
    finally:
        s.batch(nether + "run kill @e[tag=test.remote,distance=0..]", nether + "run forceload remove 23 8")

    # An ID can be reused by a replacement manager even with no duplicates currently loaded.
    s.batch(f"execute positioned 12 200 8 as {source} at @s run function {BB}manager/delete_puzzle",
            f"execute positioned 12 200 8 run function {BB}dev/spawn_manager",
            f"execute as {source} run scoreboard players operation @s {pid} = barreltester {pid}",
            f"execute as {source} at @s run " + register,
            dev + "clone/paste_puzzle")
    s.check("old player selection cannot follow an ID reused at the same coordinates", done,
            status + '{job:"undo"}', "if block 23 200 8 air")
