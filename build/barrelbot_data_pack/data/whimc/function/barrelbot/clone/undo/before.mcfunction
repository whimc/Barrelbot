data modify storage whimc:clone reason set value "There are already Barrelbot objects inside the destination. Inspect the area."
function whimc:barrelbot/clone/undo/features with storage whimc:clone box
execute if data storage whimc:clone features[0] run return 0
data modify storage whimc:clone box.key set from storage whimc:clone player_key
execute store result storage whimc:clone box.index int 1 run data get storage whimc:storage clone_paste_queue
execute store result storage whimc:clone box.bank int 1 run scoreboard players get $next_bank whimc.dummy
data modify storage whimc:clone box.phase set value "before"
data modify storage whimc:clone reason set value "No safe undo snapshot. Leave open air above the whole destination."
return run function whimc:barrelbot/clone/undo/snapshot with storage whimc:clone box
