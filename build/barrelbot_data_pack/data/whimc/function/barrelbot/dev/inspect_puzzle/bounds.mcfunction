# Normalize reversed corners into private scratch. Do not write editor or clone queue scores.
data modify storage whimc:diagnostics area set value {}
data modify storage whimc:diagnostics area.id set from storage whimc:diagnostics manager.id
execute store result score $diag_a whimc.dummy run data get storage whimc:diagnostics manager.bounds.min_x
execute store result score $diag_b whimc.dummy run data get storage whimc:diagnostics manager.bounds.max_x
execute if score $diag_a whimc.dummy > $diag_b whimc.dummy run scoreboard players operation $diag_a whimc.dummy >< $diag_b whimc.dummy
execute store result storage whimc:diagnostics area.min_x int 1 run scoreboard players get $diag_a whimc.dummy
execute store result storage whimc:diagnostics area.max_x int 1 run scoreboard players get $diag_b whimc.dummy
execute store result storage whimc:diagnostics area.vol_x int 1 run scoreboard players operation $diag_b whimc.dummy -= $diag_a whimc.dummy
execute store result storage whimc:diagnostics area.size_x int 1 run scoreboard players add $diag_b whimc.dummy 1
execute store result score $diag_coord whimc.dummy run data get storage whimc:diagnostics manager.x
scoreboard players operation $diag_coord whimc.dummy -= $diag_a whimc.dummy
execute if score $diag_coord whimc.dummy matches ..-1 run data modify storage whimc:diagnostics area.outside set value 1b
execute if score $diag_coord whimc.dummy >= $diag_b whimc.dummy run data modify storage whimc:diagnostics area.outside set value 1b
execute store result score $diag_a whimc.dummy run data get storage whimc:diagnostics manager.bounds.min_y
execute store result score $diag_b whimc.dummy run data get storage whimc:diagnostics manager.bounds.max_y
execute if score $diag_a whimc.dummy > $diag_b whimc.dummy run scoreboard players operation $diag_a whimc.dummy >< $diag_b whimc.dummy
execute store result storage whimc:diagnostics area.min_y int 1 run scoreboard players get $diag_a whimc.dummy
execute store result storage whimc:diagnostics area.max_y int 1 run scoreboard players get $diag_b whimc.dummy
execute store result storage whimc:diagnostics area.vol_y int 1 run scoreboard players operation $diag_b whimc.dummy -= $diag_a whimc.dummy
execute store result storage whimc:diagnostics area.size_y int 1 run scoreboard players add $diag_b whimc.dummy 1
execute store result score $diag_coord whimc.dummy run data get storage whimc:diagnostics manager.y
scoreboard players operation $diag_coord whimc.dummy -= $diag_a whimc.dummy
execute if score $diag_coord whimc.dummy matches ..-1 run data modify storage whimc:diagnostics area.outside set value 1b
execute if score $diag_coord whimc.dummy >= $diag_b whimc.dummy run data modify storage whimc:diagnostics area.outside set value 1b
execute store result score $diag_a whimc.dummy run data get storage whimc:diagnostics manager.bounds.min_z
execute store result score $diag_b whimc.dummy run data get storage whimc:diagnostics manager.bounds.max_z
execute if score $diag_a whimc.dummy > $diag_b whimc.dummy run scoreboard players operation $diag_a whimc.dummy >< $diag_b whimc.dummy
execute store result storage whimc:diagnostics area.min_z int 1 run scoreboard players get $diag_a whimc.dummy
execute store result storage whimc:diagnostics area.max_z int 1 run scoreboard players get $diag_b whimc.dummy
execute store result storage whimc:diagnostics area.vol_z int 1 run scoreboard players operation $diag_b whimc.dummy -= $diag_a whimc.dummy
execute store result storage whimc:diagnostics area.size_z int 1 run scoreboard players add $diag_b whimc.dummy 1
execute store result score $diag_coord whimc.dummy run data get storage whimc:diagnostics manager.z
scoreboard players operation $diag_coord whimc.dummy -= $diag_a whimc.dummy
execute if score $diag_coord whimc.dummy matches ..-1 run data modify storage whimc:diagnostics area.outside set value 1b
execute if score $diag_coord whimc.dummy >= $diag_b whimc.dummy run data modify storage whimc:diagnostics area.outside set value 1b
function whimc:barrelbot/dev/inspect_puzzle/count_bots with storage whimc:diagnostics area
