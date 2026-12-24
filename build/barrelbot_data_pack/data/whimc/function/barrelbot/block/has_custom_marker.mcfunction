execute if data block ~ ~ ~ components."minecraft:custom_data".whimc.custom_block run return 1
# 1.20 items upgraded by Minecraft can still carry their original slot-zero marker.
execute if data block ~ ~ ~ Items[{Slot:0b,id:"minecraft:barrier"}].components."minecraft:custom_data".whimc.block.id run return 1
return 0
