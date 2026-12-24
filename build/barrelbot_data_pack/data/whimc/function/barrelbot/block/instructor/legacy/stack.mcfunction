data modify storage whimc:legacy result append from storage whimc:legacy pending[0]
data remove storage whimc:legacy pending[0]
data modify storage whimc:legacy scratch set value {lore:[]}
data modify storage whimc:legacy scratch.components set from storage whimc:legacy result[-1].components
execute if data storage whimc:legacy scratch.components."minecraft:custom_model_data" unless data storage whimc:legacy scratch.components."minecraft:custom_model_data".floats run function whimc:barrelbot/block/instructor/legacy/model
execute if data storage whimc:legacy scratch.components."minecraft:custom_name" run function whimc:barrelbot/block/instructor/legacy/name
execute if data storage whimc:legacy scratch.components."minecraft:lore"[0] run function whimc:barrelbot/block/instructor/legacy/lore
execute if data storage whimc:legacy pending[0] run function whimc:barrelbot/block/instructor/legacy/stack
