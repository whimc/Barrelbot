$execute store result score $diag_owners whimc.dummy if entity @e[type=item_display,tag=whimc.instructor,scores={whimc.barrelbot.bot_id=$(instructor)}]
execute unless score $diag_owners whimc.dummy matches 1 run return run scoreboard players add $diag_bad_instructors whimc.dummy 1
$execute if score @s whimc.barrelbot.puzzle_id matches 1.. unless score @s whimc.barrelbot.puzzle_id matches $(id) run scoreboard players add $diag_bad_instructors whimc.dummy 1
