data modify storage whimc:diagnostics row set from storage whimc:diagnostics pending[0]
execute unless function whimc:barrelbot/dev/status/complete run scoreboard players add $diag_incomplete whimc.dummy 1
execute if data storage whimc:diagnostics row.reason unless data storage whimc:diagnostics examples[5] run data modify storage whimc:diagnostics examples append from storage whimc:diagnostics row
data remove storage whimc:diagnostics pending[0]
scoreboard players remove $diag_limit whimc.dummy 1
execute if score $diag_limit whimc.dummy matches 1.. if data storage whimc:diagnostics pending[0] run function whimc:barrelbot/dev/status/next
