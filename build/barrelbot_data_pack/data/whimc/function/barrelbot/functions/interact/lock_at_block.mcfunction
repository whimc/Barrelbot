scoreboard players set $raycast whimc.dummy 0
execute positioned ~0.5 ~1.5 ~0.5 as @e[type=item_display,tag=whimc.function_display,distance=..0.01,limit=1] run function whimc:barrelbot/functions/interact/lock
