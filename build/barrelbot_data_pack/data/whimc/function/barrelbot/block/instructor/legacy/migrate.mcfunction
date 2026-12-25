# DataFixer updates live container stacks, but 1.20 Instructor backups are nested
# inside custom_data. Upgrade on first reset/clone, even if the box is now empty.
execute if data entity @s item.components."minecraft:custom_data".barrelbot.items run return 0
execute unless data entity @s item.components."minecraft:custom_data".Items run return 0
data modify storage whimc:legacy pending set from entity @s item.components."minecraft:custom_data".Items
data modify storage whimc:legacy result set value []
execute if data storage whimc:legacy pending[0] run function whimc:barrelbot/block/instructor/legacy/stack
data modify entity @s item.components."minecraft:custom_data".barrelbot.items set from storage whimc:legacy result
data remove storage whimc:legacy pending
data remove storage whimc:legacy result
data remove storage whimc:legacy scratch
