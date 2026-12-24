# Legacy copies have the puzzle type and no stored parent. Preserve this fallback
# only when candidate selection also identified an older, same-type original.
scoreboard players set $actual_parent whimc.dummy 0
scoreboard players set $expected_parent whimc.dummy 0
execute if data entity @s data.clone_source_id store result score $actual_parent whimc.dummy run data get entity @s data.clone_source_id
execute if data storage whimc:storage clone_paste_queue[0].source store result score $expected_parent whimc.dummy run data get storage whimc:storage clone_paste_queue[0].source
execute if score $actual_parent whimc.dummy = $source_puzzle_id whimc.dummy run scoreboard players set $target_present whimc.dummy 1
execute if score $actual_parent whimc.dummy matches 0 if score $expected_parent whimc.dummy matches 0 run scoreboard players set $target_present whimc.dummy 1
