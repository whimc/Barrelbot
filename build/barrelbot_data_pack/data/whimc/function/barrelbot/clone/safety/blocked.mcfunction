scoreboard players set $guard_blocked whimc.dummy 1
data modify storage whimc:clone reason set value "Another puzzle overlaps the destination or its undo space. Move the destination or repair the overlapping bounds."
execute if score @s whimc.barrelbot.puzzle_id matches 1.. store result storage whimc:clone_guard conflict.id int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
execute if score @s whimc.barrelbot.puzzle_id matches 1.. run function whimc:barrelbot/clone/safety/reason with storage whimc:clone_guard conflict
