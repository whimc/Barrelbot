# Playing and teaching with Barrelbot

[Watch the trailer](https://www.youtube.com/watch?v=7PEeWMxOHKM) · [Classroom world and setup](../levels/README.md) · [Puzzle Lab solutions](../levels/teacher-guide.md)

## Solve a puzzle

| Predict | Check | Celebrate |
| :---: | :---: | :---: |
| <img src="images/art/eyes.png" width="94" alt="Barrelbot looking ahead"> | <img src="images/art/alert.png" width="94" alt="Barrelbot with a warning mark"> | <img src="images/art/happy.png" width="94" alt="Barrelbot smiling"> |
| Which way will the first arrow take the bot? | Which slot surprised you? | Can you explain why the bot reached its goal? |

1. Find the **Run** button, the bot's face and the target. The default goal is to stand on lime concrete. Check which way the bot faces before predicting its first move.
2. Take instruction items from the yellow **Instructor** box. Open the barrel and fill its slots from the top left, moving across each row. Put repeated moves in separate slots.
3. Press **Run**. Follow the cursor above the bot and compare each step with your prediction. Happy faces and green particles signal success.
4. Press the same button, now labeled **Reset**, to return the bot to its start with your program intact. Change one step and try again.

For a goal two blocks ahead and one block to the right, try this four-slot program.

| 1 · Move Forward | 2 · Move Forward | 3 · Turn Right | 4 · Move Forward |
| :---: | :---: | :---: | :---: |
| <img src="images/art/forward.png" width="52" alt=""> | <img src="images/art/forward.png" width="52" alt=""> | <img src="images/art/right.png" width="52" alt=""> | <img src="images/art/forward.png" width="52" alt=""> |

The straight arrow always means forward. A curved arrow turns the bot in place.

## Choose instructions

Read a program one slot at a time. In the example below, the bot checks for stone before it turns. The final move runs either way.

| 1 · If Block Ahead | 2 · Sample | 3 · Turn Left | 4 · End Code Block | 5 · Move Forward |
| :---: | :---: | :---: | :---: | :---: |
| <img src="images/art/if.png" width="44" alt=""> | **Stone** | <img src="images/art/left.png" width="44" alt=""> | <img src="images/art/end.png" width="44" alt=""> | <img src="images/art/forward.png" width="44" alt=""> |

| Instruction | What happens |
| --- | --- |
| Move Forward, Move Down | Move one block in that direction if the destination is clear. |
| Turn Left, Turn Right | Turn a quarter circle. |
| Climb | With a wall ahead, rise one block. Add Move Forward to get onto the ledge. |
| Grab Block | Lift a cake or jack o’lantern from directly ahead. Leave room above the bot. |
| Grab Any Block | Lift a wider range of blocks. Keep valuable builds outside the course. |
| Drop Block | Put the top carried block into the empty space ahead. |
| Place Block | Create black stained glass in the empty space ahead. |
| Mine Ice | Scan up to three blocks ahead. Each hit changes blue ice to packed ice, packed ice to ice, or lifts ordinary ice onto the bot. Reset preserves the changed ice type. |
| Death Ray | Short-circuit a bot in the beam, normally within three blocks. |
| If Block Ahead, If Block NOT Ahead | Put a sample block item in the next slot. Run the enclosed steps if the block matches, or fails to match for NOT. |
| If Statement | Run the enclosed steps once when the supplied condition holds. |
| Counter Loop | Stack two or more **Counter Loop** items in one slot for that many cycles. **A single stacked-counter item repeats forever.** Use **Counter Loop (3 cycles)** for a fixed count or customize it in the Dev Book. |
| While Loop, Infinite Loop | Repeat while a condition holds, or continuously until stopped. |
| End Code Block | Close one conditional or loop. Use one per opening instruction, innermost first. |
| Linked function item | Run a named sequence and return to the next slot. |

To adapt the example to test two blocks ahead, insert a **Move Forward** item between the test and the stone. It moves the test point, leaving the bot in place.

## Build a puzzle

Teachers with command access can get both editing tools in chat.

```mcfunction
/loot give @s loot whimc:edit_wand
/function whimc:barrelbot/dev/give_dev_book
```

Hold the **Puzzle Wand** and press the swap-hands key (default **F**). Aim at an icon to see its label and right-click to choose it. Sneak or choose **Exit Menu** to leave.

| Where to look | What you can do |
| --- | --- |
| F → Get blocks | Get a Puzzle Button, Barrelbot, dispenser bot, Function and Instructor. |
| F → Get instruction items | Pick from 19 items. The bottom row includes If and While examples that test for air ahead, a three-cycle counter and an infinite loop. |
| F → Get the Dev Book | Browse **Instructions** and **More Instructions** for all actions and editable commands. **Maintenance** offers repair and deletion commands to review before running. |
| F → Inspect linked puzzle | Check the name, unique ID, shared type, bounds, goal and bot count. |
| F → Clone tools | Preview, paste, set grid spacing or undo a new paste. See [classroom copies](#make-classroom-copies). |

![The 26.3 instruction palette with Mine Ice selected and navigation in the lower corners](images/palette.png)

### Select and size the course

1. Place a **Puzzle Button** on a solid floor or use **Dev Book → Puzzle → Create Puzzle** at your feet. Right-click the button with the wand from beyond normal block reach. **Dev Book → Puzzle → Link to Puzzle** selects the nearest button. Look for purple particles and match the name and number above the button to **Selected** above your hotbar. Copies share a name, but each has its own number.
2. Choose **Toggle Size Editor** on the button. The menu closes. Right-click one of the solid yellow corner handles, move it by looking or walking and right-click again to release. Include the floor, starting bots, functions and Instructor. Keep adjacent puzzles separate. Scan the button again and toggle off the editor. Reopen it to confirm the corners were saved.

   If a floor or ceiling covers a corner, the editor can shift its yellow handle one block into view. The outline still shows the saved bounds. Move the handle sideways to keep that height, or use **Inspect Puzzle** to check the exact coordinates.
3. Place a **Barrelbot** away from the button. Test one **Move Forward** to check its heading. At run time, the puzzle finds bots and functions inside its bounds. Use `/function whimc:barrelbot/dev/inspect_puzzle` to check the link, bounds, goal and bot counts.
4. Place an **Instructor** inside the bounds and stock it. Scan it with the wand to save its contents, or use **Puzzle → Set Puzzle Items** for all Instructors in the linked puzzle. Bound items return to their Instructor when a player leaves the area. Keep that box loaded and leave space for returns.

   If supplies stay with the player, check for missing or duplicate Instructor IDs. The pack only returns a stack when one loaded box matches its positive ID. On a backup, collect outstanding items, confirm the full inventory, then use **Set Puzzle Items**. This saves the current stock and assigns an ID to a box that lacks one. Check the return with a freshly bound item.
5. Test as a player. **Reset Puzzle** on the wand restores saved supplies and clears programs from unlocked bots and functions. Lock any preset programs first. **Puzzle → Reset All Puzzles** affects every loaded puzzle.

**Assign Puzzle Name** temporarily replaces your hotbar with books. Open one, write the name on page one and click **Done**. Sneak to cancel. Renaming a copy also renames the other puzzles of that type.

![The wand, two handles, highlighted floor and yellow outline around First Steps number 1](images/yellow-editor.png)

### Goals and obstacles

On the button, choose **Set Success Condition**. All ordinary bots must reach their targets together. Dispenser bots are excluded.

| Puzzle setting | Required block below each bot |
| --- | --- |
| Touch Green (default) | Lime concrete |
| Touch Observer | Observer |
| Defer to Barrelbots | Use **Set Success Condition** on each bot to choose lime concrete, light blue concrete (**Touch Blue**) or an observer. Unset bots default to lime. |

Lime concrete stops a bot’s program. Black concrete short-circuits it. To add a moving obstacle, program a barrel, then choose **Toggle Dispenser Mode** with the wand. Use **Lock/Unlock Bot** to protect a preset program. A lever one block above the button speeds up execution when powered and pauses it when off.

### Reusable functions

Place a **Function** box and fill it with a sequence. Rename a piece of paper *Turn around* in an anvil. Hold it and right-click the display above the box, or stand within six blocks and run `/function whimc:barrelbot/dev/link_function_item`. **Dev Book → Features → Link Function Item** copies that command. Switch to the named paper before you paste and run it. Put the glowing item in a bot’s program wherever the sequence should run. Use a distinct name for each function. Right-click the display with honeycomb or choose **Lock/Unlock Function** on the wand to protect the link and contents. Repeat to unlock.

### Custom conditions

**Dev Book → Instructions** copies configurable commands to the clipboard. Paste one into chat, edit it and run it to receive the item. Conditions use Minecraft’s `execute` tests relative to the bot. In these examples `^ ^ ^1` means one block ahead and `~ ~-1 ~` means directly below.

```mcfunction
/function whimc:barrelbot/instructions/loop/counter/give {cycles:3}
/function whimc:barrelbot/instructions/loop/while/give {condition:"if block ^ ^ ^1 air",description:"Air ahead"}
/function whimc:barrelbot/instructions/if/give {condition:"if block ~ ~-1 ~ stone",description:"Standing on stone"}
```

<details>
<summary>Legacy screenshots from 1.20 showing the clipboard workflow</summary>

The 26.3 menus and command arguments have changed. Use the examples above. The [original 1.20 guide](https://github.com/whimc/Barrelbot/blob/df395fee804706ebbddf66c79c739f5a3515d098/readme.md#course-area) also shows course layouts and function blocks.

<img src="../instruction-images/instructions-book.png" width="320" alt="Legacy Dev Book instruction page with Copy to Clipboard tooltip">
<img src="../instruction-images/condition-arguments.png" width="360" alt="Legacy chat command with condition and description arguments">

</details>

## Diagnose a puzzle

Get a fresh book with `/function whimc:barrelbot/dev/give_dev_book` after installing an update. Old books retain their original pages. Select the button with the wand or stand beside it and use **Puzzle → Link to Puzzle**. Open chat to scroll through reports and click their links.

| Dev Book action | What to check |
| --- | --- |
| **Puzzle → Inspect Puzzle** | Confirm the name, world, button coordinates, puzzle number, state and goal. The report identifies whether the exact linked button was found. A nearest-button or unconfirmed match is for diagnosis only. Reselect before editing. |
| **Clone → Puzzle Registry** | Compare loaded managers and registered locations. Look for duplicate IDs, stale entries, missing data and multiple managers on one button. The detailed scan covers the nearest 512 managers here and the first 512 records across worlds. Totals include all records. Up to five examples give coordinates. |
| **Clone → Review Updates** | Check the selected source and the candidate copies in this world. The list distinguishes explicit links and legacy matches, flags registered ID conflicts and shows whether the button chunk is loaded. The first eight appear in chat. Use the link for the full list. This step neither loads destinations nor changes blocks. |
| **Clone → Clone Status** | Read the current or most recent server-wide job, dimension, source when applicable, counts and last skipped position. Use the link for additional skips. A preview does not replace the last job. |

![Inspect Puzzle identifies First Steps number 2 as a copy of number 1 and lists both button locations](images/inspect-puzzle.png)

### Interpret the report

- **Puzzle ID** is the number of one instance. **Type** groups boards that share a name. **Explicit source** identifies the parent of a copy. A missing parent can indicate an original or an older copy. Never use a shared name alone to identify a source.
- **Loaded** means the server can currently see a manager. **Registered** means the pack remembers a location. A registered but unloaded board can still receive an update. A stale entry means a loaded location did not match its record. Inspect the site on a backup before changing IDs.
- **Duplicate number** means more than one loaded or registered manager claims an ID. A copied world can cause this even when the block coordinates match. The pack keeps both records and blocks ambiguous writes. Confirm which world and scoreboard belong together. It never renumbers existing puzzles to guess the intended relationship.
- **Storage markers** hold the puzzle settings. An older button can have extra detached markers. Inspect uses the attached marker. A linked update can leave unscored, detached metadata untouched at that exact button when it has the old matching footprint or only goal data. A separate button, scored marker or different footprint still blocks the write.
- **Bots** counts ordinary bots inside the loaded bounds. **Linked** counts those already assigned to this puzzle. New bots can be unlinked until the first run. Check the dimensions and missing IDs if the counts still differ after a run. For an incomplete chunk scan, load the area before trusting the counts. Inspection checks up to 256 chunks without forcing any to load.

## Make classroom copies

**Back up the world first.** Stop the puzzles, select the source and inspect its bounds. A paste can overwrite the whole destination, including containers. Keep the source and destination in the same dimension.

1. **Preview one copy.** Stand where its button should go. Choose **Dev Book → Clone → Preview Puzzle** or use the wand’s **Clone tools**. Step back to see the gold outline. It lasts eight seconds and leaves the blocks untouched. Check the coordinates in chat for distant areas that aren’t loaded. Return to the intended button location before choosing **Paste Puzzle**.
2. **Preview a grid.** Open **Clone → Cascade Clone**. Use the suggested chat commands to set counts and gaps along X and Z. Counts include the original, so 3 × 2 adds five copies. Negative counts reverse an axis. Choose 2 to 256 cells in all and nonnegative gaps. Choose **Preview** and then **Paste** when satisfied.
3. **Check the result.** Wait for the final count and read any skipped locations. Try the new button and compare its name and number with the source.

![A proposed copy outlined in gold to the left of its original with coordinates in chat](images/clone-preview.png)

**Space for undo.** A new paste supports up to 48 blocks along each axis and 32,768 blocks total per puzzle. Leave an equally large empty space directly above each destination and clear room for a temporary structure block and its redstone trigger. The pack uses that space to verify an in-memory snapshot, then clears it. Existing puzzle features in the destination prevent a new paste.

**Undo Last Clone** restores terrain and container contents for your latest successful single or grid paste. Use it before another successful paste, a data pack reload or a server restart. It skips running or changed copies, expired snapshots and obstructed locations. You can retry skipped locations. Check chat for any copy that could not be recorded.

### Update existing copies

1. Stop the source and copies, close the size editor and back up the world. Visit older buttons once after upgrading. The new registry archives older location lists without a world identifier. It records the dimension, coordinates, manager identity, bounds and source when it sees each button.
2. Open **Clone → Review Updates**. A newer board with the same type and no saved parent can be a legacy candidate for an older original. Check those matches before continuing. If a candidate is unexpected, stop here. The list is advisory and the pack rechecks the destination at write time.
3. Choose **Clone → Propagate Changes**. The update keeps the destination number and records the source number and entity identity. **Undo cannot reverse propagation.** A new paste cannot replace an existing puzzle. To replace a linked board, the updated area must cover the old copy completely without crossing another puzzle’s boundary.
4. Read **Clone Status**. A batch can succeed at some locations and skip others. Resolve conflicts on a backup and inspect again before retrying. If the source shrank, restore its previous extent or create a fresh copy in a clear area.

The server waits for every required chunk to be loaded on two consecutive ticks. A location times out after 600 ticks, about 30 seconds at normal speed. The pack reports the missing chunk and releases tickets it added. Existing force-loads stay in place. If undo times out, reload the area and retry before another successful paste or restart.

## Classroom privacy

The world stores puzzle names, locations, player scores and puzzle associations. Naming a puzzle also saves hotbar contents for restoration. Completion messages can show player names to other participants. Use neutral puzzle names and remove learner identifiers from screenshots, logs and world files before sharing.
