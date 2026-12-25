execute store result score $paste_x whimc.dummy run data get entity @s Pos[0]
execute store result score $paste_y whimc.dummy run data get entity @s Pos[1]
execute store result score $paste_z whimc.dummy run data get entity @s Pos[2]
data modify storage whimc:storage clone_paste_queue set value []
function whimc:barrelbot/clone_paste/append_queue_entry
