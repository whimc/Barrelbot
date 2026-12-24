# As a loaded manager at its button. Do not relink entities or refresh the registry.
data modify storage whimc:diagnostics manager set value {id:0,type:0}
data modify storage whimc:diagnostics manager.dimension set from storage whimc:diagnostics view.dimension
data modify storage whimc:diagnostics manager.uuid set from entity @s UUID
execute store result storage whimc:diagnostics manager.x int 1 run data get entity @s Pos[0]
execute store result storage whimc:diagnostics manager.y int 1 run data get entity @s Pos[1]
execute store result storage whimc:diagnostics manager.z int 1 run data get entity @s Pos[2]
execute if score @s whimc.barrelbot.puzzle_id matches 1.. store result storage whimc:diagnostics manager.id int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
execute if score @s whimc.barrelbot.puzzle_type_id matches 1.. store result storage whimc:diagnostics manager.type int 1 run scoreboard players get @s whimc.barrelbot.puzzle_type_id
execute if block ~ ~ ~ #minecraft:buttons run data modify storage whimc:diagnostics manager.button set value 1b
execute on passengers if entity @s[type=marker,tag=whimc.barrelbot.puzzle_storage] run data modify storage whimc:diagnostics manager.bounds set from entity @s data.bounding_box
execute on passengers if entity @s[type=marker,tag=whimc.barrelbot.puzzle_storage] run data modify storage whimc:diagnostics manager.goal set from entity @s data.success_function
execute if function whimc:barrelbot/dev/status/valid_bounds run data modify storage whimc:diagnostics manager.bounded set value 1b
function whimc:barrelbot/dev/status/identity with storage whimc:diagnostics manager
