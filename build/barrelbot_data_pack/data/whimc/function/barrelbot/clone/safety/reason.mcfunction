$data modify storage whimc:clone reason set value "Puzzle #$(id) overlaps the destination or its undo space. Move the destination or adjust the overlapping bounds."
$execute if data storage whimc:clone {job:"update"} run data modify storage whimc:clone reason set value "Puzzle #$(id) overlaps the new copy area. Adjust the puzzle bounds before updating."
