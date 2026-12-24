# Keep the editable display, container and puzzle reset in sync.
execute if score $locked whimc.dummy matches 0 run tag @s add whimc.barrelbot.function.locked
execute if score $locked whimc.dummy matches 0 run data modify block ~ ~ ~ components."minecraft:lock" set value {components:{"minecraft:custom_name":"_LOCKTYPE: PERMALOCK"}}
execute if score $locked whimc.dummy matches 1 run tag @s remove whimc.barrelbot.function.locked
execute if score $locked whimc.dummy matches 1 run data remove block ~ ~ ~ components."minecraft:lock"
