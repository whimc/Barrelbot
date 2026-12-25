scoreboard players operation @s whimc.barrelbot.puzzle_id = $temp whimc.barrelbot.puzzle_id
data modify storage whimc:storage current_function set value {}
execute at @s positioned ~ ~1 ~ as @e[type=item_display, limit=1, distance=..0.001, tag=whimc.function_display] run data modify storage whimc:storage current_function.id set from entity @s item.components."minecraft:custom_name"
execute unless data storage whimc:storage current_function.id run return 0
data modify storage whimc:storage current_function.function set from block ~ ~ ~ Items
execute unless data storage whimc:storage current_function.function[] run return 0
data modify storage whimc:storage current_function.length set from storage whimc:storage current_function.function[-1].Slot
data modify storage whimc:storage current_function.Pos set from entity @s Pos
data modify storage whimc:storage functions append from storage whimc:storage current_function
