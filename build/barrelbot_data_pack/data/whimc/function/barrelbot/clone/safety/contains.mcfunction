# Check both endpoints because old puzzles could save their corners in either order.
$execute unless score $guard_min_x whimc.dummy matches ..$(min_x) run return 0
$execute unless score $guard_min_x whimc.dummy matches ..$(max_x) run return 0
$execute unless score $guard_max_x whimc.dummy matches $(min_x).. run return 0
$execute unless score $guard_max_x whimc.dummy matches $(max_x).. run return 0
$execute unless score $guard_min_y whimc.dummy matches ..$(min_y) run return 0
$execute unless score $guard_min_y whimc.dummy matches ..$(max_y) run return 0
$execute unless score $guard_max_y whimc.dummy matches $(min_y).. run return 0
$execute unless score $guard_max_y whimc.dummy matches $(max_y).. run return 0
$execute unless score $guard_min_z whimc.dummy matches ..$(min_z) run return 0
$execute unless score $guard_min_z whimc.dummy matches ..$(max_z) run return 0
$execute unless score $guard_max_z whimc.dummy matches $(min_z).. run return 0
$execute unless score $guard_max_z whimc.dummy matches $(max_z).. run return 0
return 1
