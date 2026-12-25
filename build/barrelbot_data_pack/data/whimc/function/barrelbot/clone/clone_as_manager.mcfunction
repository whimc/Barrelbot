# Never replace an active manager or a source puzzle. Vanilla /clone also rejects overlapping boxes.
data modify storage whimc:clone reason set value "Target is running. Stop it before updating."
execute align xyz if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager.active,dx=0,dy=0,dz=0] run return 0
data modify storage whimc:clone reason set value "Destination is the source button. Choose another position."
execute align xyz if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,dx=0,dy=0,dz=0] run return 0
data modify storage whimc:clone reason set value "Target was replaced, is being edited or has a different source. Inspect the button."
execute if data storage whimc:storage clone_paste_queue[0].id run function whimc:barrelbot/puzzle_instance/propagate_process_target with storage whimc:storage clone_paste_queue[0]
execute if data storage whimc:storage clone_paste_queue[0].id unless score $target_present whimc.dummy matches 1 run return 0
data modify storage whimc:clone reason set value "Source identity, position or bounds changed. Select it again and retry."
execute at @s unless block ~ ~ ~ #minecraft:buttons run return 0
execute unless data entity @s Passengers[0].data.bounding_box.min_x run return 0
execute if data entity @s Passengers[{Tags:["whimc.edit_mode"]}] run return 0
execute unless score $source_type whimc.dummy = @s whimc.barrelbot.puzzle_type_id run return 0
data modify storage whimc:clone check set from entity @s Pos
execute store success score $changed whimc.dummy run data modify storage whimc:clone check set from storage whimc:clone source_anchor
execute if score $changed whimc.dummy matches 1 run return 0
scoreboard players operation $temp whimc.barrelbot.puzzle_type_id = @s whimc.barrelbot.puzzle_type_id
execute on passengers run data modify storage whimc:storage clone.success_function set from entity @s data.success_function
function whimc:barrelbot/manager/get_dimensions
scoreboard players operation $min_source_x whimc.dummy = $real_min_x whimc.dummy
scoreboard players operation $min_source_y whimc.dummy = $real_min_y whimc.dummy
scoreboard players operation $min_source_z whimc.dummy = $real_min_z whimc.dummy
scoreboard players operation $max_source_x whimc.dummy = $real_max_x whimc.dummy
scoreboard players operation $max_source_y whimc.dummy = $real_max_y whimc.dummy
scoreboard players operation $max_source_z whimc.dummy = $real_max_z whimc.dummy
scoreboard players operation $vol_x whimc.dummy = $size_x whimc.dummy
scoreboard players operation $vol_y whimc.dummy = $size_y whimc.dummy
scoreboard players operation $vol_z whimc.dummy = $size_z whimc.dummy
execute store result score $source_x whimc.dummy run data get entity @s Pos[0]
execute store result score $source_y whimc.dummy run data get entity @s Pos[1]
execute store result score $source_z whimc.dummy run data get entity @s Pos[2]
data remove storage whimc:clone check
execute on passengers run data modify storage whimc:clone check set from entity @s data.bounding_box
execute store success score $changed whimc.dummy run data modify storage whimc:clone check set from storage whimc:clone source_bounds
execute if score $changed whimc.dummy matches 1 run return 0
data modify storage whimc:clone check set from entity @s UUID
execute store success score $changed whimc.dummy run data modify storage whimc:clone check set from storage whimc:clone source_uuid
execute if score $changed whimc.dummy matches 1 run return 0
data modify storage whimc:clone reason set value "Expected one stopped target with valid bounds. Check for overlapping button locations."
execute unless function whimc:barrelbot/clone/safety/check run return 0
execute if data storage whimc:clone {job:"update"} run function whimc:barrelbot/clone/propagate/count_managers with storage whimc:clone box
execute if data storage whimc:clone {job:"update"} unless score $managers whimc.dummy matches 1 run return 0
execute if data storage whimc:clone {job:"paste"} unless function whimc:barrelbot/clone/undo/before run return 0
data modify storage whimc:clone reason set value "Minecraft refused the block copy. Check for source overlap, world limits or unchanged blocks."
function whimc:barrelbot/clone/clone_blocks
execute unless score $pasted whimc.dummy matches 1 run return 0
execute if data storage whimc:clone {job:"update"} run function whimc:barrelbot/clone/delete_old_entities with storage whimc:macro Pos
execute unless data storage whimc:storage clone_paste_queue[0].id rotated as @s run function whimc:barrelbot/clone/spawn_manager
execute if data storage whimc:storage clone_paste_queue[0].id align xyz as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,dx=0,dy=0,dz=0,limit=1] at @s run function whimc:barrelbot/clone/propagate/update_puzzle
function whimc:barrelbot/clone/clone_entities with storage whimc:macro Pos
execute if data storage whimc:clone {job:"paste"} run function whimc:barrelbot/clone/undo/after
