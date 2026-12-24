execute summon marker run function whimc:barrelbot/editor/set_max_marker
execute if entity @s[tag=whimc.editor_node] run scoreboard players operation $max_y whimc.dummy -= @s whimc.barrelbot.node_offset
