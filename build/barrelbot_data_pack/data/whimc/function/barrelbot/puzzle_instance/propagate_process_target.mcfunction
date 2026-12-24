# Registry entries can outlive their managers. Check the exact ID before replacing a copy.
$execute align xyz store success score $target_present whimc.dummy if entity @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,scores={whimc.barrelbot.puzzle_id=$(id),whimc.barrelbot.puzzle_type_id=$(type)},dx=0,dy=0,dz=0]
