$execute store result storage whimc:diagnostics view.copies int 1 if data storage whimc:storage puzzle_instances[{source:$(id)}]
$tellraw @s [{text:"ID #$(id)  ·  $(loaded) loaded  ·  $(registered) registered  ·  ",color:"gray"},{nbt:"view.copies",storage:"whimc:diagnostics"},{text:" linked copies",color:"gray"}]
execute unless data storage whimc:diagnostics manager.exact run tellraw @s {text:"No exact registry match. Revisit this button and check for stale records.",color:"yellow"}
execute unless data storage whimc:diagnostics {manager:{at_button:0}} unless data storage whimc:diagnostics {manager:{at_button:1}} run tellraw @s {text:"Multiple saved records at this location. Verify the registry on a backup.",color:"red"}
execute unless data storage whimc:diagnostics {manager:{loaded:1}} run tellraw @s {text:"Duplicate loaded ID. Resolve the conflicting locations before editing.",color:"red"}
$execute unless data storage whimc:diagnostics {manager:{loaded:1}} run function whimc:barrelbot/dev/status/loaded {id:$(id)}
execute unless data storage whimc:diagnostics {manager:{registered:0}} unless data storage whimc:diagnostics {manager:{registered:1}} run tellraw @s {text:"Duplicate registered ID. Check the saved button locations before cloning.",color:"red"}
$execute unless data storage whimc:diagnostics {manager:{registered:0}} unless data storage whimc:diagnostics manager.exact run function whimc:barrelbot/dev/status/registered {id:$(id)}
$execute if data storage whimc:diagnostics manager.exact unless data storage whimc:diagnostics {manager:{registered:1}} run function whimc:barrelbot/dev/status/registered {id:$(id)}
