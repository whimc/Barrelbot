# Never silently select a different course behind a damaged button.
scoreboard players reset @s whimc.barrelbot.puzzle_id
execute unless entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..] run return run tellraw @s {text:"No loaded puzzle found.",color:"red"}
scoreboard players operation @s whimc.barrelbot.puzzle_id = @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,limit=1,sort=nearest] whimc.barrelbot.puzzle_id
execute unless entity @s[scores={whimc.barrelbot.puzzle_id=1..}] run return run function whimc:barrelbot/dev/invalid_selection
function whimc:barrelbot/dev/announce_selection
