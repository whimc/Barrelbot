execute unless entity @s[tag=kmc.ui.prompted] run return 0
tag @s remove kmc.ui.prompted
function #kmc:hook/text_input/cleanup_tags
function kmc.ui:int/load_hotbar
