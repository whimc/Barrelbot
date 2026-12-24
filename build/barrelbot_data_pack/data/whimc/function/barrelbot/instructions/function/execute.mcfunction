execute store result score $stack_depth whimc.dummy if data storage whimc:storage marker_data.stack[]
execute if score $stack_depth whimc.dummy > #MAX_RECURSION_DEPTH whimc.const run function whimc:barrelbot/functions/recursion_limit_reached
execute if score $stack_depth whimc.dummy > #MAX_RECURSION_DEPTH whimc.const run return 0
# Re-read the visible name for old function items whose ID is serialized 1.20 JSON.
data remove storage whimc:storage requested_name
data modify storage whimc:storage requested_name set from storage whimc:storage item_data.components."minecraft:custom_name"
execute unless data storage whimc:storage requested_name run data modify storage whimc:storage requested_name set from storage whimc:storage current_step.function_id
execute unless data storage whimc:storage requested_name run return 0
data remove storage whimc:storage function
data modify storage whimc:storage stack_entry set value {step: 0, function: 0}
scoreboard players set $lookup_index whimc.dummy 0
function whimc:barrelbot/functions/retrieve_function with storage whimc:storage stack_entry
execute unless data storage whimc:storage function run return 0
data modify storage whimc:storage stack_entry.length set from storage whimc:storage function.length
data modify storage whimc:storage stack_entry.Pos set from storage whimc:storage function.Pos
data modify storage whimc:storage DisplayArcs append value {}
data modify storage whimc:storage DisplayArcs[-1].Pos1 set from storage whimc:storage function.Pos
data modify storage whimc:storage DisplayArcs[-1].Pos2 set from storage whimc:storage marker_data.stack[-1].Pos
scoreboard players add $arc_count whimc.dummy 1
data modify storage whimc:storage marker_data.stack append from storage whimc:storage stack_entry
execute as @e[type=item_display, tag=whimc.execution_display, predicate=whimc:barrelbot/match_bot_id] run function whimc:barrelbot/display/push_back
function whimc:barrelbot/display/function/spawn_displays
function whimc:barrelbot/bot/grab_slot
execute if data storage whimc:storage current_step.instruction run function whimc:barrelbot/instructions/general/execute_instruction with storage whimc:storage current_step
