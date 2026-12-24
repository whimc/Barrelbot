execute if score $propagate_active whimc.dummy matches 1 run function whimc:barrelbot/clone_paste/busy
execute if score $propagate_active whimc.dummy matches 1 run return 0
execute if score $clone_paste_active whimc.dummy matches 1 run function whimc:barrelbot/clone_paste/busy
execute if score $clone_paste_active whimc.dummy matches 1 run return 0
execute unless function whimc:barrelbot/dev/require_linked_puzzle run return 0
execute store result score $matching whimc.dummy if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,distance=0..]
execute unless score $matching whimc.dummy matches 1 run tellraw @s {text:"Expected one loaded manager in your dimension with the linked puzzle ID.",color:"red"}
execute unless score $matching whimc.dummy matches 1 run return 0
scoreboard players set $valid_source whimc.dummy 0
execute as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active,scores={whimc.barrelbot.puzzle_type_id=1..},predicate=whimc:barrelbot/match_id,distance=0..,limit=1] run function whimc:barrelbot/clone_paste/prepare_source
execute unless score $valid_source whimc.dummy matches 1 run tellraw @s {text:"Stop the puzzle and check that its bounds include its manager button and its type ID is valid.",color:"red"}
execute unless score $valid_source whimc.dummy matches 1 run return 0
function whimc:barrelbot/clone/undo/identify
data modify storage whimc:storage queue_world.dimension set from entity @s Dimension
data modify storage whimc:clone job set value "paste"
data modify storage whimc:storage clone_paste_queue set value []
return 1
