scoreboard players operation $temp whimc.barrelbot.node_id = @s whimc.barrelbot.node_id
execute unless entity @e[type=interaction,tag=whimc.editor_node,predicate=whimc:barrelbot/match_node_id,limit=1] run return run tag @s remove whimc.dragging_node
# Point three blocks ahead, snap to the same offset used at spawn, and update only on a block change.
execute anchored eyes positioned ^ ^ ^3 positioned ~ ~-0.75 ~ align xyz positioned ~0.5 ~0.75 ~0.5 as @e[type=interaction,tag=whimc.editor_node,predicate=whimc:barrelbot/match_node_id,limit=1] unless entity @s[distance=..0.01] run function whimc:barrelbot/editor/drag/node_tick
