execute unless score $queue_width whimc.dummy matches 0..32767 run return 0
execute unless score $queue_height whimc.dummy matches 0..32767 run return 0
execute unless score $queue_depth whimc.dummy matches 0..32767 run return 0
scoreboard players operation $volume whimc.dummy = $queue_width whimc.dummy
scoreboard players add $volume whimc.dummy 1
scoreboard players operation $factor whimc.dummy = $queue_height whimc.dummy
scoreboard players add $factor whimc.dummy 1
scoreboard players operation $volume whimc.dummy *= $factor whimc.dummy
execute unless score $volume whimc.dummy matches 1..32768 run return 0
scoreboard players operation $factor whimc.dummy = $queue_depth whimc.dummy
scoreboard players add $factor whimc.dummy 1
scoreboard players operation $volume whimc.dummy *= $factor whimc.dummy
execute if score $volume whimc.dummy matches 1..32768 run return 1
return 0
