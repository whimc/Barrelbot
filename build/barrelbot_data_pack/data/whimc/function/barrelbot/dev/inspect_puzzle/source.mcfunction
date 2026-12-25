$execute store result score $diag_sources whimc.dummy if data storage whimc:storage puzzle_instances[{id:$(source)}]
$tellraw @s {text:"Explicit source #$(source)",color:"aqua"}
execute unless score $diag_sources whimc.dummy matches 1 run tellraw @s {text:"Source is missing or duplicated in the registry. Check its ID before updating.",color:"yellow"}
$function whimc:barrelbot/dev/status/registered {id:$(source)}
