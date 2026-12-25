$data modify storage whimc:macro button set value {text:"",extra:[{text:"Puzzle",color:"white"},{text:" #$(id)",color:"aqua"},{text:"\n"},{text:""}]}
$data modify storage whimc:macro button.extra[0].text set from storage whimc:storage puzzle_names[{puzzle_id:$(type)}].Name
data modify storage whimc:macro button.extra[3] set from storage whimc:const text.barrelbot.start
execute if entity @s[tag=whimc.barrelbot.puzzle_manager.active] run data modify storage whimc:macro button.extra[3] set from storage whimc:const text.barrelbot.stop
data modify entity @s text set from storage whimc:macro button
# Keep the name clear of a bot or container right beside the button.
data modify entity @s transformation.translation set value [0.0f,0.65f,0.0f]
