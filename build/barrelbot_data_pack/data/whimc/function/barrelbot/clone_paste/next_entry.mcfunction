$execute in $(dimension) unless data storage whimc:storage clone_paste_queue[0] run return run function whimc:barrelbot/clone_paste/finish
$execute in $(dimension) unless score $clone_paste_loading whimc.dummy matches 1 run return run function whimc:barrelbot/clone_paste/load_dest_chunks
$execute in $(dimension) run function whimc:barrelbot/clone_paste/process_entry with storage whimc:storage clone_paste_queue[0]
$execute in $(dimension) run function whimc:barrelbot/clone_paste/unload_dest_chunks
data remove storage whimc:storage clone_paste_queue[0]
scoreboard players set $clone_paste_loading whimc.dummy 0
scoreboard players set $clone_paste_wait whimc.dummy 5
