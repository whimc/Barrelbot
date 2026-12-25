# The earlier height convention placed both Y limits one block higher.
$execute unless data entity @s data.bounding_box{min_x:$(min_x),min_z:$(min_z),max_x:$(max_x),max_z:$(max_z)} run return 0
$execute if data entity @s data.bounding_box{min_y:$(min_y),max_y:$(max_y)} run return 1
execute store result score $legacy_min whimc.dummy run data get entity @s data.bounding_box.min_y
execute store result score $legacy_max whimc.dummy run data get entity @s data.bounding_box.max_y
scoreboard players remove $legacy_min whimc.dummy 1
scoreboard players remove $legacy_max whimc.dummy 1
$execute if score $legacy_min whimc.dummy matches $(min_y) if score $legacy_max whimc.dummy matches $(max_y) run return 1
return 0
