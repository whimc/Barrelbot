execute unless score @s whimc.barrelbot.puzzle_id matches 1.. run return 0
# When a teacher saves supplies, ensure the new bindings point to this box.
execute unless score @s whimc.barrelbot.bot_id matches 1.. run function whimc:barrelbot/bot/allocate_id
scoreboard players operation $temp whimc.barrelbot.puzzle_id = @s whimc.barrelbot.puzzle_id
data remove storage whimc:storage Items
function whimc:barrelbot/bot/read_block_items
execute store result score $item_count whimc.dummy if data storage whimc:storage Items[]
execute if score $item_count whimc.dummy matches 1.. run function whimc:barrelbot/no_smuggle/recursively_assign_items
# Preserve native block stacks (Slot, id, count, components). minecraft:container
# requires {slot, item} entries and drops this shape when the entity is saved.
data modify entity @s item.components."minecraft:custom_data".barrelbot.items set from storage whimc:storage Items
data modify block ~ ~ ~ Items set from storage whimc:storage Items
