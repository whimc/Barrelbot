execute unless data storage whimc:clone {job:"undo"} run function whimc:barrelbot/clone_paste/unload_source_chunks
execute if data storage whimc:clone {job:"undo"} run data modify storage whimc:clone completed set from storage whimc:clone skipped
execute if data storage whimc:clone {job:"undo"} run function whimc:barrelbot/clone/undo/store with storage whimc:clone owner
execute if data storage whimc:clone {job:"paste"} if score $copy_count whimc.dummy matches 1.. run function whimc:barrelbot/clone/undo/store with storage whimc:clone owner
tellraw @a[tag=whimc.queue_initiator] ["",{"text":"Completed ","color":"gold"},{"score":{"name":"$copy_count","objective":"whimc.dummy"}}," of ",{"score":{"name":"$clone_count","objective":"whimc.dummy"}},"."]
execute if data storage whimc:clone {job:"paste"} if data storage whimc:clone completed[0] run tellraw @a[tag=whimc.queue_initiator] {text:"Undo this paste before the next paste or reload.",color:"aqua",underlined:true,click_event:{action:"run_command",command:"/function whimc:barrelbot/dev/clone/undo"}}
function whimc:barrelbot/clone_paste/report
tag @a remove whimc.queue_initiator
scoreboard players set $clone_paste_active whimc.dummy 0
scoreboard players set $clone_paste_loading whimc.dummy 0
scoreboard players set $clone_paste_wait whimc.dummy 0
