execute unless data storage whimc:storage clone_paste_queue[0] run return run tellraw @s {text:"No destinations found here. Visit older copies to register them and check Review Updates.",color:"yellow"}
execute if data storage whimc:clone {job:"paste"} unless function whimc:barrelbot/clone/undo/size_ok run return run tellraw @s {text:"Nothing pasted. Undo snapshots allow 48 blocks per axis and 32768 blocks total.",color:"red"}
execute if data storage whimc:clone {job:"update"} unless function whimc:barrelbot/clone/propagate/size_ok run return run tellraw @s {text:"Nothing updated. The source exceeds the default 32768-block clone limit.",color:"red"}
tag @a remove whimc.queue_initiator
tag @s add whimc.queue_initiator
function whimc:barrelbot/clone/preview/clear with storage whimc:clone owner
execute if data storage whimc:clone {job:"paste"} run function whimc:barrelbot/clone/undo/select_bank with storage whimc:clone owner
data modify storage whimc:clone completed set value []
data modify storage whimc:clone skipped set value []
execute store result score $clone_count whimc.dummy run data get storage whimc:storage clone_paste_queue
scoreboard players set $copy_count whimc.dummy 0
data modify storage whimc:clone status set value {state:"Running",failures:[],completed:0,skipped:0}
data modify storage whimc:clone status.job set from storage whimc:clone job
data modify storage whimc:clone status.dimension set from storage whimc:storage queue_world.dimension
execute store result storage whimc:clone status.total int 1 run scoreboard players get $clone_count whimc.dummy
execute unless data storage whimc:clone {job:"undo"} store result storage whimc:clone status.source int 1 run scoreboard players get $source_puzzle_id whimc.dummy
tellraw @s ["",{"text":"Processing ","color":"gold"},{"score":{"name":"$clone_count","objective":"whimc.dummy"}},{"text":" locations. Please wait for the final count.","color":"gold"}]
execute if data storage whimc:clone {job:"update"} run tellraw @s {text:"Updating linked copies replaces their puzzles. Undo applies only to new pastes.",color:"yellow"}
execute unless data storage whimc:clone {job:"undo"} run function whimc:barrelbot/clone_paste/load_source_chunks
scoreboard players set $clone_paste_active whimc.dummy 1
scoreboard players set $clone_paste_loading whimc.dummy 0
scoreboard players set $clone_paste_wait whimc.dummy 0
