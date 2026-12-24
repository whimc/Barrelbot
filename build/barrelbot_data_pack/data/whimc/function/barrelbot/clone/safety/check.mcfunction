# Called in the destination dimension after loading chunks. Do not modify the queue, entities or blocks.
# All bounds are inclusive. Use private scores so this check cannot change the source's clone offsets.
data modify storage whimc:clone_guard box set from storage whimc:clone box
execute if data storage whimc:clone {job:"paste"} run data modify storage whimc:clone_guard box.id set value -1
execute store result score $guard_min_x whimc.dummy run data get storage whimc:clone box.min_x
execute store result score $guard_min_y whimc.dummy run data get storage whimc:clone box.min_y
execute store result score $guard_min_z whimc.dummy run data get storage whimc:clone box.min_z
execute store result score $guard_max_x whimc.dummy run data get storage whimc:clone box.max_x
execute store result score $guard_max_y whimc.dummy run data get storage whimc:clone box.max_y
execute store result score $guard_max_z whimc.dummy run data get storage whimc:clone box.max_z
data remove storage whimc:clone_guard target
execute unless data storage whimc:clone {job:"paste"} run function whimc:barrelbot/clone/safety/target with storage whimc:clone_guard box
execute unless data storage whimc:clone {job:"paste"} unless data storage whimc:clone_guard target run return 0

# Snapshots also write a temporary copy above the box. SAVE requires two blocks even for a flat board.
execute store result score $guard_extra whimc.dummy run data get storage whimc:clone box.size_y
execute if data storage whimc:clone {job:"paste"} if score $guard_extra whimc.dummy matches 1 run scoreboard players set $guard_extra whimc.dummy 2
execute unless data storage whimc:clone {job:"update"} run scoreboard players operation $guard_max_y whimc.dummy += $guard_extra whimc.dummy
scoreboard players operation $guard_dy whimc.dummy = $guard_max_y whimc.dummy
execute store result storage whimc:clone_guard box.dy int 1 run scoreboard players operation $guard_dy whimc.dummy -= $guard_min_y whimc.dummy

# A loaded marker has the latest bounds, even before registration and even if its button is missing.
scoreboard players set $guard_blocked whimc.dummy 0
function whimc:barrelbot/clone/safety/anchors with storage whimc:clone_guard box
execute as @e[type=marker,tag=whimc.barrelbot.puzzle_storage,distance=0..] unless score $guard_blocked whimc.dummy matches 1 run function whimc:barrelbot/clone/safety/marker
execute if score $guard_blocked whimc.dummy matches 1 run return 0

# Registered bounds also protect partial boards whose buttons lie outside the loaded chunks.
data modify storage whimc:clone_guard entries set value []
function whimc:barrelbot/clone/safety/registry with storage whimc:storage queue_world
execute if data storage whimc:clone_guard target run function whimc:barrelbot/clone/safety/exempt with storage whimc:clone_guard box
execute store result score $guard_left whimc.dummy run data get storage whimc:clone_guard entries
execute if score $guard_left whimc.dummy matches 1.. run function whimc:barrelbot/clone/safety/next
data remove storage whimc:clone_guard entries
execute if score $guard_blocked whimc.dummy matches 1 run return 0
return 1
