scoreboard players set $guard_hit whimc.dummy 0
execute if data entity @s data.bounding_box store result score $guard_hit whimc.dummy run function whimc:barrelbot/clone/safety/intersects with entity @s data.bounding_box
execute if score $guard_hit whimc.dummy matches 1 run function whimc:barrelbot/clone/safety/marker_hit
