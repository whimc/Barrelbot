tag @s add whimc.node_display
scoreboard players operation @s whimc.barrelbot.puzzle_id = $temp whimc.barrelbot.puzzle_id
scoreboard players operation @s whimc.barrelbot.node_id = $temp whimc.barrelbot.node_id
data merge entity @s {item:{id:"minecraft:yellow_concrete",count:1},Glowing:1b,glow_color_override:16768256,brightness:{sky:15,block:15},transformation:{scale:[0.55f,0.55f,0.55f]}}
