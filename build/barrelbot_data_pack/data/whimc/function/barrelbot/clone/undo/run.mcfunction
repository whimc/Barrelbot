scoreboard players set $restored whimc.dummy 0
data modify storage whimc:clone reason set value "Undo needs one unchanged, stopped copy. Inspect missing or duplicate IDs."
execute store result score $target_unique whimc.dummy run function whimc:barrelbot/puzzle_instance/unique with storage whimc:clone box
$execute if score $target_unique whimc.dummy matches 1 positioned $(x) $(y) $(z) align xyz as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active,scores={whimc.barrelbot.puzzle_id=$(id)},dx=0,dy=0,dz=0,limit=1] run function whimc:barrelbot/clone/undo/restore with storage whimc:clone box
execute if score $restored whimc.dummy matches 1 run return run scoreboard players add $copy_count whimc.dummy 1
function whimc:barrelbot/clone_paste/skip with storage whimc:storage clone_paste_queue[0]
