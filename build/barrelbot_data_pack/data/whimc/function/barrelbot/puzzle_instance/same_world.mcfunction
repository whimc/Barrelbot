# Only include verified records from the initiating world.
$data modify storage whimc:storage propagate_candidates append from storage whimc:storage puzzle_instances[{dimension:"$(dimension)"}]
