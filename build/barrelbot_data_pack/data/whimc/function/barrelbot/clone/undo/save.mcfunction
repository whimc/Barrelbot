# Pulse a SAVE block above the destination. A redstone save stays in the server's
# template cache until reload. No files, permanent staging areas or entities.
$setblock ~ ~ ~ structure_block[mode=save]{mode:"SAVE",name:"whimc:undo/$(key)/$(bank)_$(index)_$(phase)",posX:0,posY:-$(size_y),posZ:0,sizeX:$(size_x),sizeY:$(size_y),sizeZ:$(size_z),ignoreEntities:1b,strict:1b} strict
setblock ~ ~1 ~ redstone_block
execute store success score $powered whimc.dummy if data block ~ ~ ~ {powered:1b}
setblock ~ ~1 ~ air strict
setblock ~ ~ ~ air strict
execute unless score $powered whimc.dummy matches 1 run return 0
return run function whimc:barrelbot/clone/undo/compare with storage whimc:clone box
