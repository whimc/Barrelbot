# Prefer the exact button the player selected, even if another manager reuses its ID.
$data modify storage whimc:diagnostics view.saved set from storage whimc:links players."$(player)"
execute if data storage whimc:diagnostics view.saved.manager run function whimc:barrelbot/dev/inspect_puzzle/confirmed with storage whimc:diagnostics view.saved
execute if data storage whimc:diagnostics view.found run return 1
$execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,scores={whimc.barrelbot.puzzle_id=$(link)},sort=nearest,limit=1] at @s run function whimc:barrelbot/dev/inspect_puzzle/read
execute if data storage whimc:diagnostics view.found run data modify storage whimc:diagnostics view.selection set value "Unconfirmed ID match"
$execute unless data storage whimc:diagnostics view.found run tellraw @s [{text:"Linked ID #$(link) · saved locations ",color:"gray"},{nbt:"puzzle_instances[{id:$(link)}].dimension",storage:"whimc:storage"}]
$execute unless data storage whimc:diagnostics view.found run function whimc:barrelbot/dev/status/registered {id:$(link)}
