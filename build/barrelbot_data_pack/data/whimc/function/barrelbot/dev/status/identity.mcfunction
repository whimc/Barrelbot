# ID conflicts matter across dimensions. A second manager in the same block is also unsafe.
execute align xyz store result score $diag_here whimc.dummy if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,dx=0,dy=0,dz=0]
execute align xyz store result storage whimc:diagnostics manager.markers int 1 if entity @e[type=marker,tag=whimc.barrelbot.puzzle_storage,dx=0,dy=0,dz=0]
execute store result storage whimc:diagnostics manager.here int 1 run scoreboard players get $diag_here whimc.dummy
execute store result storage whimc:diagnostics manager.active int 1 if entity @s[tag=whimc.barrelbot.puzzle_manager.active]
execute if data storage whimc:diagnostics {manager:{id:0}} run return 0
$execute store result storage whimc:diagnostics manager.loaded int 1 if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,scores={whimc.barrelbot.puzzle_id=$(id)}]
$execute store result storage whimc:diagnostics manager.registered int 1 if data storage whimc:storage puzzle_instances[{id:$(id)}]
$execute store result storage whimc:diagnostics manager.at_button int 1 if data storage whimc:storage puzzle_instances[{dimension:"$(dimension)",x:$(x),y:$(y),z:$(z)}]
$execute if data storage whimc:storage puzzle_instances[{id:$(id),type:$(type),x:$(x),y:$(y),z:$(z),dimension:"$(dimension)",uuid:$(uuid)}] run data modify storage whimc:diagnostics manager.exact set value 1b
