execute unless function whimc:barrelbot/clone_paste/begin run return 0
data modify storage whimc:clone job set value "update"
execute as @e[type=text_display,limit=1,predicate=whimc:barrelbot/match_id,distance=0..,tag=whimc.barrelbot.puzzle_manager] at @s run function whimc:barrelbot/clone/propagate/propagate_changes
function whimc:barrelbot/clone_paste/start
