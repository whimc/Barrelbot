execute if score $propagate_active whimc.dummy matches 1 run function whimc:barrelbot/clone_paste/busy
execute if score $propagate_active whimc.dummy matches 1 run return 0
execute if score $clone_paste_active whimc.dummy matches 1 run function whimc:barrelbot/clone_paste/busy
execute if score $clone_paste_active whimc.dummy matches 1 run return 0
execute unless function whimc:barrelbot/dev/require_linked_puzzle run return 0
tag @a remove whimc.queue_initiator
tag @s add whimc.queue_initiator
execute as @e[type=text_display, limit=1, predicate=whimc:barrelbot/match_id, tag=whimc.barrelbot.puzzle_manager] at @s run function whimc:barrelbot/clone/propagate/propagate_changes
