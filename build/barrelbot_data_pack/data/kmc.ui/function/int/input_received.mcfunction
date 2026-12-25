advancement revoke @s only kmc.ui:text_input/receive_input
# Opening the prompt also inserts blank books, which fire inventory_changed.
execute unless entity @s[tag=kmc.ui.prompted] run return 0
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{"kmc.ui.text_input":true}] run return 0
execute unless data entity @s SelectedItem.components."minecraft:writable_book_content".pages[0] unless data entity @s SelectedItem.components."minecraft:written_book_content".pages[0] run return 0
function kmc.ui:int/input_received/nested_execute_0
function #kmc:hook/text_input/process_input
function kmc.ui:api/close_prompt
