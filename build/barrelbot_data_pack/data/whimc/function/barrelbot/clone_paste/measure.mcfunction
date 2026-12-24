# Store the exact inclusive block rectangle and its outside edges for previews and undo.
data modify storage whimc:clone box set from storage whimc:storage clone_paste_queue[0]
execute store result storage whimc:clone box.min_x int 1 run scoreboard players get $dest_min_x whimc.dummy
execute store result storage whimc:clone box.max_x int 1 run scoreboard players get $dest_max_x whimc.dummy
scoreboard players operation $edge whimc.dummy = $dest_max_x whimc.dummy
execute store result storage whimc:clone box.end_x int 1 run scoreboard players add $edge whimc.dummy 1
execute store result storage whimc:clone box.size_x int 1 run scoreboard players operation $edge whimc.dummy -= $dest_min_x whimc.dummy
execute store result storage whimc:clone box.vol_x int 1 run scoreboard players remove $edge whimc.dummy 1
execute store result storage whimc:clone box.min_y int 1 run scoreboard players get $dest_min_y whimc.dummy
execute store result storage whimc:clone box.max_y int 1 run scoreboard players get $dest_max_y whimc.dummy
scoreboard players operation $edge whimc.dummy = $dest_max_y whimc.dummy
execute store result storage whimc:clone box.end_y int 1 run scoreboard players add $edge whimc.dummy 1
execute store result storage whimc:clone box.size_y int 1 run scoreboard players operation $edge whimc.dummy -= $dest_min_y whimc.dummy
execute store result storage whimc:clone box.vol_y int 1 run scoreboard players remove $edge whimc.dummy 1
execute store result storage whimc:clone box.min_z int 1 run scoreboard players get $dest_min_z whimc.dummy
execute store result storage whimc:clone box.max_z int 1 run scoreboard players get $dest_max_z whimc.dummy
scoreboard players operation $edge whimc.dummy = $dest_max_z whimc.dummy
execute store result storage whimc:clone box.end_z int 1 run scoreboard players add $edge whimc.dummy 1
execute store result storage whimc:clone box.size_z int 1 run scoreboard players operation $edge whimc.dummy -= $dest_min_z whimc.dummy
execute store result storage whimc:clone box.vol_z int 1 run scoreboard players remove $edge whimc.dummy 1
