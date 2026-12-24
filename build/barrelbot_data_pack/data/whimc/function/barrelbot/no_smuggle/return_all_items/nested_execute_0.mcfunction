data modify storage whimc:storage Inventory set from entity @s Inventory
execute store result score $item_count whimc.dummy if data storage whimc:storage Inventory[]
scoreboard players set $item_returned whimc.dummy 0
function whimc:barrelbot/no_smuggle/recursively_return_items
