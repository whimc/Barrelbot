execute as @e[type=item_display, tag=whimc.barrelbot] at @s if block ~ ~ ~ air run function whimc:barrelbot/bot/kill
execute as @e[type=item_display, tag=whimc.instructor] at @s if block ~ ~ ~ air run function whimc:barrelbot/block/instructor/kill
execute as @e[type=marker, tag=whimc.barrelbot.function] at @s if block ~ ~ ~ air run function whimc:barrelbot/functions/delete
execute as @e[type=text_display, tag=whimc.barrelbot.puzzle_manager] at @s if block ~ ~ ~ air run function whimc:barrelbot/manager/delete_puzzle
execute as @e[type=text_display, tag=whimc.barrelbot.puzzle_manager] run function whimc:barrelbot/puzzle_instance/register
scoreboard players set #slow_tick whimc.dummy 0
execute as @e[type=block_display,tag=whimc.clone_preview] run function whimc:barrelbot/clone/preview/age
