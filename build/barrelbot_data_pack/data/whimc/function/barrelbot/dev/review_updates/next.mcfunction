$data modify storage whimc:clone review append value {id:$(id),x:$(x),y:$(y),z:$(z),link:"legacy",chunk:"unloaded"}
$execute if loaded $(x) $(y) $(z) run data modify storage whimc:clone review[-1].chunk set value "loaded"
execute store result score $review_parent whimc.dummy run data get storage whimc:storage clone_paste_queue[0].source
execute if score $review_parent whimc.dummy matches 1.. run data modify storage whimc:clone review[-1].link set value "linked"
$execute store result score $review_count whimc.dummy if data storage whimc:storage puzzle_instances[{id:$(id)}]
execute if score $review_count whimc.dummy matches 2.. run data modify storage whimc:clone review[-1].link set value "duplicate ID • blocked"
$execute unless data storage whimc:clone review[8] run tellraw @s [{text:"#$(id) • $(x) $(y) $(z) • ",color:"aqua"},{nbt:"review[-1].link",storage:"whimc:clone"},{text:" • "},{nbt:"review[-1].chunk",storage:"whimc:clone",color:"gray"}]
data remove storage whimc:storage clone_paste_queue[0]
execute if data storage whimc:storage clone_paste_queue[0] run function whimc:barrelbot/dev/review_updates/next with storage whimc:storage clone_paste_queue[0]
