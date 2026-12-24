function whimc:barrelbot/clone_paste/compute_dest_bounds
data modify storage whimc:clone box merge from storage whimc:clone owner
function whimc:barrelbot/clone/preview/draw with storage whimc:clone box
data remove storage whimc:storage clone_paste_queue[0]
execute if data storage whimc:storage clone_paste_queue[0] run function whimc:barrelbot/clone/preview/next
