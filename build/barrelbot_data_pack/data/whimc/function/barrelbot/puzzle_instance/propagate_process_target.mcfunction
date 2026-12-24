# Recheck a queued ID against the actual manager and its parent after loading the chunk.
scoreboard players set $target_present whimc.dummy 0
$execute align xyz as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,tag=!whimc.barrelbot.puzzle_manager.active,scores={whimc.barrelbot.puzzle_id=$(id),whimc.barrelbot.puzzle_type_id=$(type)},dx=0,dy=0,dz=0] on passengers if data entity @s data.bounding_box.max_z run function whimc:barrelbot/clone/propagate/check_source
