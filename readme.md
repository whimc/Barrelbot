# Barrelbot

[![Pack checks](https://github.com/whimc/Barrelbot/actions/workflows/checks.yml/badge.svg)](https://github.com/whimc/Barrelbot/actions/workflows/checks.yml)

**A visual programming puzzle game for Minecraft Java Edition 26.3.** Put instruction items into a barrel, press **Run**, and watch the bot execute the program one slot at a time. The floating cursor shows which instruction ran. Press **Reset** to return to the start, change a step and try again.

[Play and teach](docs/guide.md) · [Upgrade an existing world](#upgrade-an-existing-world) · [Test the packs](docs/testing.md) · [Build a release](RELEASE.md)

## Install the matching pair

Use both **v16** ZIPs from the same build. On the [Releases page](https://github.com/whimc/Barrelbot/releases), check for **Minecraft 26.3** before downloading. Older releases target earlier game versions. Before publication, download the **barrelbot-packs** artifact from a passing [CI run](https://github.com/whimc/Barrelbot/actions/workflows/checks.yml) and unpack the outer archive, or [build locally](RELEASE.md).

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

Open the barrel, put **Move Forward** in the first slot and press the stone button. The bot should move onto lime concrete and smile. Press **Reset** to check that the bot returns with the instruction still inside.

## What you can build

| For learners | For puzzle authors |
| --- | --- |
| Navigate, turn, climb, lift and drop blocks, mine ice and place glass. | Lay out courses, resize puzzle bounds, name puzzles and stock Instructor boxes. |
| Use block tests, conditions, counted loops, while loops and named functions. | Lock preset programs, add dispenser bots and choose common or per-bot goals. |
| Trace execution, avoid a death ray and debug one move at a time. | Save supplies, return puzzle items at boundaries, clone a course or propagate changes to copies. |

Get the **Puzzle Wand** with `/loot give @s loot whimc:edit_wand`. Hold it and press **F** for blocks and instructions, or right-click a puzzle feature to edit it. The **Dev Book** is available with `/function whimc:barrelbot/dev/give_dev_book`. The [teacher guide](docs/guide.md) covers the menus, program examples, success conditions and classroom resets.

## Upgrade an existing world

1. Stop running puzzles, close editor menus, return supplies and make a complete backup. Test on a **copy** of the world. Keep the original for rollback.
2. Replace the previous Barrelbot data and resource packs. Remove duplicate folders and ZIPs. Start the copy in 26.3, enable the matching assets, then obtain fresh copies of the wand and Dev Book. Existing books can retain old embedded commands.
3. Visit each course, link to the button and run `/function whimc:barrelbot/dev/inspect_puzzle`. Check the bounds, bot count and goal. Try a known solution and use the button to reset it.
4. Check the Instructor contents before trying a full classroom reset. The pack converts saved 1.20 Instructor items on first full reset or clone. If a previous migration lost the backup, restock the box from a known good copy and use **Puzzle → Set Puzzle Items**. A full reset clears unlocked programs.
5. Test a single clone in an empty area before propagating changes. Keep your original world until the checks pass.

**Missing faces or icons?** Confirm the 26.3 resource pack is enabled above other packs that replace the same items. Reload resources with **F3 + T**. If the barrel has no display entity at all, stand directly on top of it and run `/execute positioned ~ ~-1 ~ run function whimc:barrelbot/dev/repair_barrelbot_here` on the test copy.

## Development

The checked-in [data pack](build/barrelbot_data_pack) and [resource pack](build/barrelbot_resource_pack) are the editable 26.3 sources. The original Beet/Bolt project in `src/` is historical. Current validation and packaging use Python's standard library.

See [AGENTS.md](AGENTS.md), [contributing](CONTRIBUTING.md), [test coverage](docs/testing.md) and [release instructions](RELEASE.md). Report bugs with a small synthetic puzzle and omit player identities and private world data.

Created by Kobe Duda for WHIMC. See the [MIT license](LICENSE), [ownership guidance](LICENSING.md) and [asset credits](build/barrelbot_resource_pack/ASSET-CREDITS.txt).
