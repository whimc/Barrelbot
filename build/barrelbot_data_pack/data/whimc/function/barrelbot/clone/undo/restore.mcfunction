execute unless function whimc:barrelbot/clone/safety/check run return 0
data modify storage whimc:clone reason set value "Undo skipped because the puzzle or its contents changed."
function whimc:barrelbot/clone/undo/features with storage whimc:clone box
execute store success score $changed whimc.dummy run data modify storage whimc:clone features set from storage whimc:clone box.features
execute if score $changed whimc.dummy matches 1 run return 0
data modify storage whimc:clone reason set value "Clear the undo space above the copy, then retry."
$execute positioned $(min_x) $(end_y) $(min_z) unless function whimc:barrelbot/clone/undo/air_check run return 0
data modify storage whimc:clone reason set value "Undo snapshot expired or blocks or inventory changed."
$execute positioned $(min_x) $(end_y) $(min_z) unless function whimc:barrelbot/clone/undo/matches run return 0
$execute store success score $restored whimc.dummy run place template whimc:undo/$(key)/$(bank)_$(index)_before $(min_x) $(min_y) $(min_z) none none 1 0 strict
execute unless score $restored whimc.dummy matches 1 run return 0
data modify storage whimc:clone box.dest_min_x set from storage whimc:clone box.min_x
data modify storage whimc:clone box.dest_min_y set from storage whimc:clone box.min_y
data modify storage whimc:clone box.dest_min_z set from storage whimc:clone box.min_z
function whimc:barrelbot/clone/delete_old_entities with storage whimc:clone box
function whimc:barrelbot/manager/delete_puzzle
