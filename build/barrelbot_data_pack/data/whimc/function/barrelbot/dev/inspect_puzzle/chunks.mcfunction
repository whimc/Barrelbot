# Read only. Never request tickets just to inspect a puzzle. Limit malformed or oversized regions.
execute store result score $scan_x whimc.dummy run data get storage whimc:diagnostics area.min_x
execute store result score $scan_z whimc.dummy run data get storage whimc:diagnostics area.min_z
execute store result score $scan_end_x whimc.dummy run data get storage whimc:diagnostics area.max_x
execute store result score $scan_end_z whimc.dummy run data get storage whimc:diagnostics area.max_z
scoreboard players operation $scan_x whimc.dummy /= #16 whimc.const
scoreboard players operation $scan_z whimc.dummy /= #16 whimc.const
scoreboard players operation $scan_x whimc.dummy *= #16 whimc.const
scoreboard players operation $scan_z whimc.dummy *= #16 whimc.const
scoreboard players operation $scan_first_z whimc.dummy = $scan_z whimc.dummy
scoreboard players set $scan_left whimc.dummy 256
function whimc:barrelbot/dev/inspect_puzzle/chunk
