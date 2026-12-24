execute unless entity @e[type=text_display, tag=whimc.barrelbot.puzzle_manager] run tellraw @s {text:"No loaded puzzle found.",color:"red"}
execute unless entity @e[type=text_display, tag=whimc.barrelbot.puzzle_manager] run return 0
scoreboard players operation @s whimc.barrelbot.puzzle_id = @e[type=text_display, tag=whimc.barrelbot.puzzle_manager, limit=1, sort=nearest] whimc.barrelbot.puzzle_id
tellraw @s {"text": "Successfully linked to puzzle", "color": "green"}
