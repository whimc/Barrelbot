# Early updates sometimes left an unmounted, unscored copy of the metadata
# at precisely the same button. Leave it untouched. Never exempt a neighbor.
execute if score @s whimc.barrelbot.puzzle_id matches 1.. run return 0
execute if entity @s[tag=whimc.edit_mode] run return 0
execute on vehicle run return 0
data modify storage whimc:clone_guard pos set from entity @s Pos
execute store success score $different_pos whimc.dummy run data modify storage whimc:clone_guard pos set from storage whimc:clone_guard target_pos
execute if score $different_pos whimc.dummy matches 1 run return 0
execute unless data entity @s data.success_function run return 0
execute unless data entity @s data.bounding_box run return 1
return run function whimc:barrelbot/clone/safety/legacy_bounds with storage whimc:clone_guard old_box
