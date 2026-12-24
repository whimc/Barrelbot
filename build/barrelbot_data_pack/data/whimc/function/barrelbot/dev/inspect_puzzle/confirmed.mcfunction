$execute unless data storage whimc:diagnostics {view:{dimension:"$(dimension)"}} run return 0
$execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,nbt={UUID:$(manager)},limit=1] at @s run function whimc:barrelbot/dev/inspect_puzzle/read
execute unless data storage whimc:diagnostics view.found run return 0
data modify storage whimc:diagnostics view.selection set value "Linked button"
execute store result score $diag_id whimc.dummy run data get storage whimc:diagnostics manager.id
execute store result score $diag_link whimc.dummy run data get storage whimc:diagnostics view.link
execute unless score $diag_id whimc.dummy = $diag_link whimc.dummy run tellraw @s {text:"The selected button changed ID. Verify its number and link again before editing.",color:"yellow"}
