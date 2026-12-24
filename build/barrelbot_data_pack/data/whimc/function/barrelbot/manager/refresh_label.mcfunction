# Run as a manager. Keep player-supplied names out of macro arguments.
execute unless score @s whimc.barrelbot.puzzle_id matches 1.. run return 0
execute unless score @s whimc.barrelbot.puzzle_type_id matches 1.. run return 0
execute store result storage whimc:macro label.id int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
execute store result storage whimc:macro label.type int 1 run scoreboard players get @s whimc.barrelbot.puzzle_type_id
function whimc:barrelbot/manager/write_label with storage whimc:macro label
scoreboard players operation @s whimc.label_revision = $labels whimc.label_revision
scoreboard players operation @s whimc.label_type = @s whimc.barrelbot.puzzle_type_id
