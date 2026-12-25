# Inventory, recipe, position and identity checks protect edits that /execute if blocks misses.
data modify storage whimc:clone features set value []
$execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z),sort=nearest] run function whimc:barrelbot/clone/undo/capture
$execute as @e[type=item_display,tag=whimc.barrelbot,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z),sort=nearest] run function whimc:barrelbot/clone/undo/capture
$execute as @e[type=item_display,tag=whimc.instructor,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z),sort=nearest] run function whimc:barrelbot/clone/undo/capture
$execute as @e[type=marker,tag=whimc.barrelbot.function,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z),sort=nearest] run function whimc:barrelbot/clone/undo/capture_function
