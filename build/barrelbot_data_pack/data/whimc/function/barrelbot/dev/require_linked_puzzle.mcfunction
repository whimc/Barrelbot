# Do not reuse a previous player's puzzle ID when this player has no link.
scoreboard players reset $temp whimc.barrelbot.puzzle_id
scoreboard players operation $temp whimc.barrelbot.puzzle_id = @s whimc.barrelbot.puzzle_id
execute if score $temp whimc.barrelbot.puzzle_id matches 1.. if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,scores={whimc.barrelbot.puzzle_type_id=1..},predicate=whimc:barrelbot/match_id] run return 1
tellraw @s {text:"Link to a loaded puzzle first.",color:"red"}
return 0
