# Block displays start at the block origin. Centre the 1/16-block edges on the boundaries.
$execute if entity @s[tag=whimc.editor_floor] positioned $(min_x).0 $(min_y).0 $(min_z).0 run function whimc:barrelbot/editor/outline/floor
$execute unless entity @s[tag=whimc.editor_floor] positioned $(min_x).0 $(min_y).0 $(min_z).0 run tp @s ~-0.03125 ~-0.03125 ~-0.03125
execute if entity @s[tag=whimc.stretch_x] store result entity @s transformation.scale[0] float 1 run scoreboard players get $size_x whimc.dummy
execute if entity @s[tag=whimc.stretch_y] store result entity @s transformation.scale[1] float 1 run scoreboard players get $size_y whimc.dummy
execute if entity @s[tag=whimc.stretch_z] store result entity @s transformation.scale[2] float 1 run scoreboard players get $size_z whimc.dummy
execute if entity @s[tag=whimc.far_x] store result entity @s transformation.translation[0] float 1 run scoreboard players get $size_x whimc.dummy
execute if entity @s[tag=whimc.far_y] store result entity @s transformation.translation[1] float 1 run scoreboard players get $size_y whimc.dummy
execute if entity @s[tag=whimc.far_z] store result entity @s transformation.translation[2] float 1 run scoreboard players get $size_z whimc.dummy
