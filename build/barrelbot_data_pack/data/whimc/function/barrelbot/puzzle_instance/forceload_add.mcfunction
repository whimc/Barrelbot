$execute store success score $added whimc.dummy run forceload add $(x) $(z)
execute if score $added whimc.dummy matches 1 run data modify storage whimc:storage added_chunks append from storage whimc:macro chunk
