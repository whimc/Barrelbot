# Run AT the manager. Only players expose Dimension in vanilla entity NBT.
data remove storage whimc:macro instance.dimension
execute if dimension minecraft:overworld run return run data modify storage whimc:macro instance.dimension set value "minecraft:overworld"
execute if dimension minecraft:the_nether run return run data modify storage whimc:macro instance.dimension set value "minecraft:the_nether"
execute if dimension minecraft:the_end run return run data modify storage whimc:macro instance.dimension set value "minecraft:the_end"
data modify storage whimc:macro instance.dimension set from entity @p[distance=0..] Dimension
