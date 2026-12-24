# Run AS the original manager AT the destination, so offsets and entity copies agree.
scoreboard players operation $temp whimc.barrelbot.puzzle_id = $source_puzzle_id whimc.dummy
scoreboard players set $pasted whimc.dummy 0
execute if data storage whimc:clone {job:"undo"} run return run function whimc:barrelbot/clone/undo/run with storage whimc:clone box
$execute positioned $(x) $(y) $(z) if loaded ~ ~ ~ as @e[type=text_display,distance=0..,limit=1,predicate=whimc:barrelbot/match_id,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active] run function whimc:barrelbot/clone/clone_as_manager
execute if score $pasted whimc.dummy matches 1 run scoreboard players add $copy_count whimc.dummy 1
$execute unless score $pasted whimc.dummy matches 1 run tellraw @a[tag=whimc.queue_initiator] {text:"Skipped $(x) $(y) $(z). Check loaded chunks, headroom, overlap and stopped puzzles.",color:"red"}
