scoreboard players set $restored whimc.dummy 0
$execute positioned $(x) $(y) $(z) align xyz as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active,scores={whimc.barrelbot.puzzle_id=$(id)},dx=0,dy=0,dz=0,limit=1] run function whimc:barrelbot/clone/undo/restore with storage whimc:clone box
execute if score $restored whimc.dummy matches 1 run return run scoreboard players add $copy_count whimc.dummy 1
data modify storage whimc:clone skipped append from storage whimc:storage clone_paste_queue[0]
$tellraw @a[tag=whimc.queue_initiator] {text:"Undo skipped $(x) $(y) $(z). The copy changed, is running, lacks clear headroom or its snapshot expired.",color:"yellow"}
