function whimc:barrelbot/dev/clone/cascade_defaults
tellraw @s ["",{"text":"Grid X × Z  ","color":"gold"},{"score":{"name":"@s","objective":"whimc.barrelbot.cascade.x"}}," × ",{"score":{"name":"@s","objective":"whimc.barrelbot.cascade.z"}},{"text":"   Spacing X × Z  ","color":"gold"},{"score":{"name":"@s","objective":"whimc.barrelbot.cascade.x_spacing"}}," × ",{"score":{"name":"@s","objective":"whimc.barrelbot.cascade.z_spacing"}}]
tellraw @s {text:"Use nonzero counts and nonnegative spacing. Negative counts reverse the axis.",color:"gray"}
