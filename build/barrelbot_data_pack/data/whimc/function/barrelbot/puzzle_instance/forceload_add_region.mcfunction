# /forceload accepts block coordinates. Visit each chunk once, including negative X/Z.
# A ticket that predated this job still needs a readiness check but must not be removed.
data modify storage whimc:storage required_chunks set value []
data modify storage whimc:storage added_chunks set value []
scoreboard players operation $chunk_x whimc.dummy = $dest_min_x whimc.dummy
scoreboard players operation $chunk_x whimc.dummy /= #16 whimc.const
scoreboard players operation $chunk_x whimc.dummy *= #16 whimc.const
scoreboard players operation $first_chunk_z whimc.dummy = $dest_min_z whimc.dummy
scoreboard players operation $first_chunk_z whimc.dummy /= #16 whimc.const
scoreboard players operation $first_chunk_z whimc.dummy *= #16 whimc.const
function whimc:barrelbot/puzzle_instance/load_row
