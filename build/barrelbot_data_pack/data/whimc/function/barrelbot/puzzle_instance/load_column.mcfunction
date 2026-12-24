execute store result storage whimc:macro chunk.z int 1 run scoreboard players get $chunk_z whimc.dummy
data modify storage whimc:storage required_chunks append from storage whimc:macro chunk
function whimc:barrelbot/puzzle_instance/forceload_add with storage whimc:macro chunk
scoreboard players add $chunk_z whimc.dummy 16
execute if score $chunk_z whimc.dummy <= $dest_max_z whimc.dummy run function whimc:barrelbot/puzzle_instance/load_column
