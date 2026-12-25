# Rebuilding Maryville

The [classroom world](../README.md) contains one station for each of the 12 numbered Maryville lessons and the separate IF demonstration. These templates describe the activities from the 1.20.4 classroom. The lesson titles and hints on the back walls are new.

## How the files fit together

- [geometry.json](geometry.json) holds 241 ordered fills. The origin is the Run button. East increases X, south increases Z and the floor is at Y = −1. Each `bounds` array gives minimum X, Y, Z followed by maximum X, Y, Z, inclusive. A row in `blocks` adds the block state as its seventh value. Apply rows in order.
- [kits.json](kits.json) holds the goals, relative bot positions, directions, locks, starting programs, Instructor inventories and the shared function. Slots start at zero. Leave gaps in the dispenser programs as written. Empty slots affect the timing of the beams.
- [maryville.py](../maryville.py) places the button, bots and supplies after the floor. It uses the v16 item templates and creates fresh IDs, names, bounds and item bindings. [maryville_checks.py](../maryville_checks.py) contains example programs and checks the available stock on a disposable copy.

## What changed

The reconstruction compared the layouts across classroom copies and checked all 3,764 floor positions. The 12 Instructor slots receive new boxes after the floor is built. Saved supply lists restore the starting inventory for lessons 4 and 11. The build omits student programs, duplicate stations, buried signal circuits and server-specific wiring.

| Station | Adaptation |
| --- | --- |
| 5 and IF demo | The four-by-four stairwell is covered. The demonstration has its own above-ground station and no finish tile. Press Reset after observing the IF. |
| 7 and 11 | The original air check was malformed. The replacement uses `if block ^ ^ ^1 air` to test one block in front of the bot. |
| 8 | The ladder is omitted and the safety floor sits one block higher, inside the puzzle bounds. All 15 open rows remain. A bot can move over air, so ask students to leave a glass rail if you want to assess Place Block. |
| 9 and 10 | Four locked dispensers retain their timed programs. The targets use the current pack's goal checks. |
| 12 | Each bot starts with one cake call. The Instructor supplies four more so the three lanes can make two, two and three calls to the same function. |

The templates use relative coordinates and a small set of puzzle instructions. They contain no original entity IDs, player files or copied scoreboard entries. Keep future classroom examples free of learner information.
