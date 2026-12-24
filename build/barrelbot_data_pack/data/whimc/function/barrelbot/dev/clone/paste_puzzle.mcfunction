execute if score $propagate_active whimc.dummy matches 1 run function whimc:barrelbot/clone_paste/busy
execute if score $propagate_active whimc.dummy matches 1 run return 0
execute if score $clone_paste_active whimc.dummy matches 1 run function whimc:barrelbot/clone_paste/busy
execute if score $clone_paste_active whimc.dummy matches 1 run return 0
execute unless function whimc:barrelbot/dev/require_linked_puzzle run return 0
tag @a remove whimc.queue_initiator
tag @s add whimc.queue_initiator
execute store result score $paste_x whimc.dummy run data get entity @s Pos[0]
execute store result score $paste_y whimc.dummy run data get entity @s Pos[1]
execute store result score $paste_z whimc.dummy run data get entity @s Pos[2]
data modify storage whimc:storage clone_paste_queue set value []
function whimc:barrelbot/clone_paste/append_queue_entry
execute as @e[type=text_display, tag=whimc.barrelbot.puzzle_manager, limit=1, predicate=whimc:barrelbot/match_id] run function whimc:barrelbot/clone_paste/prepare_source
function whimc:barrelbot/clone_paste/start
