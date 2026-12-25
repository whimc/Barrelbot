# The mounted target owns the live bounds. Never exempt a different scored marker.
execute if data storage whimc:clone_guard target run data modify storage whimc:clone_guard uuid set from entity @s UUID
execute if data storage whimc:clone_guard target store success score $guard_other whimc.dummy run data modify storage whimc:clone_guard uuid set from storage whimc:clone_guard target
execute if data storage whimc:clone_guard target if score $guard_other whimc.dummy matches 0 run return 0
execute if data storage whimc:clone {job:"update"} if data storage whimc:clone_guard target if function whimc:barrelbot/clone/safety/legacy_marker run return 0
function whimc:barrelbot/clone/safety/blocked
