# Recheck a queued ID against the actual manager and its parent after loading the chunk.
scoreboard players set $target_present whimc.dummy 0
execute unless block ~ ~ ~ #minecraft:buttons run return 0
execute unless data storage whimc:storage clone_paste_queue[0].uuid run return 0
execute store result score $target_unique whimc.dummy run function whimc:barrelbot/puzzle_instance/unique with storage whimc:storage clone_paste_queue[0]
execute unless score $target_unique whimc.dummy matches 1 run data modify storage whimc:clone reason set value "Target ID missing or duplicated. Inspect the registered locations."
execute unless score $target_unique whimc.dummy matches 1 run return 0
$execute align xyz as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active,scores={whimc.barrelbot.puzzle_id=$(id),whimc.barrelbot.puzzle_type_id=$(type)},nbt={UUID:$(uuid)},dx=0,dy=0,dz=0] on passengers unless entity @s[tag=whimc.edit_mode] if data entity @s data.bounding_box.max_z run function whimc:barrelbot/clone/propagate/check_source
