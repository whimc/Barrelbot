# Original names and lore are JSON text components stored as strings.
data remove storage whimc:legacy scratch.first
data modify storage whimc:legacy scratch.first set string storage whimc:legacy scratch.value 0 1
execute if data storage whimc:legacy scratch{first:"{"} run function whimc:barrelbot/block/instructor/legacy/decode with storage whimc:legacy scratch
execute if data storage whimc:legacy scratch{first:"["} run function whimc:barrelbot/block/instructor/legacy/decode with storage whimc:legacy scratch
