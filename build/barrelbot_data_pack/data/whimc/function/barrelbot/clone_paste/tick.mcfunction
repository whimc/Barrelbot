execute unless score $clone_paste_active whimc.dummy matches 1 run return 0
# The 1.21 queue did not record a dimension. Do not replay its stale work in a different world.
execute unless data storage whimc:storage queue_world.dimension run tag @a remove whimc.queue_initiator
execute unless data storage whimc:storage queue_world.dimension run return run scoreboard players set $clone_paste_active whimc.dummy 0
execute if score $clone_paste_wait whimc.dummy matches 1.. run scoreboard players remove $clone_paste_wait whimc.dummy 1
execute if score $clone_paste_wait whimc.dummy matches 1.. run return 0
function whimc:barrelbot/clone_paste/next_entry with storage whimc:storage queue_world
