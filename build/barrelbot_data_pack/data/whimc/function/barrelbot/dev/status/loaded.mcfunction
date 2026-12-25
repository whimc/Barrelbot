data modify storage whimc:diagnostics examples set value []
data remove storage whimc:diagnostics old_dimension
data modify storage whimc:diagnostics old_dimension set from storage whimc:macro instance.dimension
$execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,scores={whimc.barrelbot.puzzle_id=$(id)},limit=6] at @s run function whimc:barrelbot/dev/status/location
data remove storage whimc:macro instance.dimension
data modify storage whimc:macro instance.dimension set from storage whimc:diagnostics old_dimension
function whimc:barrelbot/dev/status/examples
