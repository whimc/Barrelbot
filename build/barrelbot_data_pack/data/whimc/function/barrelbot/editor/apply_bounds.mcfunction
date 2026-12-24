# Keep dragging the same handle across an axis, but save the ordered corners drawn by outline/adjust.
execute store result entity @s data.bounding_box.min_x int 1 run scoreboard players get $real_min_x whimc.dummy
execute store result entity @s data.bounding_box.min_y int 1 run scoreboard players get $real_min_y whimc.dummy
execute store result entity @s data.bounding_box.min_z int 1 run scoreboard players get $real_min_z whimc.dummy
execute store result entity @s data.bounding_box.max_x int 1 run scoreboard players get $real_max_x whimc.dummy
execute store result entity @s data.bounding_box.max_y int 1 run scoreboard players get $real_max_y whimc.dummy
execute store result entity @s data.bounding_box.max_z int 1 run scoreboard players get $real_max_z whimc.dummy
