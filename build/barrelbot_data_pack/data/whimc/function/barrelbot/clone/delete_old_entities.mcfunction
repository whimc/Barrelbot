# Blocks have already been copied. Normal feature removal would erase the new inventory.
$execute positioned $(dest_min_x) $(dest_min_y) $(dest_min_z) align xyz as @e[type=minecraft:item_display,tag=whimc.barrelbot,dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)] on passengers run kill @s
$execute positioned $(dest_min_x) $(dest_min_y) $(dest_min_z) align xyz run kill @e[type=minecraft:item_display,tag=whimc.barrelbot,dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
$execute positioned $(dest_min_x) $(dest_min_y) $(dest_min_z) align xyz as @e[type=minecraft:marker,tag=whimc.barrelbot.function,dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)] at @s run function whimc:barrelbot/functions/delete_displays
$execute positioned $(dest_min_x) $(dest_min_y) $(dest_min_z) align xyz run kill @e[type=minecraft:item_display,tag=whimc.instructor,dx=$(vol_x),dy=$(vol_y),dz=$(vol_z)]
