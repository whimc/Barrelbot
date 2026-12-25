function whimc:barrelbot/dev/status/read_manager
execute if data storage whimc:diagnostics {manager:{id:0}} run data modify storage whimc:diagnostics manager.reason set value "Missing ID"
execute if data storage whimc:diagnostics {manager:{type:0}} unless data storage whimc:diagnostics manager.reason run data modify storage whimc:diagnostics manager.reason set value "Missing type"
execute if data storage whimc:diagnostics manager.reason run scoreboard players add $diag_invalid whimc.dummy 1
execute unless data storage whimc:diagnostics manager.exact run scoreboard players add $diag_unlisted whimc.dummy 1
execute unless data storage whimc:diagnostics {manager:{markers:1}} run data modify storage whimc:diagnostics manager.damage set value "Check storage markers"
execute unless data storage whimc:diagnostics manager.bounded run data modify storage whimc:diagnostics manager.damage set value "Missing bounds"
execute unless data storage whimc:diagnostics manager.goal run data modify storage whimc:diagnostics manager.damage set value "Missing goal"
execute unless data storage whimc:diagnostics manager.button run data modify storage whimc:diagnostics manager.damage set value "Missing button"
execute if data storage whimc:diagnostics manager.damage run scoreboard players add $diag_damaged whimc.dummy 1
execute unless data storage whimc:diagnostics manager.reason run data modify storage whimc:diagnostics manager.reason set from storage whimc:diagnostics manager.damage
execute unless data storage whimc:diagnostics {manager:{here:1}} run data modify storage whimc:diagnostics manager.conflict set value "Shared button"
execute if data storage whimc:diagnostics manager.loaded unless data storage whimc:diagnostics {manager:{loaded:1}} run data modify storage whimc:diagnostics manager.conflict set value "Duplicate ID"
execute if data storage whimc:diagnostics manager.conflict run scoreboard players add $diag_conflicts whimc.dummy 1
data modify storage whimc:diagnostics manager.reason set from storage whimc:diagnostics manager.conflict
execute unless data storage whimc:diagnostics manager.reason unless data storage whimc:diagnostics manager.exact run data modify storage whimc:diagnostics manager.reason set value "Not registered here"
execute if data storage whimc:diagnostics manager.reason unless data storage whimc:diagnostics examples[5] run data modify storage whimc:diagnostics examples append from storage whimc:diagnostics manager
