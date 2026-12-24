# Bind only the Instructor blocks inside the linked puzzle, then save their item stacks.
execute unless function whimc:barrelbot/dev/require_linked_puzzle run return 0
execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,limit=1] at @s run function whimc:barrelbot/manager/assign_instructors
function whimc:barrelbot/dev/save_instructors with storage whimc:macro Pos
