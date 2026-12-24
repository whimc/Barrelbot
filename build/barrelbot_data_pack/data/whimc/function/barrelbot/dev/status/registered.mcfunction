data modify storage whimc:diagnostics examples set value []
$data modify storage whimc:diagnostics examples append from storage whimc:storage puzzle_instances[{id:$(id)}]
data modify storage whimc:diagnostics examples[].reason set value "Registered"
function whimc:barrelbot/dev/status/examples
