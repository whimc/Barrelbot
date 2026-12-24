"""Read-only teacher tools on a synthetic world with good, missing and conflicting data."""
from gameplay import BB


def diagnostics(s):
    dev = f"execute as barreltester at @s run function {BB}dev/"
    inspect = dev + "inspect_puzzle"
    status = dev + "puzzle_registry_status"
    target = "@e[tag=test.diag,limit=1]"
    duplicate = "@e[tag=test.duplicate,limit=1]"
    registry = "storage whimc:storage puzzle_instances"
    found = "if data storage whimc:diagnostics "
    s.batch("kill @e[type=!player,tag=!kmc.utility,y=190,dy=40,x=0,dx=31,z=0,dz=31]",
            "fill 1 198 1 28 216 28 air", "fill 1 199 1 28 199 28 stone",
            "clear barreltester", "gamemode creative barreltester", "tp barreltester 8.5 200 8.5",
            "tick freeze")
    try:
        s.batch(f"data modify {registry} set value []", "setblock 8 200 8 stone_button[face=floor]",
                'summon text_display 8.5 200.5 8.5 {Tags:["whimc.barrelbot.puzzle_manager","test.diag"],'
                'Passengers:[{id:"minecraft:marker",Tags:["whimc.barrelbot.puzzle_storage"],'
                'data:{bounding_box:{min_x:10,min_y:199,min_z:6,max_x:6,max_y:202,max_z:10},'
                'success_function:"defer",clone_source_id:1234}}]}',
                f"scoreboard players set {target} whimc.barrelbot.puzzle_id 8001",
                f"scoreboard players set {target} whimc.barrelbot.puzzle_type_id 8002",
                "data modify storage whimc:storage puzzle_names append value "
                '''{puzzle_id:8002,Name:"Pilot's course"}''',
                f"execute as {target} at @s run function {BB}puzzle_instance/register", dev + "link_puzzle",
                f"execute positioned 7 200 8 run function {BB}dev/spawn_bot",
                "execute positioned 7.5 200.5 8.5 as @e[tag=whimc.barrelbot,distance=..0.1] on passengers "
                'run data modify entity @s data.success_function set value "touch_blue"',
                "execute positioned 7.5 200.5 8.5 run scoreboard players reset "
                "@e[tag=whimc.barrelbot,distance=..0.1] whimc.barrelbot.bot_id",
                "setblock 9 200 8 yellow_shulker_box",
                'summon item_display 9.5 200.5 8.5 {Tags:["whimc.instructor","test.box"]}', inspect)
        s.check("inspect reads the selected name, location, dimensions and individual goals",
                found + '''view{selection:"Linked button",name:"Pilot's course",source:1234,state:"Stopped"}''',
                found + 'manager{id:8001,type:8002,dimension:"minecraft:overworld",x:8,y:200,z:8,exact:1b}',
                found + 'area{min_x:6,max_x:10,size_x:5,size_y:4,size_z:5,bots:1,blue:1,instructors:1}',
                "if data storage whimc:storage InspectBounds{min_x:10,max_x:6}",
                'if data storage whimc:storage {InspectSuccess:"defer"}',
                "if score $diag_bad_instructors whimc.dummy matches 1", "if score $diag_bad_bots whimc.dummy matches 1",
                "unless score @e[tag=test.box,limit=1] whimc.barrelbot.bot_id matches -2147483648..",
                "if score $temp whimc.barrelbot.puzzle_id matches 8001")

        s.batch("setblock 20 200 8 stone_button[face=floor]",
                'summon text_display 20.5 200.5 8.5 {Tags:["whimc.barrelbot.puzzle_manager","test.duplicate"]}',
                f"scoreboard players set {duplicate} whimc.barrelbot.puzzle_id 8001",
                f"scoreboard players set {duplicate} whimc.barrelbot.puzzle_type_id 8002",
                f"execute as {duplicate} at @s run function {BB}puzzle_instance/register",
                "tp barreltester 20.5 200 8.5", inspect)
        s.check("inspect follows selected UUID even beside a duplicate ID",
                found + "manager{x:8,loaded:2,registered:2,exact:1b}", found + "area{bots:1}",
                "if score barreltester whimc.barrelbot.puzzle_id matches 8001")

        s.batch("scoreboard players reset barreltester whimc.barrelbot.puzzle_id",
                f"scoreboard players reset {duplicate} whimc.barrelbot.puzzle_id",
                f"scoreboard players reset {duplicate} whimc.barrelbot.puzzle_type_id", inspect)
        s.check("inspect nearest damaged button neither assigns IDs nor reuses old bounds",
                found + 'view{selection:"Nearest button",goal:"Missing",source:0}',
                found + "manager{x:20,id:0,type:0}", "unless data storage whimc:diagnostics area",
                "unless data storage whimc:storage InspectBounds", "unless data storage whimc:storage InspectSuccess",
                "unless score barreltester whimc.barrelbot.puzzle_id matches -2147483648..",
                f"unless score {duplicate} whimc.barrelbot.puzzle_id matches -2147483648..",
                f"unless score {duplicate} whimc.barrelbot.puzzle_type_id matches -2147483648..")

        s.batch(f"data modify {registry} append value "
                '{id:8003,type:8002,source:0,x:8000,y:200,z:8,dimension:"minecraft:overworld",'
                'uuid:[I;3,4,5,6],bounds:{min_x:7998,min_y:199,min_z:6,max_x:8002,max_y:202,max_z:10}}',
                f"data modify {registry} append value "
                '{id:8003,type:8002,source:0,x:8,y:200,z:8,dimension:"minecraft:the_nether",'
                'uuid:[I;4,5,6,7],bounds:{min_x:6,min_y:199,min_z:6,max_x:10,max_y:202,max_z:10}}',
                f"data modify {registry} append value " + '{id:8004,type:8002,x:10,y:200,z:8}',
                f"data modify storage test:status original set from {registry}", status,
                f"execute store success score $changed_registry whimc.dummy run "
                f"data modify storage test:status original set from {registry}")
        s.check("registry distinguishes stale, unloaded, duplicate and incomplete entries without writes",
                found + 'registry{dimension:"minecraft:overworld",records:5,saved:3}',
                "if score $diag_invalid whimc.dummy matches 1", "if score $diag_damaged whimc.dummy matches 1",
                "if score $diag_duplicates whimc.dummy matches 4", "if score $diag_stale whimc.dummy matches 1",
                "if score $diag_offline whimc.dummy matches 1", "if score $diag_incomplete whimc.dummy matches 2",
                "if score $changed_registry whimc.dummy matches 0")

        s.batch(f"data modify {registry} set value []", status)
        s.check("registry status leaves unregistered managers untouched",
                f"unless data {registry}[0]", "if score $diag_unlisted whimc.dummy matches 2",
                "unless score barreltester whimc.barrelbot.puzzle_id matches -2147483648..")
    finally:
        s.batch("tick unfreeze")
