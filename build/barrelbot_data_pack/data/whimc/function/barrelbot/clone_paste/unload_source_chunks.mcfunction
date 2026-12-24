data modify storage whimc:storage added_chunks set from storage whimc:storage source_chunks
function whimc:barrelbot/puzzle_instance/forceload_remove_region
data remove storage whimc:storage source_chunks
data remove storage whimc:storage source_required_chunks
data remove storage whimc:storage added_chunks
