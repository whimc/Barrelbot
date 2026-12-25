function whimc:barrelbot/dev/status/read_manager
data modify storage whimc:diagnostics view.found set value 1b
execute if entity @s[tag=whimc.barrelbot.puzzle_manager.active] run data modify storage whimc:diagnostics view.state set value "Running"
execute if entity @s[tag=whimc.success] run data modify storage whimc:diagnostics view.state set value "Solved"
execute on passengers if entity @s[tag=whimc.edit_mode] run data modify storage whimc:diagnostics view.state set value "Editing"
execute on passengers run data modify storage whimc:diagnostics view.source set from entity @s data.clone_source_id
data modify storage whimc:storage InspectBounds set from storage whimc:diagnostics manager.bounds
data modify storage whimc:storage InspectSuccess set from storage whimc:diagnostics manager.goal
data modify storage whimc:diagnostics view.goal set from storage whimc:diagnostics manager.goal
execute if data storage whimc:diagnostics {manager:{goal:"touch_green"}} run data modify storage whimc:diagnostics view.goal set value "Lime concrete"
execute if data storage whimc:diagnostics {manager:{goal:"touch_observer"}} run data modify storage whimc:diagnostics view.goal set value "Observer"
execute if data storage whimc:diagnostics {manager:{goal:"defer"}} run data modify storage whimc:diagnostics view.goal set value "Individual bot goals"
