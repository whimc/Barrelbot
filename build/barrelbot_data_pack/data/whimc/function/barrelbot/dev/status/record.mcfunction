$execute store result score $diag_rows whimc.dummy if data storage whimc:storage puzzle_instances[{id:$(id)}]
$execute store result score $diag_places whimc.dummy if data storage whimc:storage puzzle_instances[{dimension:"$(dimension)",x:$(x),y:$(y),z:$(z)}]
execute if score $diag_rows whimc.dummy matches 2.. run data modify storage whimc:diagnostics row.reason set value "Duplicate saved ID"
execute if score $diag_places whimc.dummy matches 2.. run data modify storage whimc:diagnostics row.reason set value "Shared saved location"
execute if data storage whimc:diagnostics row.reason run scoreboard players add $diag_duplicates whimc.dummy 1
$execute unless data storage whimc:diagnostics {view:{dimension:"$(dimension)"}} run return 0
$execute unless loaded $(x) $(y) $(z) run return run scoreboard players add $diag_offline whimc.dummy 1
$execute if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,x=$(x),y=$(y),z=$(z),dx=0,dy=0,dz=0,scores={whimc.barrelbot.puzzle_id=$(id)},nbt={UUID:$(uuid)}] run return 1
scoreboard players add $diag_stale whimc.dummy 1
data modify storage whimc:diagnostics row.reason set value "Stale location"
