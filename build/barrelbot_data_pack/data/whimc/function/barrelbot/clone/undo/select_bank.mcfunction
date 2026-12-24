# Reuse two banks per player. A failed paste must leave the last undoable
# batch intact, and the next successful paste can reclaim the older bank.
$data modify storage whimc:clone player_key set value "$(a)_$(b)_$(c)_$(d)"
scoreboard players set $previous_bank whimc.dummy 1
$execute if data storage whimc:clone history."$(a)_$(b)_$(c)_$(d)"[0].bank store result score $previous_bank whimc.dummy run data get storage whimc:clone history."$(a)_$(b)_$(c)_$(d)"[0].bank
scoreboard players set $next_bank whimc.dummy 1
scoreboard players operation $next_bank whimc.dummy -= $previous_bank whimc.dummy
