execute unless function whimc:barrelbot/dev/require_linked_puzzle run return 0
execute as @e[type=text_display, limit=1, predicate=whimc:barrelbot/match_id, tag=whimc.barrelbot.puzzle_manager, sort=nearest] on passengers at @s run function whimc:barrelbot/editor/toggle_edit_mode
