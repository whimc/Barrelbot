$tellraw @s {text:"Bounds  $(min_x) $(min_y) $(min_z)  to  $(max_x) $(max_y) $(max_z)  ·  $(size_x) × $(size_y) × $(size_z)",color:"yellow"}
execute if data storage whimc:diagnostics area.outside run tellraw @s {text:"Button outside the puzzle. Include it when resizing the bounds.",color:"red"}
function whimc:barrelbot/dev/inspect_puzzle/chunks
execute if data storage whimc:diagnostics area.partial run tellraw @s {text:"Chunk coverage incomplete. Counts only include loaded objects. Check the puzzle area.",color:"yellow"}
$execute store result storage whimc:diagnostics area.bots int 1 if entity @e[type=item_display,tag=whimc.barrelbot,tag=!whimc.dispenser_bot,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute store result storage whimc:diagnostics area.linked int 1 if entity @e[type=item_display,tag=whimc.barrelbot,tag=!whimc.dispenser_bot,scores={whimc.barrelbot.puzzle_id=$(id)},x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute store result storage whimc:diagnostics area.dispensers int 1 if entity @e[type=item_display,tag=whimc.dispenser_bot,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute store result storage whimc:diagnostics area.functions int 1 if entity @e[type=marker,tag=whimc.barrelbot.function,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute store result storage whimc:diagnostics area.instructors int 1 if entity @e[type=item_display,tag=whimc.instructor,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute store result storage whimc:diagnostics area.managers int 1 if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute store result storage whimc:diagnostics area.blue int 1 if entity @e[type=item_display,tag=whimc.barrelbot,tag=!whimc.dispenser_bot,nbt={Passengers:[{data:{success_function:"touch_blue"}}]},x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute store result storage whimc:diagnostics area.observer int 1 if entity @e[type=item_display,tag=whimc.barrelbot,tag=!whimc.dispenser_bot,nbt={Passengers:[{data:{success_function:"touch_observer"}}]},x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
scoreboard players set $diag_bad_bots whimc.dummy 0
$execute as @e[type=item_display,tag=whimc.barrelbot,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)] unless score @s whimc.barrelbot.bot_id matches 1.. run scoreboard players add $diag_bad_bots whimc.dummy 1
scoreboard players set $diag_bad_instructors whimc.dummy 0
$execute as @e[type=item_display,tag=whimc.instructor,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)] at @s run function whimc:barrelbot/dev/inspect_puzzle/instructor
# Keep the existing inspection counters available to command blocks.
execute store result score $bot_count whimc.dummy run data get storage whimc:diagnostics area.bots
execute store result score $linked_bot_count whimc.dummy run data get storage whimc:diagnostics area.linked
function whimc:barrelbot/dev/inspect_puzzle/features with storage whimc:diagnostics area
