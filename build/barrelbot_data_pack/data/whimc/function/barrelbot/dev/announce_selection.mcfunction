execute unless entity @s[type=player] run return 0
scoreboard players operation $temp whimc.barrelbot.puzzle_id = @s whimc.barrelbot.puzzle_id
execute unless entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,scores={whimc.barrelbot.puzzle_type_id=1..},predicate=whimc:barrelbot/match_id] run return run function whimc:barrelbot/dev/invalid_selection
execute unless function whimc:barrelbot/puzzle_instance/unambiguous run return run function whimc:barrelbot/dev/duplicate
function whimc:barrelbot/dev/selection_key
function whimc:barrelbot/dev/remember with storage whimc:macro link
# Render only the literal name and instance number, use the structured text component written by manager/write_label.
tellraw @s [{text:"Selected ",color:"green"},{nbt:"text.extra[0]",interpret:true,entity:"@e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,predicate=whimc:barrelbot/match_id,limit=1]",color:"white"},{text:" #",color:"aqua"},{score:{name:"@s",objective:"whimc.barrelbot.puzzle_id"},color:"aqua"}]
