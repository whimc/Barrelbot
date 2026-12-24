function whimc:barrelbot/manager/assign_instructors
function whimc:barrelbot/dev/save_instructors with storage whimc:macro Pos
scoreboard players set #raycast_length whimc.dummy 0
particle end_rod ~ ~1 ~1
particle end_rod ~ ~1 ~
particle end_rod ~ ~ ~1
particle end_rod ~ ~ ~
particle end_rod ~1 ~1 ~1
particle end_rod ~1 ~1 ~
particle end_rod ~1 ~ ~1
particle end_rod ~1 ~ ~
playsound minecraft:entity.player.levelup block @a ~ ~ ~ 1 2
