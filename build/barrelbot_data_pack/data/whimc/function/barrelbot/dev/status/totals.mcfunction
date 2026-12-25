data modify storage whimc:diagnostics registry.dimension set from storage whimc:diagnostics view.dimension
$execute store result storage whimc:diagnostics registry.saved int 1 if data storage whimc:storage puzzle_instances[{dimension:"$(dimension)"}]
