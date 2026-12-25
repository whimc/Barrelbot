# Legacy copies have the puzzle type and no stored parent. Preserve this fallback
# only when candidate selection also identified an older, same-type original.
# A reused numeric source ID must not take over another manager's children.
execute if data entity @s data.clone_source_uuid run data modify storage whimc:clone actual_uuid set from entity @s data.clone_source_uuid
execute if data entity @s data.clone_source_uuid store success score $changed whimc.dummy run data modify storage whimc:clone actual_uuid set from storage whimc:clone source_uuid
execute if data entity @s data.clone_source_uuid if score $changed whimc.dummy matches 1 run return 0
scoreboard players set $actual_parent whimc.dummy 0
scoreboard players set $expected_parent whimc.dummy 0
execute if data entity @s data.clone_source_id store result score $actual_parent whimc.dummy run data get entity @s data.clone_source_id
execute if data storage whimc:storage clone_paste_queue[0].source store result score $expected_parent whimc.dummy run data get storage whimc:storage clone_paste_queue[0].source
execute if score $actual_parent whimc.dummy = $source_puzzle_id whimc.dummy run scoreboard players set $target_present whimc.dummy 1
execute if score $actual_parent whimc.dummy matches 0 if score $expected_parent whimc.dummy matches 0 run scoreboard players set $target_present whimc.dummy 1
