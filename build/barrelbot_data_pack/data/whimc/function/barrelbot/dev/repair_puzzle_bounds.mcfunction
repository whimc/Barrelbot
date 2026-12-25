# Restore the linked puzzle's default dimensions after migrating an existing world.
execute unless function whimc:barrelbot/dev/require_linked_puzzle run return 0
execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,limit=1] at @s run function whimc:barrelbot/no_smuggle/compute_default_bounding_box
function whimc:barrelbot/dev/lock_puzzle_items
tellraw @s {text:"Restored the default puzzle bounds. Use the wand to expand them if needed.",color:"yellow"}
