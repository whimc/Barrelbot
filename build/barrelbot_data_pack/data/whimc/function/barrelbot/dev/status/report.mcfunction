tellraw @s {text:"Puzzle Registry",color:"gold",bold:true}
$tellraw @s {text:"All worlds  ·  $(loaded) loaded managers  ·  $(records) registered",color:"white"}
$tellraw @s {text:"$(dimension)  ·  $(local) loaded ($(active) running)  ·  $(saved) registered",color:"aqua"}
execute if score $diag_loaded whimc.dummy matches 513.. run tellraw @s {text:"Health checks cover the nearest 512 managers in this world.",color:"yellow"}
execute if data storage whimc:diagnostics pending[0] run tellraw @s {text:"Record checks cover the first 512 entries. Totals include every entry.",color:"yellow"}
execute if score $diag_invalid whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_invalid",objective:"whimc.dummy"},color:"red"},{text:" missing IDs or types. Check the original scoreboard before editing."}]
execute if score $diag_damaged whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_damaged",objective:"whimc.dummy"},color:"red"},{text:" with missing data or extra storage markers. Inspect the nearby buttons."}]
execute if score $diag_conflicts whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_conflicts",objective:"whimc.dummy"},color:"red"},{text:" loaded managers share an ID or button. Resolve conflicts before cloning."}]
execute if score $diag_duplicates whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_duplicates",objective:"whimc.dummy"},color:"red"},{text:" saved records share an ID or location. Verify them on a backup."}]
execute if score $diag_unlisted whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_unlisted",objective:"whimc.dummy"},color:"yellow"},{text:" loaded managers lack an exact registry match. Visit each button and inspect again."}]
execute if score $diag_stale whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_stale",objective:"whimc.dummy"},color:"yellow"},{text:" stale records in loaded chunks here. Verify these locations on a backup."}]
execute if score $diag_offline whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_offline",objective:"whimc.dummy"},color:"gray"},{text:" records here are outside loaded chunks. Visit to verify."}]
execute if score $diag_incomplete whimc.dummy matches 1.. run tellraw @s [{score:{name:"$diag_incomplete",objective:"whimc.dummy"},color:"yellow"},{text:" incomplete saved records. Visit to refresh their data."}]
$execute unless data storage whimc:diagnostics {registry:{archived:0}} run tellraw @s {text:"$(archived) legacy records archived separately. Visit old courses to register them.",color:"gray"}
execute unless data storage whimc:diagnostics examples[0] if score $diag_incomplete whimc.dummy matches 0 run tellraw @s {text:"No issues found in the checked locations.",color:"green"}
