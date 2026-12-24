execute summon marker run function whimc:barrelbot/editor/set_min_marker
execute if entity @s[tag=whimc.editor_node] run scoreboard players operation $min_y whimc.dummy -= @s whimc.barrelbot.node_offset
