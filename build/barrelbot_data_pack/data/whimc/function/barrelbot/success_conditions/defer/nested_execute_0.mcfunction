data modify storage whimc:macro success_condition.function set value "touch_green"
execute on passengers run data modify storage whimc:macro success_condition.function set from entity @s data.success_function
function whimc:barrelbot/success_conditions/defer/nested_macro_0 with storage whimc:macro success_condition
