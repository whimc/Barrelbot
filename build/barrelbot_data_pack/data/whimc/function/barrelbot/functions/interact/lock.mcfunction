execute store result score $locked whimc.dummy if entity @s[tag=whimc.function_display.locked]
execute if score $locked whimc.dummy matches 1 run tag @s remove whimc.function_display.locked
execute if score $locked whimc.dummy matches 0 run tag @s add whimc.function_display.locked
execute if score $locked whimc.dummy matches 1 run particle wax_off ~ ~ ~ 0.3 0.3 0.3 0 10 normal
execute if score $locked whimc.dummy matches 0 run particle wax_on ~ ~ ~ 0.3 0.3 0.3 0 10 normal
execute positioned ~ ~-1 ~ as @e[type=marker,tag=whimc.barrelbot.function,distance=..0.01,limit=1] run function whimc:barrelbot/functions/interact/set_lock
