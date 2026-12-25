scoreboard players operation $chunk_z whimc.dummy = $first_chunk_z whimc.dummy
execute store result storage whimc:macro chunk.x int 1 run scoreboard players get $chunk_x whimc.dummy
function whimc:barrelbot/puzzle_instance/load_column
scoreboard players add $chunk_x whimc.dummy 16
execute if score $chunk_x whimc.dummy <= $dest_max_x whimc.dummy run function whimc:barrelbot/puzzle_instance/load_row
