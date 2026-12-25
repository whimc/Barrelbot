scoreboard players set $guard_fits whimc.dummy 0
execute store result score $guard_fits whimc.dummy run function whimc:barrelbot/clone/safety/contains with entity @s data.bounding_box
execute unless score $guard_fits whimc.dummy matches 1 run return 0
data modify storage whimc:clone_guard target set from entity @s UUID
data modify storage whimc:clone_guard target_pos set from entity @s Pos
data modify storage whimc:clone_guard old_box set from entity @s data.bounding_box
