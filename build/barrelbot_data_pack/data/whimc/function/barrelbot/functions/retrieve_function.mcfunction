# A modern name can be a string or a styled component. Compare the NBT directly.
# Only numeric indexes enter the macro, so apostrophes and quotes in names are safe.
$execute unless data storage whimc:storage functions[$(function)] run return 0
$data modify storage whimc:storage candidate_name set from storage whimc:storage functions[$(function)].id
execute store success score $different_name whimc.dummy run data modify storage whimc:storage candidate_name set from storage whimc:storage requested_name
$execute if score $different_name whimc.dummy matches 0 run data modify storage whimc:storage function set from storage whimc:storage functions[$(function)]
execute if score $different_name whimc.dummy matches 0 run return 1
execute store result storage whimc:storage stack_entry.function int 1 run scoreboard players add $lookup_index whimc.dummy 1
function whimc:barrelbot/functions/retrieve_function with storage whimc:storage stack_entry
