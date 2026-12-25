# Players who earned the old setup advancement may have an ID but no storage.
$execute unless data storage kmc:storage players[{id:$(id)}] run function kmc:int/player_setup
scoreboard players reset #last_access kmc.id
