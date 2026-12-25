# Walk an immutable list by index, avoiding a full NBT list copy at every step.
execute store result storage whimc:clone_guard_index cursor.i int 1 run scoreboard players remove $guard_left whimc.dummy 1
function whimc:barrelbot/clone/safety/entry with storage whimc:clone_guard_index cursor
execute unless score $guard_blocked whimc.dummy matches 1 if score $guard_left whimc.dummy matches 1.. run function whimc:barrelbot/clone/safety/next
