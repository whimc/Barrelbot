scoreboard players operation $dest_min_x whimc.dummy = $queue_min_x whimc.dummy
scoreboard players operation $dest_min_z whimc.dummy = $queue_min_z whimc.dummy
scoreboard players operation $dest_max_x whimc.dummy = $queue_max_x whimc.dummy
scoreboard players operation $dest_max_z whimc.dummy = $queue_max_z whimc.dummy
function whimc:barrelbot/puzzle_instance/forceload_add_region
data modify storage whimc:storage source_chunks set from storage whimc:storage added_chunks
data modify storage whimc:storage source_required_chunks set from storage whimc:storage required_chunks
data remove storage whimc:storage added_chunks
data remove storage whimc:storage required_chunks
