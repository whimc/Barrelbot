# Protect a damaged or partially loaded manager even if it lacks a usable bounding box.
$execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(dy),dz=$(vol_z)] unless entity @s[scores={whimc.barrelbot.puzzle_id=$(id)},x=$(x),y=$(y),z=$(z),dx=0,dy=0,dz=0] run function whimc:barrelbot/clone/safety/blocked
execute if score $guard_blocked whimc.dummy matches 1 run return 0
$execute as @e[type=marker,tag=whimc.barrelbot.puzzle_storage,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(dy),dz=$(vol_z)] run function whimc:barrelbot/clone/safety/marker_hit
