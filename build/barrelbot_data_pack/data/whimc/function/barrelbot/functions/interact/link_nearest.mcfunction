function whimc:barrelbot/functions/interact/prepare_item
execute as @e[type=item_display,tag=whimc.function_display,limit=1,sort=nearest,distance=..6] at @s run function whimc:barrelbot/functions/interact/swap_item
execute unless entity @e[type=item_display,tag=whimc.function_display,distance=..6] run tellraw @s {text:"Stand within six blocks of a function.",color:"red"}
function whimc:barrelbot/functions/interact/finish_link
