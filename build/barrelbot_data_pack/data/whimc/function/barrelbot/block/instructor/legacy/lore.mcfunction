data modify storage whimc:legacy scratch.value set from storage whimc:legacy scratch.components."minecraft:lore"[0]
data remove storage whimc:legacy scratch.components."minecraft:lore"[0]
function whimc:barrelbot/block/instructor/legacy/text
data modify storage whimc:legacy scratch.lore append from storage whimc:legacy scratch.value
execute if data storage whimc:legacy scratch.components."minecraft:lore"[0] run return run function whimc:barrelbot/block/instructor/legacy/lore
data modify storage whimc:legacy result[-1].components."minecraft:lore" set from storage whimc:legacy scratch.lore
