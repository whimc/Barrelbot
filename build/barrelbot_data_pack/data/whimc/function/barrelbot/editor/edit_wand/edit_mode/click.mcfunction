advancement revoke @s only whimc:interact/right_click_editor
execute on vehicle on passengers as @s[type=minecraft:interaction,tag=whimc.editor_click] run data remove entity @s interaction
execute unless entity @s[tag=whimc.in_edit_menu] run return 0
scoreboard players operation $temp whimc.barrelbot.edit_instance_id = @s whimc.barrelbot.edit_instance_id
function whimc:barrelbot/editor/edit_wand/math/find_selected_button
execute if score $success whimc.dummy matches 1 run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.3 1
execute if score $success whimc.dummy matches 1 if data storage whimc:storage ClickedButton.command run function whimc:barrelbot/editor/edit_wand/edit_mode/execute_button_action with storage whimc:storage ClickedButton
execute if score $success whimc.dummy matches 1 if data storage whimc:storage ClickedButton.page run function whimc:barrelbot/editor/edit_wand/edit_mode/change_page
