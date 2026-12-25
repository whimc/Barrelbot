execute unless function whimc:barrelbot/clone_paste/begin run return 0
execute unless function whimc:barrelbot/clone_paste/plan_cascade run return run tellraw @s {text:"Choose 2 to 256 grid cells including the source, nonzero counts and gaps from 0 to 100000. Negative counts reverse an axis.",color:"red"}
function whimc:barrelbot/clone/preview/start
