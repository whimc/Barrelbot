execute unless data storage whimc:storage propagate_candidates[0] run return 0
execute store result score $cand_id whimc.dummy run data get storage whimc:storage propagate_candidates[0].id
execute store result score $cand_type whimc.dummy run data get storage whimc:storage propagate_candidates[0].type
scoreboard players set $parent whimc.dummy 0
execute if data storage whimc:storage propagate_candidates[0].source store result score $parent whimc.dummy run data get storage whimc:storage propagate_candidates[0].source
# Old worlds only stored the shared type. A newer copy must never overwrite its parent.
execute if score $parent whimc.dummy matches 0 if score $cand_id whimc.dummy > $source_puzzle_id whimc.dummy if score $linked_parent whimc.dummy matches 0 run scoreboard players operation $parent whimc.dummy = $source_puzzle_id whimc.dummy
execute if score $cand_id whimc.dummy matches 1.. if score $parent whimc.dummy = $source_puzzle_id whimc.dummy if score $cand_type whimc.dummy = $temp whimc.barrelbot.puzzle_type_id unless score $cand_id whimc.dummy = $source_puzzle_id whimc.dummy if data storage whimc:storage propagate_candidates[0].uuid run data modify storage whimc:storage propagate_queue append from storage whimc:storage propagate_candidates[0]
data remove storage whimc:storage propagate_candidates[0]
function whimc:barrelbot/puzzle_instance/filter_propagate_queue
