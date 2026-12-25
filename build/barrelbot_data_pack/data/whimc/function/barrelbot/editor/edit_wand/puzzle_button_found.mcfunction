execute unless entity @s[scores={whimc.barrelbot.puzzle_id=1..,whimc.barrelbot.puzzle_type_id=1..}] run return run scoreboard players set #success whimc.dummy -1
execute unless function whimc:barrelbot/puzzle_instance/unambiguous run return run scoreboard players set #success whimc.dummy -2
scoreboard players set #success whimc.dummy 1
data remove storage whimc:macro page
data modify storage whimc:macro page.page set value "puzzle"
scoreboard players operation @s whimc.barrelbot.edit_instance_id = $temp whimc.barrelbot.edit_instance_id
execute on passengers run scoreboard players operation @s whimc.barrelbot.edit_instance_id = $temp whimc.barrelbot.edit_instance_id
scoreboard players operation $out whimc.barrelbot.puzzle_id = @s whimc.barrelbot.puzzle_id
tag @s add whimc.edit_subject
