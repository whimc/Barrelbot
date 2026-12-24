# In the scratch box, the first block must be air and every adjacent pair must match.
# A failed, unloaded or out-of-world comparison cannot contribute a passing check.
scoreboard players set $clear whimc.dummy 0
execute if block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air if block ~ ~2 ~ minecraft:air if block ~1 ~1 ~ minecraft:air if block ~-1 ~1 ~ minecraft:air if block ~ ~1 ~1 minecraft:air if block ~ ~1 ~-1 minecraft:air run scoreboard players set $clear whimc.dummy 1
execute unless score $clear whimc.dummy matches 1 run return 0
scoreboard players set $air_checks whimc.dummy 0
execute if data storage whimc:clone {box:{vol_x:0}} run scoreboard players add $air_checks whimc.dummy 1
$execute unless data storage whimc:clone {box:{vol_x:0}} if blocks ~1 ~ ~ ~$(vol_x) ~$(vol_y) ~$(vol_z) ~ ~ ~ all run scoreboard players add $air_checks whimc.dummy 1
execute if data storage whimc:clone {box:{vol_y:0}} run scoreboard players add $air_checks whimc.dummy 1
$execute unless data storage whimc:clone {box:{vol_y:0}} if blocks ~ ~1 ~ ~$(vol_x) ~$(vol_y) ~$(vol_z) ~ ~ ~ all run scoreboard players add $air_checks whimc.dummy 1
execute if data storage whimc:clone {box:{vol_z:0}} run scoreboard players add $air_checks whimc.dummy 1
$execute unless data storage whimc:clone {box:{vol_z:0}} if blocks ~ ~ ~1 ~$(vol_x) ~$(vol_y) ~$(vol_z) ~ ~ ~ all run scoreboard players add $air_checks whimc.dummy 1
execute if score $air_checks whimc.dummy matches 3 run return 1
return 0
