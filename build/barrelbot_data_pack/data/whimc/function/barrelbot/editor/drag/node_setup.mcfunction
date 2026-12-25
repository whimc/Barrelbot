tag @s add whimc.editor_node
data merge entity @s {response:true, width: 1.0f, height: 1.0f}
execute store result score @s whimc.barrelbot.node_id run scoreboard players add $global whimc.barrelbot.node_id 1
scoreboard players operation @s whimc.barrelbot.puzzle_id = $temp whimc.barrelbot.puzzle_id
# Old bounds can include a block below the walking surface or end directly below a ceiling.
# Keep a fixed offset while dragging. set_min and set_max subtract it from the saved corner.
scoreboard players set @s whimc.barrelbot.node_offset 0
execute unless block ~ ~1 ~ #minecraft:air unless block ~ ~1 ~ #minecraft:replaceable run function whimc:barrelbot/editor/drag/offset_node
# Place the visible handle at the centre of the hitbox, independently of passenger offsets.
scoreboard players operation $temp whimc.barrelbot.node_id = @s whimc.barrelbot.node_id
execute at @s positioned ~ ~0.5 ~ summon item_display run function whimc:barrelbot/editor/drag/display_setup
