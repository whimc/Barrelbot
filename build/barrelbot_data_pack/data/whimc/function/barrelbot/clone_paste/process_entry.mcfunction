# Recheck identity only after every chunk is ready. Never pick the first duplicate.
scoreboard players set $pasted whimc.dummy 0
execute if data storage whimc:clone {job:"undo"} run return run function whimc:barrelbot/clone/undo/run with storage whimc:clone box
scoreboard players operation $temp whimc.barrelbot.puzzle_id = $source_puzzle_id whimc.dummy
data modify storage whimc:clone reason set value "Source button is missing, running or in a different world."
execute store result storage whimc:macro identity.id int 1 run scoreboard players get $source_puzzle_id whimc.dummy
execute store result score $unique whimc.dummy run function whimc:barrelbot/puzzle_instance/unique with storage whimc:macro identity
execute unless score $unique whimc.dummy matches 1 if score $owners whimc.dummy matches 1.. run data modify storage whimc:clone reason set value "Duplicate source ID. Inspect both registered locations."
$execute if score $unique whimc.dummy matches 1 positioned $(x) $(y) $(z) as @e[type=text_display,distance=0..,limit=1,predicate=whimc:barrelbot/match_id,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active] run function whimc:barrelbot/clone/clone_as_manager
execute if score $pasted whimc.dummy matches 1 run return run scoreboard players add $copy_count whimc.dummy 1
function whimc:barrelbot/clone_paste/skip with storage whimc:storage clone_paste_queue[0]
