data modify storage whimc:clone box.phase set value "after"
execute unless function whimc:barrelbot/clone/undo/snapshot_check run return run tellraw @a[tag=whimc.queue_initiator] {text:"Copy created but the verification snapshot failed. This copy cannot be undone.",color:"red"}
function whimc:barrelbot/clone/undo/features with storage whimc:clone box
data modify storage whimc:clone box.features set from storage whimc:clone features
data modify storage whimc:clone box.dimension set from storage whimc:storage queue_world.dimension
execute store result storage whimc:clone box.id int 1 run scoreboard players get $new_id whimc.barrelbot.puzzle_id
data modify storage whimc:clone completed append from storage whimc:clone box
