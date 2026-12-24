execute if score $cascade_iz whimc.dummy >= $temp whimc.barrelbot.cascade.z run return 0
scoreboard players operation $offset_x whimc.dummy = $cascade_ix whimc.dummy
scoreboard players operation $offset_x whimc.dummy *= $jump_x whimc.dummy
scoreboard players operation $offset_z whimc.dummy = $cascade_iz whimc.dummy
scoreboard players operation $offset_z whimc.dummy *= $jump_z whimc.dummy
scoreboard players operation $paste_x whimc.dummy = $source_x whimc.dummy
scoreboard players operation $paste_x whimc.dummy += $offset_x whimc.dummy
scoreboard players operation $paste_y whimc.dummy = $source_y whimc.dummy
scoreboard players operation $paste_z whimc.dummy = $source_z whimc.dummy
scoreboard players operation $paste_z whimc.dummy += $offset_z whimc.dummy
execute unless score $cascade_ix whimc.dummy matches 0 run function whimc:barrelbot/clone_paste/append_queue_entry
execute if score $cascade_ix whimc.dummy matches 0 unless score $cascade_iz whimc.dummy matches 0 run function whimc:barrelbot/clone_paste/append_queue_entry
scoreboard players add $cascade_iz whimc.dummy 1
function whimc:barrelbot/clone_paste/build_cascade_loop_z
