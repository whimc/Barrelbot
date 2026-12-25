# Recheck the exact manager originally selected, including after a world change.
scoreboard players reset $temp whimc.barrelbot.puzzle_id
scoreboard players operation $temp whimc.barrelbot.puzzle_id = @s whimc.barrelbot.puzzle_id
execute unless score $temp whimc.barrelbot.puzzle_id matches 1.. run return run function whimc:barrelbot/dev/no_link
execute unless entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,scores={whimc.barrelbot.puzzle_type_id=1..},predicate=whimc:barrelbot/match_id] run return run function whimc:barrelbot/dev/no_link
execute unless function whimc:barrelbot/puzzle_instance/unambiguous run return run function whimc:barrelbot/dev/duplicate
function whimc:barrelbot/dev/selection_key
return run function whimc:barrelbot/dev/verify with storage whimc:macro link
