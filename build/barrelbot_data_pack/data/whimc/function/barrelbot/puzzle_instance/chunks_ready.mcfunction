# Include pre-existing tickets in both regions. Undo has no source region.
execute unless data storage whimc:storage required_chunks[0] run return 0
execute unless data storage whimc:clone {job:"undo"} unless data storage whimc:storage source_required_chunks[0] run return 0
data modify storage whimc:storage pending_chunks set from storage whimc:storage required_chunks
execute unless data storage whimc:clone {job:"undo"} run data modify storage whimc:storage pending_chunks append from storage whimc:storage source_required_chunks[]
return run function whimc:barrelbot/puzzle_instance/check_chunk with storage whimc:storage pending_chunks[-1]
