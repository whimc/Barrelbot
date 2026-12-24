# Display names and custom goals as literal data. Do not expand user input as commands.
$execute unless data storage whimc:diagnostics {manager:{type:0}} run data modify storage whimc:diagnostics view.name set from storage whimc:storage puzzle_names[{puzzle_id:$(type)}].Name
data modify storage whimc:diagnostics literal.c0 set value {text:""}
data modify storage whimc:diagnostics literal.c0.text set from storage whimc:diagnostics view.selection
data modify storage whimc:diagnostics literal.c1 set value {text:""}
data modify storage whimc:diagnostics literal.c1.text set from storage whimc:diagnostics view.name
data modify storage whimc:diagnostics literal.c2 set value {text:""}
data modify storage whimc:diagnostics literal.c2.text set from storage whimc:diagnostics view.state
data modify storage whimc:diagnostics literal.c3 set value {text:""}
data modify storage whimc:diagnostics literal.c3.text set from storage whimc:diagnostics view.goal
$tellraw @s [{nbt:"literal.c0",interpret:true,storage:"whimc:diagnostics",color:"gold"},{text:"  "},{nbt:"literal.c1",interpret:true,storage:"whimc:diagnostics",color:"white",bold:true},{text:"  #$(id)  ·  type $(type)",color:"aqua"}]
$tellraw @s [{text:"$(dimension)  ·  button $(x) $(y) $(z)  ·  ",color:"gray"},{nbt:"literal.c2",interpret:true,storage:"whimc:diagnostics",color:"white"}]
tellraw @s [{text:"Goal  ",color:"gold"},{nbt:"literal.c3",interpret:true,storage:"whimc:diagnostics",color:"white"}]
execute if data storage whimc:diagnostics {manager:{id:0}} run tellraw @s {text:"Missing or invalid puzzle ID. Check the original scoreboard before editing.",color:"red"}
execute if data storage whimc:diagnostics {manager:{type:0}} run tellraw @s {text:"Missing or invalid type ID. Verify the course type on a backup.",color:"red"}
execute if data storage whimc:diagnostics {view:{selection:"Unconfirmed ID match"}} run tellraw @s {text:"Only the linked number matched here. Verify the location and select the button again.",color:"yellow"}
execute unless data storage whimc:diagnostics manager.button run tellraw @s {text:"Missing button block. Verify the manager location on a backup.",color:"red"}
execute unless data storage whimc:diagnostics manager.goal run tellraw @s {text:"Missing goal. Check the storage marker before setting a success condition.",color:"yellow"}
execute unless data storage whimc:diagnostics {manager:{id:0}} run function whimc:barrelbot/dev/inspect_puzzle/registry with storage whimc:diagnostics manager
execute if data storage whimc:diagnostics {view:{source:0}} run tellraw @s {text:"No explicit source. This can be an original or a legacy copy.",color:"gray"}
execute unless data storage whimc:diagnostics {view:{source:0}} run function whimc:barrelbot/dev/inspect_puzzle/source with storage whimc:diagnostics view
execute unless data storage whimc:diagnostics {manager:{here:1}} run tellraw @s {text:"Multiple managers at this button. Check for overlapping copies before editing.",color:"red"}
$execute unless data storage whimc:diagnostics {manager:{markers:1}} run tellraw @s {text:"$(markers) storage markers at this button. Only the attached marker controls this puzzle.",color:"yellow"}
execute unless data storage whimc:diagnostics manager.bounded run return run tellraw @s {text:"Missing bounds or storage marker. Check the button on a backup. Counts unavailable.",color:"red"}
function whimc:barrelbot/dev/inspect_puzzle/bounds
