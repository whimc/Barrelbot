execute unless score $queue_width whimc.dummy matches 0..47 run return 0
execute unless score $queue_height whimc.dummy matches 0..47 run return 0
execute unless score $queue_depth whimc.dummy matches 0..47 run return 0
return run function whimc:barrelbot/clone/propagate/size_ok
