function whimc:barrelbot/manager/setup
execute on passengers run data modify entity @s data.success_function set from storage whimc:storage clone.success_function
scoreboard players operation @s whimc.barrelbot.puzzle_type_id = $temp whimc.barrelbot.puzzle_type_id
function whimc:barrelbot/clone/get_new_hitbox
execute on passengers run data modify entity @s data.clone_source_uuid set from storage whimc:clone source_uuid
execute on passengers store result entity @s data.clone_source_id int 1 run scoreboard players get $source_puzzle_id whimc.dummy
function whimc:barrelbot/puzzle_instance/register
