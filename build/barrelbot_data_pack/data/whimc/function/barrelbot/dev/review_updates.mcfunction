# Same candidate selection as propagation, without adding tickets or touching terrain.
execute unless function whimc:barrelbot/dev/plan_updates run return 0
execute store result score $total_targets whimc.dummy run data get storage whimc:storage clone_paste_queue
tellraw @s [{text:"Source #",color:"aqua"},{score:{name:"$source_puzzle_id",objective:"whimc.dummy"}},{text:" • "},{nbt:"queue_world.dimension",storage:"whimc:storage"},{text:" • candidate copies "},{score:{name:"$total_targets",objective:"whimc.dummy"}}]
data modify storage whimc:clone review set value []
execute if data storage whimc:storage clone_paste_queue[0] run function whimc:barrelbot/dev/review_updates/next with storage whimc:storage clone_paste_queue[0]
execute if score $total_targets whimc.dummy matches 9.. run tellraw @s {text:"View all candidate locations",color:"aqua",underlined:true,click_event:{action:"run_command",command:"/data get storage whimc:clone review"}}
execute if score $total_targets whimc.dummy matches 0 run tellraw @s {text:"Visit copies once to register their current world and check Puzzle Registry.",color:"yellow"}
tellraw @s {text:"No writes. Legacy matches use type and number. Propagation rechecks each destination and cannot be undone.",color:"yellow"}
