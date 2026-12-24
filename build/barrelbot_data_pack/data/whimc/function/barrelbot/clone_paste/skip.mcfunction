# Keep failed undo entries so the teacher can correct the problem and retry.
execute if data storage whimc:clone {job:"undo"} run data modify storage whimc:clone skipped append from storage whimc:storage clone_paste_queue[0]
$data modify storage whimc:clone status.failures append value {x:$(x),y:$(y),z:$(z)}
data modify storage whimc:clone status.failures[-1].reason set from storage whimc:clone reason
execute if data storage whimc:storage clone_paste_queue[0].id run data modify storage whimc:clone status.failures[-1].id set from storage whimc:storage clone_paste_queue[0].id
$tellraw @a[tag=whimc.queue_initiator] [{text:"Skipped $(x) $(y) $(z) • ",color:"red"},{nbt:"reason",storage:"whimc:clone",color:"yellow"}]
