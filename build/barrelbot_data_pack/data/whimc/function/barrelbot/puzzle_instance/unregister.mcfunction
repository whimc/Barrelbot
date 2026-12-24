execute at @s run function whimc:barrelbot/puzzle_instance/dimension
execute unless data storage whimc:macro instance.dimension run return 0
data modify storage whimc:macro instance.uuid set from entity @s UUID
function whimc:barrelbot/puzzle_instance/unregister_with_macro with storage whimc:macro instance
