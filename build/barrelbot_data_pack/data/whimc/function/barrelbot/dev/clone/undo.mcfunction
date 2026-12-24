execute if score $clone_paste_active whimc.dummy matches 1 run return run function whimc:barrelbot/clone_paste/busy
function whimc:barrelbot/clone/undo/identify
data modify storage whimc:storage clone_paste_queue set value []
function whimc:barrelbot/clone/undo/recall with storage whimc:clone owner
execute unless data storage whimc:storage clone_paste_queue[0] run return run tellraw @s {text:"You have no new copies to undo.",color:"yellow"}
data modify storage whimc:storage queue_world.dimension set from storage whimc:storage clone_paste_queue[0].dimension
data modify storage whimc:clone job set value "undo"
function whimc:barrelbot/clone_paste/start
