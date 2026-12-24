# Reject partial coordinates before reading counts. Never reuse another board's dimensions.
execute unless data storage whimc:diagnostics manager.bounds.min_x run return 0
execute unless data storage whimc:diagnostics manager.bounds.max_x run return 0
execute unless data storage whimc:diagnostics manager.bounds.min_y run return 0
execute unless data storage whimc:diagnostics manager.bounds.max_y run return 0
execute unless data storage whimc:diagnostics manager.bounds.min_z run return 0
execute unless data storage whimc:diagnostics manager.bounds.max_z run return 0
return 1
