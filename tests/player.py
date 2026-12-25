"""Synthetic 26.3 player. Connect only to the disposable server on loopback."""
from __future__ import annotations

import io
import re
import socket
import struct
import threading
import time
import uuid

from gameplay import BB, manager


def varint(value):
    return bytes([value]) if value < 128 else bytes([128 | (value & 127)]) + varint(value >> 7)


def read_int(stream):
    result = 0
    for shift in range(0, 35, 7):
        raw = stream.read(1)
        if not raw:
            raise EOFError
        result |= (raw[0] & 127) << shift
        if raw[0] < 128:
            return result
    raise ValueError("Invalid VarInt")


def string(value):
    data = value.encode()
    return varint(len(data)) + data


class Player:
    def __init__(self, port, name="barreltester"):
        self.socket = socket.create_connection(("127.0.0.1", port), timeout=20)
        self.reader = self.socket.makefile("rb")
        self.sequence = 0
        self.entities = {}
        self.send(0, varint(777) + string("127.0.0.1") + struct.pack(">H", port) + varint(2))
        self.send(0, string(name) + uuid.uuid4().bytes)
        packet, _ = self.read()
        if packet != 2:
            raise RuntimeError(f"Unexpected login packet {packet}")
        self.send(3)  # login acknowledged
        while True:
            packet, data = self.read()
            if packet == 2:
                raise RuntimeError("Server rejected configuration")
            if packet == 3:
                self.send(3)  # finish configuration
                break
            if packet in (4, 5, 15):
                self.send({4: 4, 5: 5, 15: 7}[packet], data)
        self.thread = threading.Thread(target=self.play, daemon=True)
        self.thread.start()

    def send(self, packet, data=b""):
        body = varint(packet) + data
        self.socket.sendall(varint(len(body)) + body)

    def read(self):
        body = io.BytesIO(self.reader.read(read_int(self.reader)))
        return read_int(body), body.read()

    def play(self):
        pose = (0,) * 5
        try:
            while True:
                packet, data = self.read()
                if packet == 1:  # Entity UUID to protocol ID for interaction packets
                    source = io.BytesIO(data)
                    entity_id = read_int(source)
                    self.entities[struct.unpack(">4i", source.read(16))] = entity_id
                elif packet == 45:  # keep alive
                    self.send(28, data)
                elif packet == 62:  # ping
                    self.send(45, data)
                elif packet == 11:  # chunk batch received
                    self.send(11, struct.pack(">f", 3))
                elif packet == 73:  # acknowledge teleport, position and rotation
                    n = read_int(io.BytesIO(data))
                    x, y, z, yaw, pitch, relative = struct.unpack(">ddd24xffI", data[len(varint(n)):])
                    pose = tuple(value + (pose[i] if relative & (1 << i) else 0)
                                 for i, value in enumerate((x, y, z, yaw, pitch)))
                    self.send(0, varint(n) + struct.pack(">dddff", *pose))
                    self.send(44)  # player loaded
        except (EOFError, OSError):
            return

    def look(self, yaw, pitch):
        self.send(32, struct.pack(">ffB", yaw, pitch, 1))

    def use(self, yaw=0, pitch=0):
        self.sequence += 1
        self.send(67, varint(0) + varint(self.sequence) + struct.pack(">ff", yaw, pitch))

    def top_face(self, x, y, z):
        # ServerboundUseItemOnPacket with main hand, face UP and centre hit.
        pos = ((x & 0x3ffffff) << 38) | ((z & 0x3ffffff) << 12) | (y & 0xfff)
        self.sequence += 1
        self.send(66, varint(0) + struct.pack(">QBfff??", pos, 1, 0.5, 1.0, 0.5, False, False)
                  + varint(self.sequence))

    def close(self):
        self.socket.shutdown(socket.SHUT_RDWR)
        self.thread.join(timeout=3)
        self.socket.close()
        self.reader.close()


def label_at(s, x, z, name, action, selected=False):
    """Check the actual rendered components against this manager's own score."""
    manager = ("@e[type=text_display,tag=whimc.barrelbot.puzzle_manager,"
               f"x={x},y=200,z={z},dx=0,dy=0,dz=0,limit=1]")
    reply = s.batch(f"scoreboard players get {manager} whimc.barrelbot.puzzle_id")
    score = re.search(r"has (\d+) \[whimc.barrelbot.puzzle_id", reply)
    if not score:
        raise RuntimeError(f"No manager ID at {x}, 200, {z}: {reply[-280:]}")
    number = score[1]
    checks = [f'if data entity {manager} text.extra[{{text:"{text}"}}]'
              for text in (name, " #" + number, action)]
    if selected:
        checks.append("if score barreltester whimc.barrelbot.puzzle_id matches " + number)
    s.check(f"button label at {x},{z} shows {name} #{number} and {action}", *checks, timeout=2)


def interactions(s):
    s.batch("kill @e[type=!player,tag=!kmc.utility,y=190,dy=40,x=0,dx=31,z=0,dz=31]",
            "fill 1 198 1 28 206 28 air", "fill 1 199 1 28 199 28 stone")
    player = Player(s.port)
    try:
        s.wait("joined the game")
        s.batch("gamemode creative barreltester", "tp barreltester 8.5 200 8.5 0 38")
        time.sleep(0.5)
        s.check("player setup and utility", "if data storage kmc:storage players[0].id",
                "if entity @e[tag=kmc.utility]")
        run = "execute as barreltester at @s run "
        for kind, x, z, tag in [
            ("puzzle_button", 8, 10, "whimc.barrelbot.puzzle_manager"),
            ("barrelbot", 7, 10, "whimc.barrelbot"),
            ("dispenser_bot", 6, 10, "whimc.dispenser_bot"),
            ("function", 9, 10, "whimc.barrelbot.function"),
            ("instructor", 10, 10, "whimc.instructor"),
        ]:
            s.batch("clear barreltester", run + f"function {BB}block/{kind}/give")
            player.top_face(x, 199, z)
            time.sleep(0.3)
            s.check("place " + kind, f"positioned {x}.5 200.5 {z}.5 if entity @e[tag={tag},distance=..0.1]")
        s.batch("clear barreltester", 'give barreltester barrel[container=[{slot:0,item:{id:"minecraft:barrier",count:1,components:{"minecraft:custom_data":{whimc:{block:{id:"barrelbot"}}}}}}]]')
        player.top_face(8, 199, 6)
        time.sleep(0.3)
        s.check("place legacy container marker",
                "positioned 8.5 200.5 6.5 if entity @e[tag=whimc.barrelbot,distance=..0.1]")
        s.batch("clear barreltester", run + f"function {BB}dev/give_dev_book")
        s.check("dev book", "if entity @a[predicate=whimc:barrelbot/holding_dev_book]")
        s.batch("item replace entity barreltester weapon.mainhand with paper[custom_name='Stride']",
                run + f"function {BB}dev/link_function_item", "data get entity barreltester SelectedItem")
        s.check("link named function", 'if items entity barreltester weapon.mainhand paper[custom_data~{barrelbot:{function_id:"Stride",instruction:"function"}}]')
        s.batch("item replace block 7 200 10 container.0 from entity barreltester weapon.mainhand",
                run + f"function {BB}instructions/move_forward/give",
                "item replace block 9 200 10 container.0 from entity barreltester hotbar.1",
                "tick freeze", manager("start_execution"), manager("step"), manager("step"))
        s.check("call function", "if block 7 200 9 barrel")
        s.batch(manager("stop_execution"), "tick unfreeze", "clear barreltester")
        player.top_face(8, 200, 10)
        time.sleep(1.6)
        s.check("button starts real-time execution", "if entity @e[tag=whimc.barrelbot.puzzle_manager.active]",
                "if block 7 200 9 barrel", 'if data block 7 200 9 components."minecraft:lock"')
        label_at(s, 8, 10, "Puzzle", "Reset")
        player.top_face(8, 200, 10)
        time.sleep(0.3)
        s.check("button resets and unlocks", "unless entity @e[tag=whimc.barrelbot.puzzle_manager.active]",
                "if block 7 200 10 barrel", 'unless data block 7 200 10 components."minecraft:lock"')
        label_at(s, 8, 10, "Puzzle", "Run")
        s.batch("loot give barreltester loot whimc:edit_wand")
        s.check("wand loot", "if entity @a[predicate=whimc:barrelbot/holding_edit_wand]")
        player.send(41, varint(7) + struct.pack(">Q", 0) + varint(0) + varint(0))  # F
        time.sleep(0.4)
        s.check("open wand menu", "if entity @a[tag=whimc.in_edit_menu]",
                "if entity @e[tag=whimc.editor_click]")
        s.batch(run + f"function {BB}dev/link_puzzle",
                run + f"function {BB}editor/edit_wand/edit_mode/pages/name_puzzle")
        player.send(24, varint(0) + varint(1) + string("Test course") + varint(0))
        time.sleep(0.4)
        s.check("name puzzle and restore hotbar", 'if data storage whimc:storage puzzle_names[{Name:"Test course"}]',
                "if entity @a[predicate=whimc:barrelbot/holding_edit_wand]",
                "unless entity @a[tag=kmc.ui.prompted]")
        label_at(s, 8, 10, "Test course", "Run", selected=True)
        s.batch(run + f"function {BB}editor/edit_wand/edit_mode/pages/close",
                "clear barreltester", run + f"function {BB}instructions/move_forward/give",
                "item replace block 10 200 10 container.0 from entity barreltester weapon.mainhand",
                "scoreboard players reset @e[tag=whimc.instructor] whimc.barrelbot.bot_id",
                "clear barreltester", run + f"function {BB}dev/lock_puzzle_items")
        bound = 'book[custom_data~{barrelbot:{puzzle_item:true,instruction:"move_forward"}}]'
        s.check("saving supplies recovers the missing Instructor ID",
                "if score @e[tag=whimc.instructor,limit=1] whimc.barrelbot.bot_id matches 1..")
        s.check("bind instructor supplies", "if items block 10 200 10 container.0 " + bound)
        # An invalid return address must not route supplies to a different class.
        owner = "@e[tag=whimc.instructor,limit=1]"
        target = "@e[tag=bbtest_duplicate,limit=1]"
        bot_id = "whimc.barrelbot.bot_id"
        send_back = run + f"function {BB}no_smuggle/return_all_items"
        s.batch("item replace entity barreltester hotbar.0 from block 10 200 10 container.0",
                "item replace block 10 200 10 container.0 with air",
                f"scoreboard players operation $original {bot_id} = {owner} {bot_id}",
                'summon item_display 11.5 200.5 10.5 {Tags:["whimc.instructor","bbtest_duplicate"]}',
                f"scoreboard players operation {target} {bot_id} = $original {bot_id}", send_back)
        s.check("duplicate Instructor IDs leave the supply with the player",
                "if items entity barreltester hotbar.0 " + bound, "unless data block 10 200 10 Items[0]")
        s.batch(f"kill {target}", f"scoreboard players set {owner} {bot_id} 0",
                'item replace entity barreltester hotbar.0 with book[custom_data={barrelbot:{puzzle_item:1b,instructor_id:0}}]',
                send_back)
        s.check("zero is never a return destination", "if items entity barreltester hotbar.0 book",
                "unless data block 10 200 10 Items[0]")
        s.batch(f"scoreboard players operation {owner} {bot_id} = $original {bot_id}",
                'data modify block 10 200 10 Items set from entity ' + owner + ' item.components."minecraft:custom_data".barrelbot.items')
        s.batch("gamemode survival barreltester",
                "item replace entity barreltester hotbar.0 from block 10 200 10 container.0",
                "item replace block 10 200 10 container.0 with air",
                "item replace entity barreltester hotbar.1 with emerald")
        time.sleep(0.3)
        s.check("detect bound item", "if entity @a[tag=whimc.in_puzzle]",
                "if items entity barreltester hotbar.0 " + bound)
        s.batch("tp barreltester 20.5 200 10.5")
        time.sleep(0.4)
        s.check("boundary returns only puzzle items", "if items block 10 200 10 container.0 " + bound,
                "if items entity barreltester hotbar.1 emerald",
                "unless items entity barreltester hotbar.0 *")
        s.batch("clear barreltester", "tp barreltester 8.5 200 8.5",
                "item replace entity barreltester weapon.offhand from block 10 200 10 container.0",
                "item replace block 10 200 10 container.0 with air")
        s.check("recognize offhand supply", "if entity @a[tag=whimc.in_puzzle]",
                "if items entity barreltester weapon.offhand " + bound, timeout=2)
        s.batch("tp barreltester 20.5 200 10.5")
        s.check("offhand supply returns once", "if items block 10 200 10 container.0 " + bound,
                "if data block 10 200 10 Items[{Slot:0b,count:1}]", "unless data block 10 200 10 Items[1]",
                "unless items entity barreltester weapon.offhand *", timeout=2)
        s.batch("gamemode creative barreltester", run + f"function {BB}dev/clone/paste_puzzle")
        s.check("clone blocks and entities", "if block 20 200 10 stone_button", "if block 19 200 10 barrel",
                "positioned 21.5 200.5 10.5 if entity @e[tag=whimc.barrelbot.function,distance=..0.1]",
                "positioned 18.5 200.5 10.5 if entity @e[tag=whimc.dispenser_bot,distance=..0.1]",
                "if items block 22 200 10 container.0 " + bound,
                "unless score $clone_paste_active whimc.dummy matches 1", timeout=6)
        s.batch("setblock 8 199 11 gold_block", run + f"function {BB}dev/propagate_changes")
        s.check("propagate to copy", "if block 20 199 11 gold_block",
                "unless score $clone_paste_active whimc.dummy matches 1", timeout=6)
        s.batch("scoreboard players set barreltester whimc.barrelbot.cascade.z 2",
                run + f"function {BB}dev/clone/paste_cascade")
        s.check("cascade clone", "if block 8 200 16 stone_button",
                "positioned 7.5 200.5 16.5 if entity @e[tag=whimc.barrelbot,distance=..0.1]",
                "unless score $clone_paste_active whimc.dummy matches 1", timeout=6)
        s.batch(run + f"function {BB}dev/link_puzzle")
        label_at(s, 20, 10, "Test course", "Run", selected=True)
        label_at(s, 8, 16, "Test course", "Run")

        from menus import menus
        from bounds import bounds
        from cloning import cloning
        from collisions import collisions
        from identity import identity
        from diagnostics import diagnostics
        from chunks import chunks
        menus(s, player)
        # The wand has now selected the original and renamed it through the book UI.
        label_at(s, 8, 10, "Pilot's course", "Run", selected=True)
        label_at(s, 20, 10, "Pilot's course", "Run")
        bounds(s, player)
        cloning(s)
        collisions(s)
        identity(s)
        diagnostics(s)
        chunks(s)
    finally:
        player.close()
