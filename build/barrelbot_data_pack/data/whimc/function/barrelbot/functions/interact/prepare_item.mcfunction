data modify storage whimc:storage item set value {}
data modify storage whimc:storage item set from entity @s SelectedItem
data modify storage whimc:storage item.components."minecraft:enchantment_glint_override" set value true
scoreboard players set $link_error_flag whimc.dummy 0
scoreboard players set $link_success whimc.dummy 0
