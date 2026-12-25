# Do not save a generated name against the shared type. Copies have different numbers.
$data modify storage whimc:storage puzzle_name set value "Puzzle #$(selected_id)"
$data modify storage whimc:storage puzzle_name set from storage whimc:storage puzzle_names[{puzzle_id:$(puzzle_type)}].Name
