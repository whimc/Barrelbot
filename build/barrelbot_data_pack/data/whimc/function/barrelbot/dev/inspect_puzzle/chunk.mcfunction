execute unless score $scan_left whimc.dummy matches 1.. run return run data modify storage whimc:diagnostics area.partial set value 1b
scoreboard players remove $scan_left whimc.dummy 1
execute store result storage whimc:diagnostics chunk.x int 1 run scoreboard players get $scan_x whimc.dummy
execute store result storage whimc:diagnostics chunk.z int 1 run scoreboard players get $scan_z whimc.dummy
function whimc:barrelbot/dev/inspect_puzzle/check_chunk with storage whimc:diagnostics chunk
execute if data storage whimc:diagnostics area.partial run return 0
scoreboard players add $scan_z whimc.dummy 16
execute if score $scan_z whimc.dummy <= $scan_end_z whimc.dummy run return run function whimc:barrelbot/dev/inspect_puzzle/chunk
scoreboard players operation $scan_z whimc.dummy = $scan_first_z whimc.dummy
scoreboard players add $scan_x whimc.dummy 16
execute if score $scan_x whimc.dummy <= $scan_end_x whimc.dummy run function whimc:barrelbot/dev/inspect_puzzle/chunk
