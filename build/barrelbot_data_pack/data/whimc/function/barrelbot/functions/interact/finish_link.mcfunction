execute if score $link_error_flag whimc.dummy matches 1 run tellraw @s {"text": "This function is locked!", "color": "red"}
execute if score $link_error_flag whimc.dummy matches 2 run tellraw @s {"text": "This instruction already does something! Try a different item instead!", "color": "red"}
execute if score $link_error_flag whimc.dummy matches 3 run tellraw @s {"text": "Try giving this item a name with an anvil before linking it!", "color": "red"}
execute if score $link_success whimc.dummy matches 1 if data storage whimc:storage item.id run item modify entity @s weapon.mainhand whimc:barrelbot/set_function_item
