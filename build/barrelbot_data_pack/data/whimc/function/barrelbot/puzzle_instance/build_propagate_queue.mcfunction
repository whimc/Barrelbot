data modify storage whimc:storage propagate_queue set value []
data modify storage whimc:storage propagate_candidates set value []
function whimc:barrelbot/puzzle_instance/same_world with storage whimc:storage queue_world
function whimc:barrelbot/puzzle_instance/filter_propagate_queue
