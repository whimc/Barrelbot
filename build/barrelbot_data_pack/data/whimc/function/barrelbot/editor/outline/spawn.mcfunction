# Tint only the floor to keep bot faces visible through the twelve solid edges.
# One axis tag stretches a display. A far tag offsets it to the opposite face.
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.editor_floor","whimc.stretch_x","whimc.stretch_z"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_x"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_x","whimc.far_y"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_x","whimc.far_z"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_x","whimc.far_y","whimc.far_z"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_y"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_y","whimc.far_x"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_y","whimc.far_z"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_y","whimc.far_x","whimc.far_z"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_z"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_z","whimc.far_x"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_z","whimc.far_y"]}
summon block_display ~ ~ ~ {Tags:["whimc.new_outline","whimc.stretch_z","whimc.far_x","whimc.far_y"]}
execute as @e[type=block_display,tag=whimc.new_outline,distance=..0.01] run function whimc:barrelbot/editor/outline/setup
function whimc:barrelbot/editor/outline/adjust
