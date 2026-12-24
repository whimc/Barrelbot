execute unless score @s whimc.barrelbot.puzzle_id matches 1.. run return 0
execute unless score @s whimc.barrelbot.puzzle_type_id matches 1.. run return 0
# The registry is a cache, not an authority for writes. Never let another world
# overwrite a row merely because it reuses the same scoreboard number.
data modify storage whimc:macro instance set value {source:0}
execute at @s run function whimc:barrelbot/puzzle_instance/dimension
execute unless data storage whimc:macro instance.dimension run return 0
data modify storage whimc:macro instance.uuid set from entity @s UUID
execute on passengers if entity @s[tag=whimc.barrelbot.puzzle_storage] run data modify storage whimc:macro instance.bounds set from entity @s data.bounding_box
scoreboard players operation $global whimc.barrelbot.puzzle_id > @s whimc.barrelbot.puzzle_id
scoreboard players operation $global whimc.barrelbot.puzzle_type_id > @s whimc.barrelbot.puzzle_type_id
execute store result storage whimc:macro instance.id int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
execute store result storage whimc:macro instance.type int 1 run scoreboard players get @s whimc.barrelbot.puzzle_type_id
execute store result storage whimc:macro instance.x int 1 run data get entity @s Pos[0]
execute store result storage whimc:macro instance.y int 1 run data get entity @s Pos[1]
execute store result storage whimc:macro instance.z int 1 run data get entity @s Pos[2]
execute on passengers run data modify storage whimc:macro instance.source set from entity @s data.clone_source_id
function whimc:barrelbot/puzzle_instance/register_with_macro with storage whimc:macro instance
execute if score @s whimc.label_revision = $labels whimc.label_revision if score @s whimc.label_type = @s whimc.barrelbot.puzzle_type_id run return 1
function whimc:barrelbot/manager/refresh_label
