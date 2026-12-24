execute if data storage whimc:storage {item:{id:"minecraft:honeycomb"}} run return run function whimc:barrelbot/functions/interact/lock
execute if entity @s[tag=whimc.function_display.locked] run scoreboard players set $link_error_flag whimc.dummy 1
execute if entity @s[tag=whimc.function_display.locked] run return 0
execute if data storage whimc:storage item.components."minecraft:custom_data".barrelbot.instruction unless data storage whimc:storage item.components."minecraft:custom_data".barrelbot{instruction:"function"} run scoreboard players set $link_error_flag whimc.dummy 2
execute if data storage whimc:storage item.components."minecraft:custom_data".barrelbot.instruction unless data storage whimc:storage item.components."minecraft:custom_data".barrelbot{instruction:"function"} run return 0
execute unless data storage whimc:storage item.components."minecraft:custom_name" if data storage whimc:storage item.id run scoreboard players set $link_error_flag whimc.dummy 3
execute unless data storage whimc:storage item.components."minecraft:custom_name" if data storage whimc:storage item.id run return 0
execute if data storage whimc:storage item.id run data modify entity @s item set from storage whimc:storage item
execute positioned ~ ~0.35 ~ as @e[type=text_display, tag=whimc.barrelbot.function_text, distance=..0.001, limit=1] run data modify entity @s text set from storage whimc:storage item.components."minecraft:custom_name"
execute unless data storage whimc:storage item.id run item replace entity @s container.0 with barrier[minecraft:enchantment_glint_override=true]
execute unless data storage whimc:storage item.id positioned ~ ~0.35 ~ as @e[type=text_display, tag=whimc.barrelbot.function_text, distance=..0.001, limit=1] run data modify entity @s text set value {text:"Click to link a function item!"}
scoreboard players set $link_success whimc.dummy 1
