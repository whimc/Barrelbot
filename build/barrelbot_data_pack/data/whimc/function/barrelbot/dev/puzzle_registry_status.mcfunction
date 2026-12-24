# Read the registry as it stands. Registering here would hide missing records.
data modify storage whimc:diagnostics view set value {dimension:"unknown"}
data modify storage whimc:diagnostics view.dimension set from entity @s Dimension
data modify storage whimc:diagnostics registry set value {}
data modify storage whimc:diagnostics examples set value []
execute store result storage whimc:diagnostics registry.loaded int 1 if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager]
execute store result score $diag_loaded whimc.dummy if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..]
execute store result storage whimc:diagnostics registry.local int 1 run scoreboard players get $diag_loaded whimc.dummy
execute store result storage whimc:diagnostics registry.active int 1 if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager.active,distance=0..]
execute store result storage whimc:diagnostics registry.records int 1 if data storage whimc:storage puzzle_instances[]
execute store result storage whimc:diagnostics registry.archived int 1 if data storage whimc:storage unverified_instances[]
function whimc:barrelbot/dev/status/totals with storage whimc:diagnostics view
# Bound the expensive scans, leaving room for both within the command chain limit.
scoreboard players set $diag_invalid whimc.dummy 0
scoreboard players set $diag_conflicts whimc.dummy 0
scoreboard players set $diag_unlisted whimc.dummy 0
scoreboard players set $diag_damaged whimc.dummy 0
execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,sort=nearest,limit=512] at @s run function whimc:barrelbot/dev/status/check_manager
scoreboard players set $diag_duplicates whimc.dummy 0
scoreboard players set $diag_stale whimc.dummy 0
scoreboard players set $diag_incomplete whimc.dummy 0
scoreboard players set $diag_offline whimc.dummy 0
scoreboard players set $diag_limit whimc.dummy 512
data modify storage whimc:diagnostics pending set value []
data modify storage whimc:diagnostics pending set from storage whimc:storage puzzle_instances
execute if data storage whimc:diagnostics pending[0] run function whimc:barrelbot/dev/status/next
function whimc:barrelbot/dev/status/report with storage whimc:diagnostics registry
function whimc:barrelbot/dev/status/examples
data remove storage whimc:diagnostics pending
function whimc:barrelbot/dev/status/links
