scoreboard players set @s whimc.button_delay 25
execute unless function whimc:barrelbot/puzzle_instance/unambiguous run return run tellraw @a[distance=..10] [{text:"Duplicate puzzle #",color:"red"},{score:{name:"@s",objective:"whimc.barrelbot.puzzle_id"}},{text:". Ask a teacher to check Puzzle Registry before running or resetting."}]
execute store result score $is_active whimc.dummy if entity @s[tag=whimc.barrelbot.puzzle_manager.active]
execute if score $is_active whimc.dummy matches 0 run function whimc:barrelbot/manager/start_execution
execute if score $is_active whimc.dummy matches 1 run function whimc:barrelbot/manager/stop_execution
