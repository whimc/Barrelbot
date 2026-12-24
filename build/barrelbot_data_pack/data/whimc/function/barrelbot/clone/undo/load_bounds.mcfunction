data modify storage whimc:clone box set from storage whimc:storage clone_paste_queue[0]
execute store result score $dest_min_x whimc.dummy run data get storage whimc:clone box.min_x
execute store result score $dest_max_x whimc.dummy run data get storage whimc:clone box.max_x
execute store result score $dest_min_z whimc.dummy run data get storage whimc:clone box.min_z
execute store result score $dest_max_z whimc.dummy run data get storage whimc:clone box.max_z
