# Updating a larger source must not overwrite another puzzle button.
$execute store result score $managers whimc.dummy if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,x=$(min_x),y=$(min_y),z=$(min_z),dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
