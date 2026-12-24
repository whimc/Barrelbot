data modify storage whimc:clone features append value {}
data modify storage whimc:clone features[-1].uuid set from entity @s UUID
data modify storage whimc:clone features[-1].pos set from entity @s Pos
data modify storage whimc:clone features[-1].tags set from entity @s Tags
data modify storage whimc:clone features[-1].rotation set from entity @s Rotation
data modify storage whimc:clone features[-1].data set from entity @s data
data modify storage whimc:clone features[-1].passenger set from entity @s Passengers[0].data
data modify storage whimc:clone features[-1].text set from entity @s text
data modify storage whimc:clone features[-1].item set from entity @s item
execute if score @s whimc.barrelbot.puzzle_id matches 1.. store result storage whimc:clone features[-1].id int 1 run scoreboard players get @s whimc.barrelbot.puzzle_id
execute if score @s whimc.barrelbot.puzzle_type_id matches 1.. store result storage whimc:clone features[-1].type int 1 run scoreboard players get @s whimc.barrelbot.puzzle_type_id
