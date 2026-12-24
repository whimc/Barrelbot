"""Connected-player checks for paste, linked updates, preview geometry and safe undo."""
from gameplay import BB


def cloning(s):
    dev = f"execute as barreltester at @s run function {BB}dev/"
    paste = dev + "clone/paste_puzzle"
    undo = dev + "clone/undo"
    propagate = dev + "propagate_changes"
    done = "unless score $clone_paste_active whimc.dummy matches 1"
    preview = "@e[type=block_display,tag=whimc.clone_preview]"
    manager = "@e[type=text_display,tag=whimc.barrelbot.puzzle_manager,sort=nearest,limit=1]"
    count = "execute store result score $count whimc.dummy if entity "
    s.batch("kill @e[type=!player,tag=!kmc.utility,y=190,dy=40,x=0,dx=31,z=0,dz=31]",
            "fill 1 198 1 28 216 28 air", "fill 1 199 1 28 199 28 stone",
            "data modify storage whimc:storage puzzle_instances set value []",
            "gamemode creative barreltester", "clear barreltester", "tp barreltester 12.5 200 8.5",
            dev + "spawn_manager", "execute positioned 11 200 8 run function " + BB + "dev/spawn_bot",
            "setblock 12 199 9 gold_block", "setblock 23 199 9 iron_block",
            "setblock 22 200 8 barrel", "item replace block 22 200 8 container.5 with diamond 6",
            "tp barreltester 23.5 200 8.5", dev + "clone/preview_puzzle", count + preview)
    s.check("paste preview draws twelve scaled edges without placing",
            "if score $count whimc.dummy matches 12", "if block 23 199 9 iron_block",
            "if block 23 200 8 air", "unless data storage whimc:storage clone_paste_queue[0]",
            'if entity @e[tag=whimc.clone_preview,nbt={block_state:"minecraft:gold_block",'
            'Glowing:1b,glow_color_override:16766720,Pos:[21.0d,199.0d,6.0d],transformation:{scale:[5.0f,0.05f,0.05f]}}]',
            'if entity @e[tag=whimc.clone_preview,nbt={Pos:[26.0d,203.0d,6.0d],'
            'transformation:{scale:[0.05f,0.05f,5.0f]}}]')
    s.batch(f"scoreboard players set {preview} whimc.timer 31")
    s.check("preview expires", f"unless entity {preview}", timeout=2)

    s.batch("setblock 25 206 10 lapis_block", paste)
    s.check("obstructed snapshot workspace cannot overwrite terrain", done,
            "if score $copy_count whimc.dummy matches 0", "if block 25 206 10 lapis_block",
            "if block 23 199 9 iron_block", "if block 23 200 8 air", timeout=5)
    s.batch("setblock 25 206 10 air", paste)
    s.check("paste creates a separately identified copy", done, "if block 23 199 9 gold_block",
            "if block 23 200 8 stone_button", "if block 21 203 6 air",
            f"positioned 23 200 8 if data entity {manager} Passengers[0].data.clone_source_id",
            f"positioned 23 200 8 unless score {manager} whimc.barrelbot.puzzle_id = "
            "barreltester whimc.barrelbot.puzzle_id", timeout=5)
    s.batch('summon marker 23 200 8 {Tags:["test.other"]}',
            f"execute as @e[tag=test.other] at @s run function {BB}dev/clone/undo")
    s.check("another executor cannot undo this paste", done, "if block 23 200 8 stone_button")
    s.batch("item replace block 22 200 8 container.8 with paper", undo)
    s.check("undo refuses changed inventory", done, "if score $copy_count whimc.dummy matches 0",
            "if items block 22 200 8 container.8 paper", "if block 23 200 8 stone_button", timeout=5)
    s.batch("item replace block 22 200 8 container.8 with air", "setblock 26 200 8 redstone_block", undo)
    s.check("undo restores original terrain and inventory without touching neighbors", done,
            "if block 23 199 9 iron_block", "if block 23 200 8 air",
            'if data block 22 200 8 Items[{Slot:5b,id:"minecraft:diamond",count:6}]',
            "if block 26 200 8 redstone_block", "if block 12 200 8 stone_button",
            "unless data storage whimc:storage puzzle_instances[{x:23}]",
            "positioned 22.5 200.5 8.5 unless entity @e[tag=whimc.barrelbot,distance=..0.1]", timeout=5)

    s.batch(paste)
    s.check("re-paste on restored destination", done, "if block 23 200 8 stone_button", timeout=5)
    s.batch(f"execute positioned 23 200 8 run scoreboard players operation $copy whimc.dummy = "
            f"{manager} whimc.barrelbot.puzzle_id",
            "setblock 12 199 9 emerald_block", "item replace block 11 200 8 container.2 with book 3",
            f"execute positioned 12 200 8 as {manager} on passengers run data modify entity @s "
            'data.success_function set value "touch_blue"', propagate)
    s.check("linked update keeps identity and copies goals, blocks and inventory", done,
            "if block 23 199 9 emerald_block", "if data block 22 200 8 Items[{Slot:2b,count:3}]",
            f"positioned 23 200 8 if score {manager} whimc.barrelbot.puzzle_id = $copy whimc.dummy",
            f'positioned 23 200 8 if data entity {manager} Passengers[0].data{{success_function:"touch_blue"}}',
            timeout=5)
    # Older worlds stored the shared type, with no explicit parent ID.
    s.batch(f"execute positioned 23 200 8 as {manager} on passengers run data remove entity @s "
            "data.clone_source_id", "data remove storage whimc:storage puzzle_instances[{x:23}].source",
            "setblock 12 199 7 quartz_block", propagate)
    s.check("legacy update links newer same-type copies to the original", done,
            "if block 23 199 7 quartz_block",
            f"positioned 23 200 8 if data entity {manager} Passengers[0].data.clone_source_id", timeout=5)
    s.batch(count + "@e[tag=whimc.barrelbot]", "setblock 23 199 9 copper_block",
            dev + "link_puzzle", propagate)
    s.check("updating a child never overwrites its source or duplicates bots", done,
            "if score $count whimc.dummy matches 2", "if block 12 199 9 emerald_block")
    s.batch(undo)
    s.check("undo cannot roll back a propagated copy", done, "if score $copy_count whimc.dummy matches 0",
            "if block 23 199 9 copper_block", "if block 23 200 8 stone_button", timeout=5)

    s.batch("tp barreltester 12.5 200 8.5", dev + "link_puzzle",
            "scoreboard players set barreltester whimc.barrelbot.cascade.x -2",
            "scoreboard players set barreltester whimc.barrelbot.cascade.z 2",
            "scoreboard players set barreltester whimc.barrelbot.cascade.x_spacing 2",
            "scoreboard players set barreltester whimc.barrelbot.cascade.z_spacing 3",
            dev + "clone/preview_cascade", count + preview)
    s.check("signed cascade preview excludes source and respects both gaps",
            "if score $count whimc.dummy matches 36", "if block 5 200 16 air",
            'if entity @e[tag=whimc.clone_preview,nbt={Pos:[3.0d,199.0d,14.0d]}]',
            'if entity @e[tag=whimc.clone_preview,nbt={Pos:[3.0d,199.0d,6.0d]}]',
            'if entity @e[tag=whimc.clone_preview,nbt={Pos:[10.0d,199.0d,14.0d]}]')
    s.batch(dev + "clone/paste_cascade")
    s.check("cascade matches preview and clears outlines", done, f"unless entity {preview}",
            "if score $copy_count whimc.dummy matches 3", "if block 5 200 8 stone_button",
            "if block 5 200 16 stone_button", "if block 12 200 16 stone_button", timeout=9)
    s.batch("setblock 5 199 17 lapis_block", undo)
    s.check("batch undo leaves modified copy, source and earlier pastes intact", done,
            "if score $copy_count whimc.dummy matches 2", "if block 5 200 8 air",
            "if block 12 200 16 air", "if block 5 199 17 lapis_block",
            "if block 5 200 16 stone_button", "if block 12 200 8 stone_button",
            "if block 23 200 8 stone_button", timeout=9)
    s.batch("setblock 5 199 17 emerald_block", undo)
    s.check("retry undo affects only the previously skipped copy", done,
            "if score $copy_count whimc.dummy matches 1", "if block 5 200 16 air",
            "if block 5 199 17 stone", "if block 12 200 8 stone_button", timeout=5)
