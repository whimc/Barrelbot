execute unless score @s whimc.barrelbot.bot_id matches 1.. run return run scoreboard players add $diag_bad_instructors whimc.dummy 1
execute unless block ~ ~ ~ #minecraft:shulker_boxes run return run scoreboard players add $diag_bad_instructors whimc.dummy 1
execute store result storage whimc:diagnostics area.instructor int 1 run scoreboard players get @s whimc.barrelbot.bot_id
function whimc:barrelbot/dev/inspect_puzzle/check_instructor with storage whimc:diagnostics area
