scoreboard players reset @s whimc.barrelbot.puzzle_id
scoreboard players reset @s whimc.barrelbot.puzzle_type_id
function whimc:barrelbot/block/instructor/get_linked_puzzle
scoreboard players set #raycast_length whimc.dummy 0
execute unless score @s whimc.barrelbot.puzzle_id matches 1.. run return 0
execute at @s run function whimc:barrelbot/no_smuggle/define_items
particle end_rod ~ ~1 ~1
particle end_rod ~ ~1 ~
particle end_rod ~ ~ ~1
particle end_rod ~ ~ ~
particle end_rod ~1 ~1 ~1
particle end_rod ~1 ~1 ~
particle end_rod ~1 ~ ~1
particle end_rod ~1 ~ ~
playsound minecraft:entity.player.levelup block @a ~ ~ ~ 1 2
