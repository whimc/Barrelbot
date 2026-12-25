# Offhand stacks live in equipment in 26.3. Keep the slot convention used by
# the return path and avoid duplicating it if a server still exposes both.
data modify storage whimc:storage Inventory set value []
data modify storage whimc:storage Inventory set from entity @s Inventory
execute if data storage whimc:storage Inventory[{Slot:-106b}] run return 0
execute unless items entity @s weapon.offhand *[minecraft:custom_data~{barrelbot:{puzzle_item:true}}] run return 0
execute unless data entity @s equipment.offhand run return 0
data modify storage whimc:storage Inventory append from entity @s equipment.offhand
data modify storage whimc:storage Inventory[-1].Slot set value -106b
