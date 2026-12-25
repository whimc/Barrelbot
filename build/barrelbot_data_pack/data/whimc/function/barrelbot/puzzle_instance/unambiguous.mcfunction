execute unless score @s whimc.barrelbot.puzzle_id matches 1.. run return 0
execute store result storage whimc:macro identity.id int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
return run function whimc:barrelbot/puzzle_instance/unique with storage whimc:macro identity
