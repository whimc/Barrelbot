# Also remove legacy text displays if a world was saved in edit mode.
kill @e[tag=whimc.editor_outline,predicate=whimc:barrelbot/match_id]
execute as @e[type=interaction,tag=whimc.editor_node,predicate=whimc:barrelbot/match_id] run function whimc:barrelbot/editor/drag/release
kill @e[type=interaction,tag=whimc.editor_node,predicate=whimc:barrelbot/match_id]
kill @e[type=item_display,tag=whimc.node_display,predicate=whimc:barrelbot/match_id]
