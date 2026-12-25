# Clear only the original slot whose stack was returned. Never bulk-clear unrelated slots.
execute if score $slot whimc.dummy matches -106 run item replace entity @s weapon.offhand with air
execute if score $slot whimc.dummy matches 0..35 run function whimc:barrelbot/no_smuggle/clear_functions/nested_execute_0 with storage whimc:storage Inventory[0]
