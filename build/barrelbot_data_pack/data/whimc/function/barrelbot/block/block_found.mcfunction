# The four custom blocks have distinct vanilla carriers. Dispatch by block type.
execute if block ~ ~ ~ barrel run return run function whimc:barrelbot/block/barrelbot/initialize
execute if block ~ ~ ~ dispenser run return run function whimc:barrelbot/block/dispenser_bot/initialize
execute if block ~ ~ ~ shulker_box run return run function whimc:barrelbot/block/function/initialize
execute if block ~ ~ ~ yellow_shulker_box run return run function whimc:barrelbot/block/instructor/initialize
