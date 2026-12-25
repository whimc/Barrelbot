execute store result storage whimc:clone status.completed int 1 run scoreboard players get $copy_count whimc.dummy
execute store result storage whimc:clone status.skipped int 1 run data get storage whimc:clone status.failures
data modify storage whimc:clone status.state set value "Finished"
execute if data storage whimc:clone status.failures[0] run tellraw @a[tag=whimc.queue_initiator] {text:"Review skipped locations in Clone Status",color:"aqua",underlined:true,click_event:{action:"run_command",command:"/function whimc:barrelbot/dev/clone_status"}}
