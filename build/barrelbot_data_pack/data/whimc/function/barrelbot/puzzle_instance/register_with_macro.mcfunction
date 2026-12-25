$execute unless data storage whimc:storage puzzle_instances[{dimension:"$(dimension)",uuid:$(uuid)}] run return run data modify storage whimc:storage puzzle_instances append from storage whimc:macro instance
$data modify storage whimc:storage puzzle_instances[{dimension:"$(dimension)",uuid:$(uuid)}] set from storage whimc:macro instance
