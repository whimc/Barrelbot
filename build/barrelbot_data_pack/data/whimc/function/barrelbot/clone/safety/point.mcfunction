$execute if score $guard_min_x whimc.dummy matches ..$(x) if score $guard_max_x whimc.dummy matches $(x).. if score $guard_min_z whimc.dummy matches ..$(z) if score $guard_max_z whimc.dummy matches $(z).. if score $guard_min_y whimc.dummy matches ..$(y) if score $guard_max_y whimc.dummy matches $(y).. run return 1
return 0
