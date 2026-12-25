execute unless block ~ ~ ~ barrel run tellraw @s {text:"Stand in the barrel to repair, or run this function positioned at it.",color:"red"}
execute unless block ~ ~ ~ barrel run return 0
execute align xyz if entity @e[type=item_display,tag=whimc.barrelbot,dx=0,dy=0,dz=0] run tellraw @s {text:"A barrelbot display is already present here.",color:"yellow"}
execute align xyz if entity @e[type=item_display,tag=whimc.barrelbot,dx=0,dy=0,dz=0] run return 0
execute summon marker run function whimc:barrelbot/manager/get_execution_direction
execute align xyz positioned ~0.5 ~0.5 ~0.5 summon item_display run function whimc:barrelbot/bot/setup
execute align xyz if entity @e[type=item_display,tag=whimc.barrelbot,dx=0,dy=0,dz=0] run tellraw @s {text:"Spawned missing barrelbot display.",color:"green"}
