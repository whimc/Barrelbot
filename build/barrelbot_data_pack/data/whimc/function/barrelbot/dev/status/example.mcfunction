data modify storage whimc:diagnostics literal.c0 set value {text:""}
data modify storage whimc:diagnostics literal.c0.text set from storage whimc:diagnostics examples[0].reason
data modify storage whimc:diagnostics literal.c1 set value {text:""}
data modify storage whimc:diagnostics literal.c1.text set from storage whimc:diagnostics examples[0].dimension
tellraw @s [{nbt:"literal.c0",interpret:true,storage:"whimc:diagnostics",color:"yellow"},{text:"  #",color:"gray"},{nbt:"examples[0].id",storage:"whimc:diagnostics",color:"aqua"},{text:"  "},{nbt:"literal.c1",interpret:true,storage:"whimc:diagnostics",color:"gray"},{text:"  "},{nbt:"examples[0].x",storage:"whimc:diagnostics"},{text:" "},{nbt:"examples[0].y",storage:"whimc:diagnostics"},{text:" "},{nbt:"examples[0].z",storage:"whimc:diagnostics"}]
data remove storage whimc:diagnostics examples[0]
scoreboard players remove $diag_lines whimc.dummy 1
execute if score $diag_lines whimc.dummy matches 1.. if data storage whimc:diagnostics examples[0] run function whimc:barrelbot/dev/status/example
