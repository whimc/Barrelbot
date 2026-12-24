# Key the last paste by the complete player UUID, never by a shared puzzle ID.
data modify storage whimc:clone owner set value {}
data modify storage whimc:clone owner.a set from entity @s UUID[0]
data modify storage whimc:clone owner.b set from entity @s UUID[1]
data modify storage whimc:clone owner.c set from entity @s UUID[2]
data modify storage whimc:clone owner.d set from entity @s UUID[3]
