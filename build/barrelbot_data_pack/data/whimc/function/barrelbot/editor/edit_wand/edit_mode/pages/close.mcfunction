execute if entity @s[tag=kmc.ui.prompted] run function kmc.ui:api/close_prompt
execute on vehicle run function whimc:barrelbot/editor/edit_wand/delete_edit_instance
ride @s dismount
tp @s ~ ~ ~
tag @s remove whimc.in_edit_menu
title @s actionbar ""
