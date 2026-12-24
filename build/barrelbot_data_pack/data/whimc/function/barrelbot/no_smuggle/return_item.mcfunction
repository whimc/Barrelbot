data modify storage whimc:storage Pos set from entity @s Pos
execute store result score $x1 whimc.dummy run data get storage whimc:storage Pos[0] 1000
execute store result score $y1 whimc.dummy run data get storage whimc:storage Pos[1] 1000
execute store result score $z1 whimc.dummy run data get storage whimc:storage Pos[2] 1000
scoreboard players add $y1 whimc.dummy 1650
execute store result score $temp whimc.barrelbot.bot_id run data get storage whimc:storage Inventory[0].components."minecraft:custom_data".barrelbot.instructor_id
execute unless score $temp whimc.barrelbot.bot_id matches 1.. run execute store result score $temp whimc.barrelbot.bot_id run data get storage whimc:storage Inventory[0].tag.barrelbot.instructor_id
data modify storage kmc.item:api item_stack set from storage whimc:storage Inventory[0]
# An unloaded or missing instructor must never consume the player's item.
execute unless entity @e[type=item_display,tag=whimc.instructor,predicate=whimc:barrelbot/match_bot_id] run return 0
execute unless data storage whimc:storage Inventory[0].Slot run return 0
execute store result score $slot whimc.dummy run data get storage whimc:storage Inventory[0].Slot
execute unless score $slot whimc.dummy matches 0..35 unless score $slot whimc.dummy matches -106 run return 0
scoreboard players set $inserted whimc.dummy 0
execute as @e[type=item_display,tag=whimc.instructor,predicate=whimc:barrelbot/match_bot_id,limit=1] at @s if block ~ ~ ~ #minecraft:shulker_boxes run function whimc:barrelbot/no_smuggle/return_item/nested_execute_1
execute unless score $inserted whimc.dummy matches 1 run return 0
scoreboard players set $item_returned whimc.dummy 1
function whimc:barrelbot/no_smuggle/clear_functions
