# Stay inside a room when the upper corner is below a roof. Otherwise clear a raised floor.
execute if entity @s[tag=whimc.max_node] if block ~ ~ ~ #minecraft:air run scoreboard players set @s whimc.barrelbot.node_offset -1
execute if score @s whimc.barrelbot.node_offset matches -1 run return run tp @s ~ ~-1 ~
execute unless block ~ ~2 ~ #minecraft:air unless block ~ ~2 ~ #minecraft:replaceable run return 0
scoreboard players set @s whimc.barrelbot.node_offset 1
tp @s ~ ~1 ~
