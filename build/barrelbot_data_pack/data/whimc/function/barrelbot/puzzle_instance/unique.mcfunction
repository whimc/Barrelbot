# Scoreboards and several original runtime selectors are server-wide.
# Reject duplicate IDs, including known unloaded copies, before choosing an entity.
$execute store result score $owners whimc.dummy if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,scores={whimc.barrelbot.puzzle_id=$(id)}]
execute unless score $owners whimc.dummy matches 1 run return 0
$execute store result score $records whimc.dummy if data storage whimc:storage puzzle_instances[{id:$(id)}]
execute if score $records whimc.dummy matches 2.. run return 0
return 1
