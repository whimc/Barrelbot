tag @s remove whimc.new_outline
tag @s add whimc.editor_outline
scoreboard players operation @s whimc.barrelbot.puzzle_id = $temp whimc.barrelbot.puzzle_id
execute if entity @s[tag=whimc.editor_floor] run data merge entity @s {block_state:"minecraft:yellow_stained_glass",brightness:{sky:15,block:15},view_range:2f,transformation:{scale:[1.0f,0.015625f,1.0f]}}
execute unless entity @s[tag=whimc.editor_floor] run data merge entity @s {block_state:"minecraft:yellow_concrete",brightness:{sky:15,block:15},view_range:2f,Glowing:1b,glow_color_override:16768256,transformation:{scale:[0.0625f,0.0625f,0.0625f]}}
