# The nominal handle starts 0.75 above the block origin. node_setup handles floors and ceilings.
$execute positioned $(min_x) $(min_y) $(min_z) positioned ~ ~0.75 ~ summon interaction run function whimc:barrelbot/editor/drag/setup_min_node
$execute positioned $(max_x) $(max_y) $(max_z) positioned ~ ~0.75 ~ summon interaction run function whimc:barrelbot/editor/drag/setup_max_node
