# Compare an in-memory snapshot in verified empty headroom, then clear it this tick.
# Strict placement and fill suppress neighbor updates and drops.
scoreboard players set $placed whimc.dummy 0
$execute store success score $placed whimc.dummy run place template whimc:undo/$(key)/$(bank)_$(index)_$(phase) ~ ~ ~ none none 1 0 strict
execute unless score $placed whimc.dummy matches 1 run return 0
scoreboard players set $identical whimc.dummy 0
$execute if blocks $(min_x) $(min_y) $(min_z) $(max_x) $(max_y) $(max_z) ~ ~ ~ all run scoreboard players set $identical whimc.dummy 1
$fill ~ ~ ~ ~$(vol_x) ~$(vol_y) ~$(vol_z) air strict
return run scoreboard players get $identical whimc.dummy
