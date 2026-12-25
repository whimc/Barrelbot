data modify storage whimc:diagnostics row set value {dimension:"unknown",reason:"Loaded"}
function whimc:barrelbot/puzzle_instance/dimension
data modify storage whimc:diagnostics row.dimension set from storage whimc:macro instance.dimension
execute store result storage whimc:diagnostics row.id int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
execute store result storage whimc:diagnostics row.x int 1 run data get entity @s Pos[0]
execute store result storage whimc:diagnostics row.y int 1 run data get entity @s Pos[1]
execute store result storage whimc:diagnostics row.z int 1 run data get entity @s Pos[2]
data modify storage whimc:diagnostics examples append from storage whimc:diagnostics row
