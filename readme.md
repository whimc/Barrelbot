# Barrelbot

[![Pack checks](https://github.com/whimc/Barrelbot/actions/workflows/checks.yml/badge.svg)](https://github.com/whimc/Barrelbot/actions/workflows/checks.yml)

**Teach programming in Minecraft Java Edition 26.3.** Put instructions into a barrel, press **Run** and watch the bot follow them one slot at a time. The floating cursor shows which instruction ran. Press **Reset** to try another solution.

<p align="center">
  <a href="https://www.youtube.com/watch?v=7PEeWMxOHKM"><img src="docs/images/art/trailer.png" width="600" alt="Watch Introducing Barrel.bot, the WHIMC trailer, on YouTube"></a>
  <br>
  <strong><a href="https://www.youtube.com/watch?v=7PEeWMxOHKM">▶ Watch the Barrelbot trailer</a></strong> · <a href="https://whimcproject.web.illinois.edu/data-collection-instruments-and-methodology/barrelbot/">WHIMC research and curriculum</a>
</p>

[Classroom world](#play-the-classroom-world) · [Try a puzzle](#try-a-one-step-puzzle) · [Build a course](#build-a-course) · [Teacher guide](docs/guide.md) · [Upgrade an existing world](#upgrade-an-existing-world) · [Test the packs](docs/testing.md) · [Build a release](RELEASE.md)

## Play the classroom world

[Download Barrelbot Classroom for Java 26.3](levels/Barrelbot-Classroom-26.3.zip?raw=true) · [Course guide](levels/README.md) · [Student cards](levels/Maryville-student-cards.pdf) · [Illustrated solutions](levels/teacher-guide.md) · [Teacher PDF](levels/Maryville-teacher-key.pdf)

Extract the outer ZIP into your Minecraft **saves** folder. Open **Barrelbot Classroom** in Singleplayer. Both v16 packs are included. Press **T** to choose a lesson in chat or use `/trigger courses` to reopen the menu.

| Maryville | Puzzle Lab |
| --- | --- |
| ![The Maryville starting board with four moves to lime.](docs/images/maryville-first.png) | ![Two check-in pads, the Scout function and supplies for the partner puzzle.](docs/images/lab-scout.png) |
| Try the 12 original lessons and IF demo, from a four-step route to three bots sharing a function. | Try eight new challenges, including three for partners. Choose **6P**, **7P** or **8P** to practice both roles alone. |

## Install the matching pair

Use both **v16** ZIPs from the same build. On the [Releases page](https://github.com/whimc/Barrelbot/releases), check for **Minecraft 26.3** before downloading. Older releases target earlier game versions. For a development build, download the **barrelbot-packs** artifact from a passing [CI run](https://github.com/whimc/Barrelbot/actions/workflows/checks.yml) and unpack the outer archive, or [build locally](RELEASE.md).

| File | Where it goes |
| --- | --- |
| `barrelbot_data_pack_v16.zip` | The world's `datapacks/` folder. On a server, open the folder containing `level.dat`, then its `datapacks/` subfolder. |
| `barrelbot_resource_pack_v16.zip` | Each player's `resourcepacks/` folder, or distribute the same ZIP through the server. |

Leave each pack zipped. Start the world, enable the resource pack under **Options → Resource Packs**, and check `/datapack list enabled` with command access. Use Java 25 for a dedicated 26.3 server. The packs run in vanilla Minecraft without a mod loader.

## Try a one-step puzzle

Use a fresh Creative world with commands enabled. Stand on a flat, solid floor with three clear blocks to the south and east. **Stay in the same spot** and run these commands one at a time. They replace one floor block and place a bot and button nearby.

```mcfunction
/setblock ~ ~-1 ~1 lime_concrete
/execute positioned ~2 ~ ~2 rotated 0 0 run function whimc:barrelbot/dev/spawn_manager
/execute positioned ~ ~ ~2 rotated 0 0 run function whimc:barrelbot/dev/spawn_bot
/function whimc:barrelbot/instructions/move_forward/give
```

Face south and step back for a view like this one. The commands create the button, bot and goal. The border and scenery in the screenshots are optional.

![A Barrelbot ready to move onto the lime goal. The stone button under the green Run label starts Puzzle 1.](docs/images/first-puzzle.png)

| 1. Program the bot | 2. Run and reset |
| --- | --- |
| ![The orange Move Forward arrow in the upper-left slot of the open barrel.](docs/images/first-slot.png) | ![The bot has moved forward and is smiling. Green particles mark success and the button now says Reset.](docs/images/first-reset.png) |
| Open the barrel. Put the orange **Move Forward** arrow in the first slot, then close it. | Press the stone button under **Run**. The bot moves onto lime concrete and smiles. Press **Reset** to return it to the start with the arrow still in the barrel. |

## Program a longer route

On a classroom course, take instructions from the yellow **Instructor** box. Fill the barrel from left to right, starting with the top row. For a goal two blocks ahead and one to the right, place one item in each of the first four slots.

| 1 · Move Forward | 2 · Move Forward | 3 · Turn Right | 4 · Move Forward |
| :---: | :---: | :---: | :---: |
| <img src="docs/images/art/forward.png" width="52" alt=""> | <img src="docs/images/art/forward.png" width="52" alt=""> | <img src="docs/images/art/right.png" width="52" alt=""> | <img src="docs/images/art/forward.png" width="52" alt=""> |

The orange arrow means **forward** in the direction the bot faces. The blue arrow turns the bot in place.

With command access, get a Puzzle Wand using `/loot give @s loot whimc:edit_wand`. Hold it and press the swap-hands key (default **F**). Choose **Get instruction items**. Point at an icon to read its name above the hotbar, then right-click to take the item.

<img src="docs/images/palette.png" width="720" alt="The wand’s 19 instructions. Mine Ice is selected in the middle row. Back and Exit occupy the two lower corners.">

- **Movement and actions** let bots turn, climb, mine ice, move blocks or fire a death ray.
- **Conditions and loops** let a bot react to the block ahead or repeat a sequence. Close each loop or condition with **End Code Block**.
- **Functions** let several bots call a named sequence. See the [instruction list](docs/guide.md#choose-instructions) and [function example](docs/guide.md#reusable-functions).

## Build a course

Use **F → Get blocks** to place a Puzzle Button, Barrelbot, Instructor, Function or dispenser bot. The **Dev Book** is available from the same menu or with `/function whimc:barrelbot/dev/give_dev_book`.

### Select and resize a puzzle

Right-click the button with the wand from beyond normal block reach. Match the name and number above the button to **Selected** above your hotbar. In this example, both say **First Steps #1**. Purple particles mark the selected button.

<img src="docs/images/yellow-editor.png" width="720" alt="The First Steps number 1 button, yellow floor highlight, outline and two large yellow corner handles.">

Choose **Toggle Size Editor**. Right-click a solid yellow corner, move it by looking or walking, then right-click again to release it. Include the floor, bots, Instructor and functions. Leave neighboring puzzles outside the outline. Scan the button again to switch the editor off.

Use **Assign Puzzle Name** and **Set Success Condition** on the button. Stock the Instructor and save the supplies with **Dev Book → Puzzle → Set Puzzle Items**. The [teacher guide](docs/guide.md#build-a-puzzle) covers item returns, locked programs, dispenser bots and per-bot goals.

### Check a puzzle before editing

Choose **Dev Book → Puzzle → Inspect Puzzle**, or hold the wand and use **F → Inspect linked puzzle**. The report shows the world, button coordinates, state, goal, bounds and contents. Here **First Steps #2** is stopped. Its source is **#1** at **12 200 8**. Both have type **1**, which is why they share a name.

<img src="docs/images/inspect-puzzle.png" width="800" alt="Two First Steps puzzles. The Dev Book report identifies copy 2, its source 1, the bounds and goal, one bot and one Instructor.">

If two worlds reuse a number, open **Clone → Puzzle Registry** to compare their locations. Investigate any missing ID, overlapping button or unexpected source before editing. [Read the troubleshooting guide](docs/guide.md#diagnose-a-puzzle).

### Preview and copy a course

Select the source, stand where the new button should go and choose **Dev Book → Clone → Preview Puzzle**. Step back to check the gold outline. The preview lasts eight seconds and leaves the terrain unchanged.

<img src="docs/images/clone-preview.png" width="720" alt="The proposed copy is outlined in gold on the left. The original First Steps puzzle is on the right. Chat shows the proposed coordinates.">

Return to the intended button location and choose **Paste Puzzle**. **Cascade Clone** lays out a grid for a class. Each copy gets its own number. **Undo Last Clone** can restore the most recent new paste before another successful paste, reload or restart. To update existing copies, select the original and open **Clone → Review Updates**. Check the candidate numbers and coordinates. **Propagate Changes** overwrites matching copies and cannot be undone. **Clone Status** shows the progress or final counts and why a location was skipped. [Check the space requirements and backup steps](docs/guide.md#make-classroom-copies) first.

## Upgrade an existing world

<img align="right" src="docs/images/art/alert.png" width="90" alt="Barrelbot with a warning mark">

1. Stop running puzzles, close editor menus, return supplies and make a complete backup. Test on a **copy** of the world. Keep the original for rollback. On a multiworld server, preserve the main world’s saved data, including `data/scoreboard.dat` and `data/command_storage_whimc.dat` in 1.20.4. A course folder alone can lack the puzzle IDs and names.
2. Replace the previous Barrelbot data and resource packs. Remove duplicate folders and ZIPs. Start the copy in 26.3, enable the matching assets, then obtain fresh copies of the wand and Dev Book. Existing books can retain old embedded commands.
3. Visit each course, link to the button and run `/function whimc:barrelbot/dev/inspect_puzzle`. Check the bounds, bot count and goal. Confirm that both the puzzle ID and type ID are positive before updating linked copies. Try a known solution and use the button to reset it.
4. Check the Instructor contents before trying a full classroom reset. The pack converts saved 1.20 Instructor items on first full reset or clone. If a previous migration lost the backup, restock the box from a known good copy and use **Puzzle → Set Puzzle Items**. A full reset clears unlocked programs. Starting a bot with a missing ID assigns it a new cursor ID. Saving supplies replaces missing Instructor IDs. Neither operation rebuilds missing puzzle links.
5. Test [preview, paste and undo](docs/guide.md#make-classroom-copies) in an empty area before propagating changes. Propagation overwrites linked copies and cannot be undone. Keep your original world until the checks pass.

**Missing faces or icons?** Confirm the 26.3 resource pack is enabled above other packs that replace the same items. Reload resources with **F3 + T**. If the barrel has no display entity at all, stand directly on top of it and run `/execute positioned ~ ~-1 ~ run function whimc:barrelbot/dev/repair_barrelbot_here` on the test copy.

## Development

The checked-in [data pack](build/barrelbot_data_pack) and [resource pack](build/barrelbot_resource_pack) are the editable 26.3 sources. The original Beet/Bolt project in `src/` is historical. Current validation and packaging use Python's standard library.

See [AGENTS.md](AGENTS.md), [contributing](CONTRIBUTING.md), [test coverage](docs/testing.md) and [release instructions](RELEASE.md). Report bugs with a small synthetic puzzle and omit player identities and private world data.

Created by Kobe Duda for WHIMC. See the [WHIMC illustrations and trailer credits](docs/images/art/README.md), [MIT license](LICENSE), [ownership guidance](LICENSING.md) and [asset credits](build/barrelbot_resource_pack/ASSET-CREDITS.txt).
