scoreboard players set $linked_parent whimc.dummy 0
execute on passengers if data entity @s data.clone_source_id store result score $linked_parent whimc.dummy run data get entity @s data.clone_source_id
function whimc:barrelbot/puzzle_instance/build_propagate_queue
data modify storage whimc:storage clone_paste_queue set from storage whimc:storage propagate_queue
