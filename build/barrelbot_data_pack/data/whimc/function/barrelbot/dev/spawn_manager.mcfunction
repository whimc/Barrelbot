execute align xyz if entity @e[tag=whimc.barrelbot.puzzle_manager,dx=0,dy=0,dz=0] run return run tellraw @s {text:"A puzzle button already exists here. Use Inspect Puzzle.",color:"red"}
execute summon marker run function whimc:barrelbot/manager/get_execution_direction
execute unless block ~ ~ ~ #minecraft:buttons run setblock ~ ~ ~ minecraft:stone_button[face=floor]
execute align xyz positioned ~0.5 ~0.5 ~0.5 summon text_display run function whimc:barrelbot/manager/setup
scoreboard players operation @s[type=player] whimc.barrelbot.puzzle_id = $global whimc.barrelbot.puzzle_id
scoreboard players operation $new_id whimc.barrelbot.puzzle_id = $global whimc.barrelbot.puzzle_id
function whimc:barrelbot/dev/announce_selection
