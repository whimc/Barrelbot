execute unless data storage whimc:clone {job:"undo"} run function whimc:barrelbot/clone_paste/compute_dest_bounds
execute if data storage whimc:clone {job:"undo"} run function whimc:barrelbot/clone/undo/load_bounds
function whimc:barrelbot/puzzle_instance/forceload_add_region
scoreboard players set $clone_paste_wait whimc.dummy 0
scoreboard players set $ready_ticks whimc.dummy 0
scoreboard players set $clone_paste_loading whimc.dummy 1
