# Verifying Barrelbot on Java 26.3

## What passed for v16

The repeatable suite uses synthetic puzzles and a local protocol player. The comparison point was [df395fe](https://github.com/whimc/Barrelbot/commit/df395fee804706ebbddf66c79c739f5a3515d098), the last build before the 1.21.11 conversion.

| Check | Observed result |
| --- | --- |
| 1.20.4 on Java 21 and 26.3 on Java 25 | All 22 shared cases passed on both. The original logged `Display entityNot a string` during setup. The 26.3 pack ran without that error. |
| GitHub Actions GameTest | 35 cases on the packaged data pack, including the 22 shared cases. |
| Dedicated servers | All 196 checks passed on vanilla 26.3 and on a clean Paper 26.3-273 server with no plugins. Each run included the 35 shared GameTest cases and logged zero server errors. |
| Rendered 26.3 client | Checked [instruction icons and hover text](images/palette.png), the [wand, bot face, selected name, number and handles](images/yellow-editor.png) the [gold preview](images/clone-preview.png) and the [inspection report](images/inspect-puzzle.png) in a disposable course. |
| Direct world upgrade | Six pre-upgrade checks, then nine post-upgrade checks, including a named function and restoring an empty Instructor from old saved items. |
| Resource pack ZIP | The 26.3 client loaded and baked 72 custom models including all 70 original mappings. It selected those models and eight vanilla fallbacks in default, GUI and fixed contexts and decoded three animated faces. |

The shared tests exercise forward and vertical movement, turning, blocked moves, climbing, displays, goals, loops, branches, grabbing, dropping, glass placement, ice mining, dispenser bots, the death ray and reset. The additional GameTest cases cover empty slots, nested branches, single-item counters, moved and re-grabbed blocks, mixed goals, locked functions, independent cursors after a partial scoreboard restore, and saved supplies. [Read the assertions](../tests/gameplay.py).

The connected player sends packets for placement, button use, swapping hands, moving, looking, clicking and submitting a book. The harness also uses commands to set up fixtures, invoke tools and examine results.

| Test file | What it verifies |
| --- | --- |
| [Player](../tests/player.py) | Placement, named functions, real-time Run and Reset, Instructor supplies, offhand returns, missing or duplicate Instructor IDs, hotbar restoration, and shared names with distinct numbers. |
| [Menus](../tests/menus.py) | Opens all nine wand pages, checks all 19 instruction grants and five building items, inspects Dev Book navigation and command components, applies all puzzle and bot goals, tests locks and opens both previews. |
| [Bounds](../tests/bounds.py) | Grabs both handles, walks and turns to move them, crosses an axis, checks saved bounds under raised floors and low ceilings, and verifies that closing removes the overlay and leaves a neighbor untouched. |
| [Cloning](../tests/cloning.py) | Checks preview shapes and expiry, single and signed grid pastes, inventory restoration, protection against changed copies, partial undo and retry, and source links for new and legacy puzzles. |
| [Overlapping areas](../tests/collisions.py) | Protects adjacent footprints, undo space and detached markers. Exercises valid expansion, unsafe shrinking, historical extra markers and a changed source identity. |
| [World identity](../tests/identity.py) | Creates an Overworld and Nether button at the same coordinates with a shared number. Verifies review, rejection, exact unregister, undo retry and stale player selections. |
| [Diagnostics](../tests/diagnostics.py) | Tests selection, missing IDs, mixed goals, duplicate and stale records, and preservation of registry and player state. |
| [Unloaded chunks](../tests/chunks.py) | Pastes across four initially unloaded chunks at negative coordinates, unloads them again, then propagates and verifies both corners and the target ID. Timeout checks simulate a missing chunk and advance the counter. |

The rendered check is separate from the automated client model test. The suite does not click every Dev Book link in the GUI, verify the system clipboard or simulate a class of concurrent players. Treat a plugin-enabled server and your current course as separate rollout checks.

## Repeat the checks

Run from the repository root with Python 3.9 or newer. Start with the [packaging commands](../RELEASE.md#build-locally). Use an official 26.3 server JAR and Java 25. Set `SERVER` to its absolute path.

```sh
PACK=dist/barrelbot_data_pack_v16.zip
python3 tests/gametest.py --jar "$SERVER" --pack "$PACK"
```

The [CI workflow](../.github/workflows/checks.yml) downloads a pinned Mojang JAR, verifies the checksum and runs this command in a disposable GameTest world. GameTest hosts one batch. The runner also requires positive server confirmation of **every** case and rejects server errors.

For the dedicated-server test, set `EULA` to your existing Minecraft server `eula.txt`. The harness copies it into a temporary directory, binds to loopback on a free port, allowlists a single synthetic player and discards the world after the run. It never opens an existing world. To keep a diagnostic log, add `--log /path/to/synthetic.log`.

```sh
python3 tests/server.py --jar "$SERVER" --eula "$EULA" --pack "$PACK"
```

For an installed Prism Launcher 26.3 client, set `PRISM` to the launcher folder containing `meta/` and `libraries/`. The client test uses the installed libraries and a temporary ZIP. It does not open a game window or read accounts.

```sh
python3 scripts/check_resources.py --prism "$PRISM"
```

## Reproduce the world upgrade

Use a full clone containing the old commit. Set `CLASSIC_SERVER` to the official 1.20.4 server JAR and `JAVA21` to the Java 21 executable. Keep Java 25 on `PATH`. The test creates a 1.20.4 world, plays a known program, stops it, changes packs, and opens the saved world in 26.3. It checks the positions and program, converted item data, linked function, goal, reset and saved Instructor contents.

```sh
BASELINE=$(mktemp -d)
git archive df395fe:build/barrelbot_data_pack | tar -x -C "$BASELINE"
python3 tests/upgrade.py --classic-java "$JAVA21" --classic-jar "$CLASSIC_SERVER" \
  --classic-pack "$BASELINE" --jar "$SERVER" --pack "$PACK" --eula "$EULA"
```

To run the original 22 scenarios independently, use Java 21 on `PATH` and `python3 tests/server.py --classic --jar "$CLASSIC_SERVER" --pack "$BASELINE" --eula "$EULA"`. The strict runner reports the historical display errors separately and exits nonzero even when all gameplay assertions pass. The upgrade runner recognizes only that specific old message and only on the 1.20.4 leg.

## Before a classroom rollout

- Open a copy of a real course with the same client, server, plugins and pack ordering the class will use. Look at the bot, dispenser, Instructor, cursor, text, menu icons and animated faces. Check for missing textures and overlapping labels at your GUI scale.
- Try the [one-step puzzle](../readme.md#try-a-one-step-puzzle), then a known solution from the course. Check both button reset and a full reset on the copy.
- Have two players try adjacent copies. Check that their named functions, item returns and progress stay independent. Verify reset, restart and propagation before distributing the course.
