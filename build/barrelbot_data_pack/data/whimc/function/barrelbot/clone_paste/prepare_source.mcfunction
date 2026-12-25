execute if data entity @s Passengers[{Tags:["whimc.edit_mode"]}] run return 0
execute at @s unless block ~ ~ ~ #minecraft:buttons run return 0
execute at @s align xyz store result score $anchor_count whimc.dummy if entity @e[tag=whimc.barrelbot.puzzle_manager,dx=0,dy=0,dz=0]
execute unless score $anchor_count whimc.dummy matches 1 run return 0
data remove storage whimc:clone source_bounds
execute on passengers run data modify storage whimc:clone source_bounds set from entity @s data.bounding_box
execute unless data storage whimc:clone source_bounds.min_x run return 0
execute unless data storage whimc:clone source_bounds.min_y run return 0
execute unless data storage whimc:clone source_bounds.min_z run return 0
execute unless data storage whimc:clone source_bounds.max_x run return 0
execute unless data storage whimc:clone source_bounds.max_y run return 0
execute unless data storage whimc:clone source_bounds.max_z run return 0
data modify storage whimc:storage clone.success_function set value "touch_green"
execute on passengers run data modify storage whimc:storage clone.success_function set from entity @s data.success_function
execute store result score $source_x whimc.dummy run data get entity @s Pos[0]
execute store result score $source_y whimc.dummy run data get entity @s Pos[1]
execute store result score $source_z whimc.dummy run data get entity @s Pos[2]
scoreboard players operation $temp whimc.barrelbot.puzzle_type_id = @s whimc.barrelbot.puzzle_type_id
execute store result score $source_puzzle_id whimc.dummy run scoreboard players get @s whimc.barrelbot.puzzle_id
function whimc:barrelbot/manager/get_dimensions

# Keep queue bounds separate from the editor's and ticking managers' temporary scores.
scoreboard players operation $queue_min_x whimc.dummy = $real_min_x whimc.dummy
scoreboard players operation $queue_min_z whimc.dummy = $real_min_z whimc.dummy
scoreboard players operation $queue_max_x whimc.dummy = $real_max_x whimc.dummy
scoreboard players operation $queue_max_z whimc.dummy = $real_max_z whimc.dummy
scoreboard players operation $queue_width whimc.dummy = $size_x whimc.dummy
scoreboard players operation $queue_depth whimc.dummy = $size_z whimc.dummy
data modify storage whimc:storage queue_world set value {dimension:"minecraft:overworld"}
scoreboard players operation $queue_min_y whimc.dummy = $real_min_y whimc.dummy
scoreboard players operation $queue_height whimc.dummy = $size_y whimc.dummy
execute unless score $source_x whimc.dummy >= $real_min_x whimc.dummy run return 0
execute unless score $source_y whimc.dummy >= $real_min_y whimc.dummy run return 0
execute unless score $source_z whimc.dummy >= $real_min_z whimc.dummy run return 0
execute unless score $source_x whimc.dummy <= $real_max_x whimc.dummy run return 0
execute unless score $source_y whimc.dummy <= $real_max_y whimc.dummy run return 0
execute unless score $source_z whimc.dummy <= $real_max_z whimc.dummy run return 0
data modify storage whimc:clone source_uuid set from entity @s UUID
data modify storage whimc:clone source_anchor set from entity @s Pos
scoreboard players operation $source_type whimc.dummy = @s whimc.barrelbot.puzzle_type_id
scoreboard players set $valid_source whimc.dummy 1
