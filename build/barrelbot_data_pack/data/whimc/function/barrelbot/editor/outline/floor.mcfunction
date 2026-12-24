# Project the tint onto a raised walking surface without moving the bounding edges.
execute unless block ~ ~1 ~ #minecraft:air unless block ~ ~1 ~ #minecraft:replaceable if block ~ ~2 ~ #minecraft:air run return run tp @s ~ ~2 ~
tp @s ~ ~1 ~
