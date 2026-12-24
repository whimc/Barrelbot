function kmc.ui:api/prompt_input
execute unless entity @s[tag=kmc.ui.prompted] run tellraw @s {text:"Puzzle naming is unavailable. Wait for the world to finish loading and try again.",color:"red"}
execute unless entity @s[tag=kmc.ui.prompted] run return 0
execute on vehicle on passengers as @s[type=interaction] run data modify entity @s height set value 0.0f
tag @s add kmc.text_input.name_puzzle
tellraw @s {text:"Open any hotbar book, write the puzzle name on page one and click Done. Sneak to cancel.",color:"gold"}
