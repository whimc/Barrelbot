scoreboard players operation $new_id whimc.barrelbot.puzzle_id = @s whimc.barrelbot.puzzle_id
execute on passengers run data modify entity @s data.success_function set from storage whimc:storage clone.success_function
function whimc:barrelbot/clone/get_new_hitbox
