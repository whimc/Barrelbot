$execute in $(dimension) unless data storage whimc:storage clone_paste_queue[0] run return run function whimc:barrelbot/clone_paste/finish
$execute in $(dimension) unless score $clone_paste_loading whimc.dummy matches 1 run return run function whimc:barrelbot/clone_paste/load_dest_chunks

# Give newly loaded entities a tick to join their chunks, then verify the entire footprint again.
scoreboard players add $clone_paste_wait whimc.dummy 1
$execute in $(dimension) store result score $chunks_ready whimc.dummy run function whimc:barrelbot/puzzle_instance/chunks_ready
execute unless score $chunks_ready whimc.dummy matches 1 run scoreboard players set $ready_ticks whimc.dummy 0
execute if score $chunks_ready whimc.dummy matches 1 run scoreboard players add $ready_ticks whimc.dummy 1
execute if score $clone_paste_wait whimc.dummy matches 100 unless score $ready_ticks whimc.dummy matches 2.. run tellraw @a[tag=whimc.queue_initiator] {text:"Still loading the puzzle area. This location will be skipped after 30 seconds at normal tick speed.",color:"yellow"}
execute unless score $ready_ticks whimc.dummy matches 2.. if score $clone_paste_wait whimc.dummy matches ..599 run return 0

$execute in $(dimension) if score $ready_ticks whimc.dummy matches 2.. run function whimc:barrelbot/clone_paste/process_entry with storage whimc:storage clone_paste_queue[0]
execute unless score $ready_ticks whimc.dummy matches 2.. run data modify storage whimc:clone reason set value "The puzzle area did not finish loading in time."
execute unless score $ready_ticks whimc.dummy matches 2.. if data storage whimc:storage pending_chunks[-1] run function whimc:barrelbot/puzzle_instance/chunk_timeout with storage whimc:storage pending_chunks[-1]
$execute in $(dimension) unless score $ready_ticks whimc.dummy matches 2.. run function whimc:barrelbot/clone_paste/skip with storage whimc:storage clone_paste_queue[0]
$execute in $(dimension) run function whimc:barrelbot/clone_paste/unload_dest_chunks
data remove storage whimc:storage clone_paste_queue[0]
scoreboard players set $clone_paste_loading whimc.dummy 0
scoreboard players set $clone_paste_wait whimc.dummy 0
