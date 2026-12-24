# Run AS the original manager AT the destination, so offsets and entity copies agree.
scoreboard players operation $temp whimc.barrelbot.puzzle_id = $source_puzzle_id whimc.dummy
scoreboard players set $pasted whimc.dummy 0
$execute positioned $(x) $(y) $(z) if loaded ~ ~ ~ as @e[type=text_display,limit=1,predicate=whimc:barrelbot/match_id,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active] run function whimc:barrelbot/clone/clone_as_manager
$execute unless score $pasted whimc.dummy matches 1 run tellraw @a[tag=whimc.queue_initiator] {text:"Skipped $(x) $(y) $(z). Check puzzle overlap, loaded chunks, and running puzzles.",color:"red"}
