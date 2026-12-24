# Lift the hitbox above floor blocks while keeping floor(Pos) equal to the selected block.
$execute positioned $(min_x) $(min_y) $(min_z) positioned ~ ~0.75 ~ summon interaction run function whimc:barrelbot/editor/drag/setup_min_node
$execute positioned $(max_x) $(max_y) $(max_z) positioned ~ ~0.75 ~ summon interaction run function whimc:barrelbot/editor/drag/setup_max_node
