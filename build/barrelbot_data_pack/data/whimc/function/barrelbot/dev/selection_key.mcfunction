data modify storage whimc:macro link.player set from entity @s UUID
data modify storage whimc:macro link.manager set from entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,distance=0..,predicate=whimc:barrelbot/match_id,limit=1] UUID
data modify storage whimc:macro link.dimension set from entity @s Dimension
