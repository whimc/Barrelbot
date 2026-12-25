scoreboard players add @s whimc.barrelbot.step_timer 1
scoreboard players set $reset_timer whimc.dummy 10
execute if block ~ ~1 ~ minecraft:lever[powered=true] run scoreboard players set $reset_timer whimc.dummy 4
execute if block ~ ~1 ~ minecraft:lever[powered=false] run scoreboard players set $reset_timer whimc.dummy 2000000000
# A previously unloaded duplicate can appear mid-run. Pause until the conflict is resolved.
execute if score @s whimc.barrelbot.step_timer >= $reset_timer whimc.dummy if function whimc:barrelbot/puzzle_instance/unambiguous run function whimc:barrelbot/manager/step
