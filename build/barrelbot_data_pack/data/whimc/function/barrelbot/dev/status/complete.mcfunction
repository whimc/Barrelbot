# Missing fields prevent macro expansion. Validate those first without modifying the row on disk.
execute unless data storage whimc:diagnostics row.id run return 0
execute unless data storage whimc:diagnostics row.x run return 0
execute unless data storage whimc:diagnostics row.y run return 0
execute unless data storage whimc:diagnostics row.z run return 0
execute unless data storage whimc:diagnostics row.dimension run return 0
execute unless data storage whimc:diagnostics row.uuid run return 0
function whimc:barrelbot/dev/status/record with storage whimc:diagnostics row
execute unless data storage whimc:diagnostics row.bounds.min_x run return 0
execute unless data storage whimc:diagnostics row.bounds.min_y run return 0
execute unless data storage whimc:diagnostics row.bounds.min_z run return 0
execute unless data storage whimc:diagnostics row.bounds.max_x run return 0
execute unless data storage whimc:diagnostics row.bounds.max_y run return 0
execute unless data storage whimc:diagnostics row.bounds.max_z run return 0
execute unless data storage whimc:diagnostics row.source run return 0
execute if data storage whimc:diagnostics {row:{id:0}} run return 0
execute if data storage whimc:diagnostics {row:{type:0}} run return 0
execute unless data storage whimc:diagnostics row.type run return 0
return 1
