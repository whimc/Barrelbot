function whimc:barrelbot/dev/clone/cascade_defaults
execute unless score @s whimc.barrelbot.cascade.x matches -256..256 run return 0
execute unless score @s whimc.barrelbot.cascade.z matches -256..256 run return 0
execute unless score @s whimc.barrelbot.cascade.x_spacing matches 0..100000 run return 0
execute unless score @s whimc.barrelbot.cascade.z_spacing matches 0..100000 run return 0
scoreboard players operation $cells whimc.dummy = @s whimc.barrelbot.cascade.x
scoreboard players operation $cells whimc.dummy *= @s whimc.barrelbot.cascade.z
execute if score $cells whimc.dummy matches -1..1 run return 0
execute unless score $cells whimc.dummy matches -256..256 run return 0
scoreboard players operation $temp whimc.barrelbot.cascade.x = @s whimc.barrelbot.cascade.x
scoreboard players operation $temp whimc.barrelbot.cascade.z = @s whimc.barrelbot.cascade.z
scoreboard players operation $temp whimc.barrelbot.cascade.x_spacing = @s whimc.barrelbot.cascade.x_spacing
scoreboard players operation $temp whimc.barrelbot.cascade.z_spacing = @s whimc.barrelbot.cascade.z_spacing
scoreboard players operation $jump_x whimc.dummy = $queue_width whimc.dummy
scoreboard players add $jump_x whimc.dummy 1
scoreboard players operation $jump_x whimc.dummy += $temp whimc.barrelbot.cascade.x_spacing
scoreboard players operation $jump_z whimc.dummy = $queue_depth whimc.dummy
scoreboard players add $jump_z whimc.dummy 1
scoreboard players operation $jump_z whimc.dummy += $temp whimc.barrelbot.cascade.z_spacing
execute if score $temp whimc.barrelbot.cascade.x matches ..-1 run scoreboard players operation $jump_x whimc.dummy *= #-1 whimc.const
execute if score $temp whimc.barrelbot.cascade.z matches ..-1 run scoreboard players operation $jump_z whimc.dummy *= #-1 whimc.const
execute if score $temp whimc.barrelbot.cascade.x matches ..-1 run scoreboard players operation $temp whimc.barrelbot.cascade.x *= #-1 whimc.const
execute if score $temp whimc.barrelbot.cascade.z matches ..-1 run scoreboard players operation $temp whimc.barrelbot.cascade.z *= #-1 whimc.const
function whimc:barrelbot/clone_paste/build_cascade_queue
return 1
