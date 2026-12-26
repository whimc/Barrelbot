# Barrelbot Classroom

<p align="center"><img src="../docs/images/art/banner.png" width="640" alt="A smiling Barrelbot on WHIMC’s red comic banner"></p>

[Download the classroom world](Barrelbot-Classroom-26.3.zip?raw=true) · [Student cards](Maryville-student-cards.pdf) · [Illustrated solutions](teacher-guide.md) · [Teacher PDF](Maryville-teacher-key.pdf)

**Minecraft Java 26.3** · 25 playable stations · Barrelbot v16 included

Start with four arrows in Maryville, then try a shared program that steers two bots down different paths. The world includes one copy of each of the 12 Maryville lessons, a working IF demonstration and 12 Puzzle Lab stations. The Lab has eight challenges, with two versions of Foggy Fork and solo practice copies of all three partner puzzles.

[Watch the WHIMC trailer](https://www.youtube.com/watch?v=7PEeWMxOHKM) for a quick introduction.

## Play in singleplayer

1. Extract the outer ZIP. Move **Barrelbot Classroom** to the `saves` folder in your Minecraft instance. Check that `saves/Barrelbot Classroom/level.dat` exists. Leave the three inner ZIPs closed.
2. Launch **Java Edition 26.3** and open **Barrelbot Classroom** in Singleplayer. You start in Creative with commands enabled. The world loads its own textures. Look for eyes on the barrel.
3. At **M1 First steps**, open the yellow box in the floor in front of the stone button. Take the four arrows. Open the barrel and place one arrow in each of the first four slots.
4. Press the stone button under **Run**. When the bot reaches lime, press **Reset** to bring it back with your program still inside.
5. Press **T** and click **Maryville** or **Puzzle Lab** in chat. Type `/trigger courses` to reopen the menu. A destination takes you to the button and selects that puzzle. The cyan number identifies the individual button. The lesson number is part of its name.

![Maryville 1 with its yellow supply box in the floor, stone Run button, four-step path and lime goal.](../docs/images/maryville-first.png)

## Pick a lesson

Open **Maryville** with `/trigger courses set 2` or **Puzzle Lab** with `/trigger courses set 3`. To jump straight to a station, use the number in the last column. For example, `/trigger courses set 37` goes to Rush Hour and `/trigger courses set 40` opens its solo practice copy.

### Maryville

| Lesson | What to try | Travel |
| --- | --- | --- |
| 1 · First steps | Make four moves from left to right. | 11 |
| 2 · Turns | Count forward steps separately from turns. | 12 |
| 3 · Zigzags | Find the repeating shape and reach the observer. | 13 |
| 4 · Build a loop | Build a flat route for a classmate to solve with a loop. | 14 |
| IF demo | Run the prepared bot. Predict what happens at the edge of the white strip. Reset to stop it. | 15 |
| 5 · Gold signals | Let the floor color decide when to turn. | 16 |
| 6 · Spiral | Follow a changing path to the observer with a single rule. | 17 |
| 7 · Design a decision | Build a path that needs both a loop and a condition. Swap with a partner. | 18 |
| 8 · Bridge the gap | Cross 15 open rows. Can you leave a glass rail beside the route? | 19 |
| 9 · Laser crossing | Watch the rotating laser and plan a safe crossing. | 20 |
| 10 · Laser maze | Use timing to pass three lasers and reach the observer. | 21 |
| 11 · Build a challenge | Draw a course on the black field. Test a friend's solution. | 22 |
| 12 · Three routes | Edit the cake function once. Call it at different points along three paths. | 23 |

![Maryville 10 with three locked dispensers, an editable barrel and the route to the observer.](../docs/images/maryville-lasers.png)

### Puzzle Lab

Print the [eight student cards](Maryville-student-cards.pdf) before class. The [teacher guide](teacher-guide.md) shows each board and lets you reveal solutions one at a time. The [printable key](Maryville-teacher-key.pdf) shows the instruction icons and numbered slots on one page per challenge. The [check-in commands](Maryville-commands.txt) are only for teachers building their own copies.

| Card | Challenge | Travel |
| --- | --- | --- |
| 1 · The Mixed-Up Mail | Predict the wrong turn in a seven-slot program. Swap just that turn. | 31 |
| 2 · Orchard Steps | Compress three matching bends into eight slots. | 32 |
| 3A and 3B · Foggy Fork | Use the same program on a clear path and a path blocked by stone. | 33, 34 |
| 4 · Stone Lookout | Put a condition inside a loop. You have one Forward instruction. | 35 |
| 5 · Ice Tunnel | Nest two loops to clear three blocks of blue ice. | 36 |
| 6 · Rush Hour | Decide which bot should cross the intersection first. | 37 · solo 40 |
| 7 · Trade Tools | Each bot has the tool the other lane needs. | 38 · solo 41 |
| 8 · One Brain, Two Bots | Program the purple Scout box so two locked bots can follow different routes. | 39 · solo 42 |

![One Brain, Two Bots with Scout on the left, two colored pads beside Run and the yellow supplies on the right.](../docs/images/lab-scout.png)

**For two players**, work on the same board. Stand on the blue and orange pads, one player per pad, before pressing **Run**. Stay there while the two check-in bots move. Both check-in bots and both route bots must reach their goals. The stations marked **6P**, **7P** and **8P** let one person test both routes without the check-in bots.

**Between groups**, press Reset and check the ice on 5, 7 and 7P. Mined blocks keep their current ice type. Replace them with Blue Ice to restore the three-hit challenge.

## Host a class

- Keep the original ZIP for a clean start. Programs and changes to the terrain persist across visits. Each station is shared by everyone in the same world.
- Start a separate Java 26.3 server with Java 25. With the server stopped, put the extracted folder beside `server.properties` and set `level-name=Barrelbot Classroom`. Use `gamemode=creative` for the design activities. Set `spawn-protection=0` on the classroom server so students can use the first board.
- For multiplayer, distribute the world's `resourcepacks/resources.zip` as the server resource pack or have each player enable it in **Options → Resource Packs**. The automatic world pack applies in singleplayer. If the bot looks like a plain barrel, check the pack on that client.
- Students can use the course menu without operator access. Use the [teacher guide](../docs/guide.md) for the wand, supplies, extra copies and diagnostics. For a clean set of programs and terrain, extract the ZIP again under a new folder name.

## What the download contains

The classroom is a new flat world. The Maryville [layouts and supply lists](maryville/README.md) preserve the teaching activities, including the laser programs and shared function. The rebuild leaves out the original campus scenery, duplicate classrooms, saved attempts and player records. The [Lab source](lab.py) defines the grids, supplies and paired stations. The [travel pack](menu.py) supplies the chat menu and hints.

## Rebuild and test

From the repository root, use Python 3.9 or newer, Java 25, the vanilla 26.3 server JAR and your existing accepted server EULA file.

```sh
python3 levels/classroom.py --jar /path/to/server.jar --eula /path/to/eula.txt
python3 levels/classroom.py --check
```

The builder starts a fresh loopback server, generates the world and saves only the files on its export list. It reopens the ZIP in a temporary directory, adds test functions there and connects two synthetic players. It replaces the published ZIP only after the checks pass. Each rebuild creates fresh entity IDs. The archive comment records a digest of the layout and supply commands.

The [playtest](playtest.py) visits all 25 stations. It runs [nine Maryville solutions](maryville_checks.py), observes the IF demo and checks the blank boards and supplies for the three design challenges. It solves all 12 Lab stations and verifies that an empty partner pad blocks each paired challenge. The tests advance the actual puzzle manager directly. They do not simulate students dragging each item in the inventory.

The `--check` command runs offline in CI. It verifies the archive file list, level metadata, pack integrity, layout digest and current travel menu. See [pack testing](../docs/testing.md) for the separate button, editor and cloning checks.
