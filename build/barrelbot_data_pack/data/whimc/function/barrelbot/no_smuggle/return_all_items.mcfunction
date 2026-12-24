tag @s remove whimc.in_puzzle
function whimc:barrelbot/no_smuggle/read_inventory
execute unless data storage whimc:storage Inventory[{components:{"minecraft:custom_data":{barrelbot:{puzzle_item:1b}}}}] unless data storage whimc:storage Inventory[{tag:{barrelbot:{puzzle_item:1b}}}] run return 0
function whimc:barrelbot/no_smuggle/return_all_items/nested_execute_0
execute if score $item_returned whimc.dummy matches 1 run tellraw @s ["", {"text": "[NOTICE] ", "bold": true, "color": "red"}, {"text": "You can't take a puzzle's items outside the puzzle! They've been returned to the instructor block.", "color": "gold"}]
