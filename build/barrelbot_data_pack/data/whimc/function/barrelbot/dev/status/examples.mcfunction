# Only list a handful of coordinates. Keep the counts visible even on large worlds.
scoreboard players set $diag_lines whimc.dummy 5
execute if data storage whimc:diagnostics examples[0] run function whimc:barrelbot/dev/status/example
execute if data storage whimc:diagnostics examples[0] run tellraw @s {text:"Showing the first five locations.",color:"gray",italic:true}
data remove storage whimc:diagnostics examples
