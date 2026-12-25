# This tool deliberately bypasses the write guard so teachers can inspect invalid IDs.
# Reset the two public inspection fields even when no manager can be found.
scoreboard players set $bot_count whimc.dummy 0
scoreboard players set $linked_bot_count whimc.dummy 0
data remove storage whimc:storage InspectBounds
data remove storage whimc:storage InspectSuccess
data modify storage whimc:diagnostics view set value {selection:"Nearest button",link:0,dimension:"unknown",name:"Unnamed puzzle",state:"Stopped",goal:"Missing",source:0}
data remove storage whimc:diagnostics area
data remove storage whimc:diagnostics manager
data modify storage whimc:diagnostics view.dimension set from entity @s Dimension
data modify storage whimc:diagnostics view.player set from entity @s UUID
execute if score @s whimc.barrelbot.puzzle_id matches 1.. store result storage whimc:diagnostics view.link int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
execute unless data storage whimc:diagnostics {view:{link:0}} run function whimc:barrelbot/dev/inspect_puzzle/select with storage whimc:diagnostics view
execute unless data storage whimc:diagnostics view.found if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..] run tellraw @s {text:"No linked button loaded here. Inspecting the nearest one without changing your selection.",color:"yellow"}
execute unless data storage whimc:diagnostics view.found as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,sort=nearest,limit=1] at @s run function whimc:barrelbot/dev/inspect_puzzle/read
execute unless data storage whimc:diagnostics view.found run return run tellraw @s {text:"No puzzle managers loaded in this world. Move closer to the button and try again.",color:"red"}
function whimc:barrelbot/dev/inspect_puzzle/report with storage whimc:diagnostics manager
function whimc:barrelbot/dev/status/links
