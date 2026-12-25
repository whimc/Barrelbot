scoreboard players set $guard_hit whimc.dummy 0
$execute store result score $guard_hit whimc.dummy run function whimc:barrelbot/clone/safety/point with storage whimc:clone_guard entries[$(i)]
$execute unless score $guard_hit whimc.dummy matches 1 if data storage whimc:clone_guard entries[$(i)].bounds store result score $guard_hit whimc.dummy run function whimc:barrelbot/clone/safety/intersects with storage whimc:clone_guard entries[$(i)].bounds
execute unless score $guard_hit whimc.dummy matches 1 run return 0
$execute if data storage whimc:clone_guard entries[$(i)].uuid run function whimc:barrelbot/clone/safety/live with storage whimc:clone_guard entries[$(i)]
execute unless score $guard_hit whimc.dummy matches 1 run return 0
scoreboard players set $guard_blocked whimc.dummy 1
data modify storage whimc:clone reason set value "A registered puzzle overlaps this area. Check the neighboring bounds and move the destination."
$execute if data storage whimc:clone_guard entries[$(i)].id run function whimc:barrelbot/clone/safety/reason with storage whimc:clone_guard entries[$(i)]
