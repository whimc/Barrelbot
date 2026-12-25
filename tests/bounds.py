"""Exercise both corners of the size editor through a connected player's clicks and view."""
import struct

from gameplay import BB
from menus import entity_id, interact


def bounds(s, player):
    run = "execute as barreltester at @s run "
    toggle = run + f"function {BB}dev/toggle_edit_mode"
    floor = 'if entity @e[type=block_display,tag=whimc.editor_floor,nbt={block_state:"minecraft:yellow_stained_glass",'
    marker = "if data entity @e[type=marker,tag=whimc.edit_mode,limit=1] data.bounding_box"
    closed = ("unless entity @a[tag=whimc.dragging_node]", "unless entity @e[tag=whimc.edit_mode]",
              "unless entity @e[tag=whimc.editor_outline]", "unless entity @e[tag=whimc.editor_node]",
              "unless entity @e[tag=whimc.node_display]")

    def walk_to(z):
        player.send(30, struct.pack(">dddB", 8.5, 200, z, 1))  # MovePlayer.Pos
        player.send(13)  # ClientTickEnd, required between position updates

    def grab(corner, yaw, pitch, *, label=""):
        player.look(yaw, pitch)
        node = entity_id(s, player, f"@e[type=interaction,tag=whimc.{corner}_node,limit=1,sort=nearest]")
        interact(player, node)
        s.check(f"grab {label}{corner} handle", "if entity @a[tag=whimc.dragging_node]", timeout=2)
        return node

    s.batch("tp barreltester 8.5 200 10.5 135 26", "loot give barreltester loot whimc:edit_wand",
            run + f"function {BB}dev/link_puzzle", toggle,
            "execute store result score $edges whimc.dummy if entity @e[type=block_display,"
            'tag=whimc.editor_outline,nbt={Glowing:1b,block_state:"minecraft:yellow_concrete"}]')
    s.check("yellow outline spans all five by four by five blocks",
            "if score $edges whimc.dummy matches 12",
            floor + "Pos:[6.0d,200.0d,8.0d],transformation:{scale:[5.0f,0.015625f,5.0f]}}]",
            "if entity @e[tag=whimc.stretch_y,nbt={transformation:{scale:[0.0625f,4.0f,0.0625f]}}]",
            "if entity @e[type=interaction,tag=whimc.min_node,nbt={Pos:[6.5d,199.75d,8.5d],height:1.0f}]",
            "if entity @e[type=item_display,tag=whimc.node_display,nbt={Pos:[6.5d,200.25d,8.5d],"
            'Glowing:1b,item:{id:"minecraft:yellow_concrete"}}]')
    low = grab("min", 135, 26)
    walk_to(11.5)
    s.check("walking moves the grabbed handle",
            "if entity @e[tag=whimc.min_node,nbt={Pos:[6.5d,199.75d,9.5d]}]", timeout=2)
    player.look(-65, -15)
    s.check("dragging across the other corner keeps bounds ordered",
            marker + "{min_x:10,min_y:201,min_z:12,max_x:11,max_y:202,max_z:12}",
            floor + "Pos:[10.0d,202.0d,12.0d],transformation:{scale:[2.0f,0.015625f,1.0f]}}]", timeout=2)
    walk_to(10.5)
    player.look(110, 25)
    s.check("moving lower handle updates marker and outline",
            marker + "{min_x:5,min_y:199,min_z:9,max_x:10,max_y:202,max_z:12}",
            floor + "Pos:[5.0d,200.0d,9.0d],transformation:{scale:[6.0f,0.015625f,4.0f]}}]",
            "if entity @e[tag=whimc.node_display,nbt={Pos:[5.5d,200.25d,9.5d]}]", timeout=2)
    interact(player, low)
    s.check("click again to release", "unless entity @a[tag=whimc.dragging_node]", timeout=2)

    grab("max", -45, -30)
    player.look(-45, -50)
    final = "{min_x:5,min_y:199,min_z:9,max_x:9,max_y:203,max_z:11}"
    s.check("moving upper handle resizes all three axes",
            marker + final, floor + "transformation:{scale:[5.0f,0.015625f,3.0f]}}]",
            "if entity @e[type=block_display,tag=whimc.stretch_z,tag=whimc.far_x,tag=whimc.far_y,"
            "nbt={transformation:{scale:[0.0625f,0.0625f,3.0f],translation:[5.0f,5.0f,0.0f]}}]", timeout=2)
    s.batch(toggle, run + f"function {BB}dev/inspect_puzzle")
    s.check("close during drag and inspect saved bounds", *closed,
            "if data storage whimc:storage InspectBounds" + final,
            "positioned 20.5 200.5 10.5 if entity @e[type=marker,tag=whimc.barrelbot.puzzle_storage,"
            "distance=..0.1,nbt={data:{bounding_box:{min_x:18,max_x:22}}}]")
    s.batch(toggle)
    s.check("reopen with both handles at saved corners",
            "if entity @e[tag=whimc.min_node,nbt={Pos:[5.5d,199.75d,9.5d]}]",
            "if entity @e[tag=whimc.max_node,nbt={Pos:[9.5d,203.75d,11.5d]}]")
    s.batch(toggle, "clear barreltester")
    s.check("size editor leaves no handles or outlines", *closed)

    # The copy includes Y=199 in its bounds, but the floor covers its lower corner at Y=200.
    s.batch("fill 17 200 8 18 200 9 stone", "fill 22 203 11 23 203 12 barrier",
            "tp barreltester 20.5 200 10.5 135 7",
            "loot give barreltester loot whimc:edit_wand", run + f"function {BB}dev/link_puzzle", toggle)
    s.check("buried corner lifts both hitbox and display above the floor",
            marker + "{min_x:18,min_y:199,min_z:8,max_x:22,max_y:202,max_z:12}",
            "if entity @e[type=interaction,tag=whimc.min_node,nbt={Pos:[18.5d,200.75d,8.5d],height:1.0f}]",
            "if entity @e[type=item_display,tag=whimc.node_display,nbt={Pos:[18.5d,201.25d,8.5d],"
            'Glowing:1b,item:{id:"minecraft:yellow_concrete"}}]')
    s.check("floor tint follows the surface and upper handle stays below the ceiling",
            floor + "Pos:[18.0d,201.0d,8.0d]}]",
            "if entity @e[tag=whimc.max_node,nbt={Pos:[22.5d,201.75d,12.5d]}]",
            "if entity @e[tag=whimc.node_display,nbt={Pos:[22.5d,202.25d,12.5d]}]")
    low = grab("min", 135, 7, label="raised ")
    player.look(110, 7)
    s.check("horizontal drag of raised corner preserves the lower Y",
            "if entity @e[tag=whimc.min_node,nbt={Pos:[17.5d,200.75d,9.5d]}]",
            "if entity @e[tag=whimc.node_display,nbt={Pos:[17.5d,201.25d,9.5d]}]",
            marker + "{min_x:17,min_y:199,min_z:9,max_x:22,max_y:202,max_z:12}", timeout=2)
    interact(player, low)
    s.check("release raised corner", "unless entity @a[tag=whimc.dragging_node]", timeout=2)
    grab("max", -45, -13, label="lowered ")
    player.look(-75, -13)
    moved = "{min_x:17,min_y:199,min_z:9,max_x:23,max_y:202,max_z:11}"
    s.check("dragging the opposite corner preserves the buried lower Y", marker + moved, timeout=2)
    s.batch(toggle, run + f"function {BB}dev/inspect_puzzle", "clear barreltester")
    s.check("saved bounds exclude both handle offsets", *closed, "if data storage whimc:storage InspectBounds" + moved)
