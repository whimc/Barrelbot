advancement revoke @s only whimc:interact/right_click_function
function whimc:barrelbot/functions/interact/prepare_item
tag @s add whimc.clicker
execute as @e[type=interaction, tag=whimc.barrelbot.function_interaction, distance=..6] run function whimc:barrelbot/functions/interact/check_match
tag @s remove whimc.clicker
function whimc:barrelbot/functions/interact/finish_link
