scoreboard players set @s whimc.click_wfoas 0
execute if predicate whimc:holding_coas_mainhand run return 0
execute if predicate whimc:barrelbot/holding_edit_wand run return run function whimc:barrelbot/editor/edit_wand/click
execute unless predicate whimc:holding_wfoas_mainhand if items entity @s weapon.offhand warped_fungus_on_a_stick[minecraft:custom_data~{whimc_puzzle_wand:true}] run function whimc:barrelbot/editor/edit_wand/click
