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
execute as @a[tag=whimc.queue_initiator,limit=1] run data modify storage whimc:storage queue_world.dimension set from entity @s Dimension
