# A failed or invalid check must never count as a ready chunk.
scoreboard players set $chunk_loaded whimc.dummy 0
$execute if loaded $(x) 0 $(z) run scoreboard players set $chunk_loaded whimc.dummy 1
execute unless score $chunk_loaded whimc.dummy matches 1 run return 0
data remove storage whimc:storage pending_chunks[-1]
execute if data storage whimc:storage pending_chunks[-1] run return run function whimc:barrelbot/puzzle_instance/check_chunk with storage whimc:storage pending_chunks[-1]
return 1
