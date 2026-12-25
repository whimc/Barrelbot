# Puzzle Lab teacher guide and solutions

[Print the illustrated key](Maryville-teacher-key.pdf) · [Hand out the student cards](Maryville-student-cards.pdf) · [Open the classroom setup guide](README.md) · [Download the world](Barrelbot-Classroom-26.3.zip?raw=true)

<img align="right" src="../docs/images/art/burst.png" width="140" alt="A smiling Barrelbot inside a yellow comic burst">

The eight activities are built into **Barrelbot Classroom** for Minecraft Java 26.3. Give students the cards and keep this key for yourself. Ask them to trace a route with a finger before pressing **Run**. Expand a solution below when they are ready to compare programs.

Use `/trigger courses set 3` for the Lab menu. For a direct jump, use the travel number from the table. For example, `/trigger courses set 31` opens The Mixed-Up Mail.

<br clear="right">

| Card | Skill | Travel | Estimated time |
| --- | --- | --- | --- |
| [1. The Mixed-Up Mail](#1-the-mixed-up-mail) | Sequencing and debugging | 31 | 4-6 min |
| [2. Orchard Steps](#2-orchard-steps) | Counted loops | 32 | 5-8 min |
| [3. Foggy Fork](#3-foggy-fork) | Conditionals | 33 (3A) and 34 (3B) | 6-9 min |
| [4. Stone Lookout](#4-stone-lookout) | A condition inside a loop | 35 | 7-10 min |
| [5. Ice Tunnel](#5-ice-tunnel) | Nested loops and changing state | 36 | 7-10 min |
| [6. Rush Hour](#6-rush-hour) | Timing and collisions | 37 · solo 40 | 6-9 min |
| [7. Trade Tools](#7-trade-tools) | Dependencies and teamwork | 38 · solo 41 | 8-12 min |
| [8. One Brain, Two Bots](#8-one-brain-two-bots) | Shared functions | 39 · solo 42 | 10-15 min |

## Reading the boards

<img src="../docs/images/lab/station.jpg" alt="The paired Scout station. The purple function box sits on the left. Two pads and locked check-in bots flank Run. The yellow Instructor is on the right." width="700">

- **North is up** in the pictures. The arrow on each barrel shows its starting direction. Left and right are relative to that arrow. Stay on white and finish on lime.
- **Start at the top left** of the barrel and read across. Each arrow between words in a solution separates two slots. The orange straight arrow means Move Forward in the direction the bot faces. The curved arrows turn it left or right in place.
- **Loop 3** means three Counter Loop items in one slot. A single counter runs forever. End means End Code Block. Each End closes the nearest open IF or loop.
- **IF** means If Block Ahead. Place the sample block in the very next slot. It checks at barrel height.
- On 6, 7 and 8, **stand on blue and orange** before pressing Run. Hold still until both check-in bots move. If either stays behind, press Reset and retry. All four bots must reach lime. For solo practice, choose 6P, 7P or 8P.
- **Reset** brings the bots back and keeps the program. On 5, 7 and 7P, replace mined ice with **Blue Ice** after Reset to restore the three-hit challenge. Keep a fresh copy of the world for a whole-class restart.

### Match the icons to the slots

| Forward | Left | Right | Loop | IF | End |
| :---: | :---: | :---: | :---: | :---: | :---: |
| <img src="../docs/images/art/forward.png" width="44" alt=""> | <img src="../docs/images/art/left.png" width="44" alt=""> | <img src="../docs/images/art/right.png" width="44" alt=""> | <img src="../docs/images/art/loop.png" width="44" alt=""> | <img src="../docs/images/art/if.png" width="44" alt=""> | <img src="../docs/images/art/end.png" width="44" alt=""> |
| Move Forward | Turn Left | Turn Right | Counter Loop | If Block Ahead | End Code Block |

## 1. The Mixed-Up Mail

**Sequencing and debugging** · Travel 31

<img src="../docs/images/lab/mail.jpg" alt="A northbound barrel, two bends and a lime goal at the top right." width="540">

The barrel already has seven instructions. Which single turn would you swap? Predict the slot before pressing Run.

**Hint**

Point a pencil the way the bot faces after slot 5. Which side is the lime tile on?

<details>
<summary>Show the solution and teaching notes</summary>

Start with Forward, Forward, Right, Forward, Forward, Right, Forward. Use the spare Turn Left at the top of the yellow box.

| Program | Slots from left to right |
| --- | --- |
| **Barrel** | Forward → Forward → Right → Forward → Forward → Left → Forward |

Change slot 6 from Right to Left. After the fifth instruction the bot faces east. Its left is north, toward lime. The last Forward takes it to lime.

**If students get stuck**

If the bot goes off course at the first bend, keep the Right in slot 3. The bottom row of the supply box holds spare starter pieces.

**What would change if the path were reflected left to right?**

Swap both turns. The five Forward instructions stay in the same slots.

</details>

## 2. Orchard Steps

**Counted loops** · Travel 32

<img src="../docs/images/lab/orchard.jpg" alt="The white path repeats three stair shapes from bottom left to top right." width="540">

Fit the whole route into eight slots. Where does one repeat end, and which step happens just once?

**Hint**

Mark the spot where the bot has moved two squares up, one across and is facing up again.

<details>
<summary>Show the solution and teaching notes</summary>

Keep three Counter Loop items together in slot 1. The last Forward belongs outside the loop.

| Program | Slots from left to right |
| --- | --- |
| **Barrel** | Loop 3 → Forward → Forward → Right → Forward → Left → End → Forward |

Each pass travels north twice, turns right, moves east once and turns left. The bot faces north again. Three passes cover nine squares. The final Forward reaches lime.

**If students get stuck**

If it misses the last square, check the order of slots 7 and 8. End must come before the extra Forward or the bot repeats that step too.

**What if you added a fourth identical bend before the last square?**

Change only the stack in slot 1 from three to four. Keep the last Forward in slot 8.

</details>

## 3. Foggy Fork

**Conditionals** · Travel 33 (3A) and 34 (3B)

| 3A · Clear | 3B · Stone |
| --- | --- |
| ![3A. The route continues straight ahead to lime.](../docs/images/lab/fork-clear.jpg) | ![3B. A stone block at the fork sends the route to the right.](../docs/images/lab/fork-stone.jpg) |

Write a single program that works on both boards. At which square can the bot first tell them apart?

**Hint**

The sensor checks the space directly ahead at barrel height. What does it see from the start on each board?

<details>
<summary>Show the solution and teaching notes</summary>

Try 3A first. Copy the same seven slots into 3B using its supplies. Stone is a sample in slot 3, directly after If Block Ahead.

| Program | Slots from left to right |
| --- | --- |
| **Barrel** | Forward → IF → Stone → Right → End → Forward → Forward |

Move once to the fork. On 3A the bot sees air, skips the turn and moves north twice. On 3B it sees stone, turns right and moves east twice. Both branches use slots 6 and 7.

**If students get stuck**

If the bot goes straight on both boards, check slot 1. Testing from the start sees air on both routes. Move to the fork first.

**What happens if the last two Forward items go inside the IF?**

The clear route fails. Without stone, the bot skips the turn and both moves.

</details>

## 4. Stone Lookout

**A condition inside a loop** · Travel 35

<img src="../docs/images/lab/lookout.jpg" alt="Two stone blocks guard the bends of a path going up, across and down to lime." width="540">

There is only one Forward item. How many times must the bot check for stone? How many times should it turn?

**Hint**

The turn is optional. The move happens every time. Which End closes just the IF?

<details>
<summary>Show the solution and teaching notes</summary>

Keep all eight counters in slot 1. Slot 5 closes the IF. Slot 7 closes the outer loop.

| Program | Slots from left to right |
| --- | --- |
| **Barrel** | Loop 8 → IF → Stone → Right → End → Forward → End |

Eight checks produce two turns. The bot moves three squares north, three east and two south. Slot 6 is outside the IF and inside the loop, so the bot advances on every pass.

**If students get stuck**

If the bot stays at the start, find the first End. With Forward inside the IF, the first check sees air and skips the move every time.

**Why would a loop of seven leave the bot one square short?**

The turns happen within two of the eight passes. Every pass still advances just one square.

</details>

## 5. Ice Tunnel

**Nested loops and changing state** · Travel 36

<img src="../docs/images/lab/ice.jpg" alt="An eastbound barrel faces three blue ice blocks in a row with lime at the far end." width="540">

With one Mine Ice item, clear three blocks and reach lime. What repeats for one block? What repeats for the whole tunnel?

**Hint**

Count hits and moves separately. Point to the slot where the bot first leaves its starting square.

<details>
<summary>Show the solution and teaching notes</summary>

Use two stacks of three Counter Loops in adjacent slots. Leave the space above the bot clear for the ice it lifts.

| Program | Slots from left to right |
| --- | --- |
| **Barrel** | Loop 3 → Loop 3 → Mine Ice → End → Forward → End → Forward |

The inner loop changes blue ice to packed ice, then ordinary ice, then lifts it. The outer loop advances once per cleared block. Nine hits and three moves clear the tunnel. A fourth move reaches lime.

**If students get stuck**

If the bot stops early, check that the stacks are separate and the first End comes before Forward. After Reset, replace all three ice blocks with Blue Ice for the next group.

**If all three blocks started as packed ice, which loop would change?**

Reduce the inner stack in slot 2 to two. The outer stack still counts three blocks.

</details>

## 6. Rush Hour

**Timing and collisions** · Travel 37 · solo 40

<img src="../docs/images/lab/rush-hour.jpg" alt="Bot A starts left of the crossing facing east. Bot B starts at the bottom facing north." width="540">

Both bots start together. Which one will use the center first? Give each partner a bot and agree on a schedule.

**Hint**

Two opposite turns take two beats. Where is the bot after those turns? Which way does it face?

<details>
<summary>Show the solution and teaching notes</summary>

A starts on the left and travels east. B starts below and travels north. Use four Forward items per barrel and give both turns to B.

| Program | Slots from left to right |
| --- | --- |
| **Bot A** | Forward → Forward → Forward → Forward |
| **Bot B** | Left → Right → Forward → Forward → Forward → Forward |

A enters the center on beat 2 and leaves on beat 3. B turns in place on beats 1 and 2, faces north again and enters the center on beat 4.

**If students get stuck**

If both try to enter on beat 2, one bot uses up a move without advancing. Keep the two turns together at the start of one program.

**How could B cross first without adding an item?**

Move the Left and Right pair to the start of A’s program. B now enters on beat 2 and A enters on beat 4.

</details>

## 7. Trade Tools

**Dependencies and teamwork** · Travel 38 · solo 41

<img src="../docs/images/lab/trade-tools.jpg" alt="Bot A faces the lantern from the lower left. Bot B faces the blue ice from the upper right. The goals are in opposite lanes." width="540">

Which obstacle can each bot remove for its partner? Predict when each lane will be clear.

**Hint**

Start by looking across the lanes. Each bot needs to finish using its tool before turning.

<details>
<summary>Show the solution and teaching notes</summary>

A faces east toward the jack o’lantern. B faces west toward blue ice. Use Grab Block for A and three separate Mine Ice slots for B.

| Program | Slots from left to right |
| --- | --- |
| **Bot A** | Grab Block → Left → Forward → Forward → Forward |
| **Bot B** | Mine Ice → Mine Ice → Mine Ice → Left → Forward → Forward → Forward |

A lifts the lantern on beat 1 and turns north. B mines on beats 1 to 3. A enters the cleared ice square on beat 4 as B turns south. B can now pass where the lantern stood.

**If students get stuck**

If A is blocked, check B’s first three slots. If B is blocked, check A’s Grab Block. After Reset, replace the icy square with Blue Ice for a fresh run.

**Why do both partners turn left if they need to travel in opposite directions?**

They start facing opposite ways. A turns from east to north. B turns from west to south.

</details>

## 8. One Brain, Two Bots

**Shared functions** · Travel 39 · solo 42

<img src="../docs/images/lab/scout.jpg" alt="Two mirrored tracks with stone and oak signals. The left bot starts at the lower left and the right bot at the lower right." width="540">

Both barrels call the same function. Can the team write one rule for stone and another for oak that work on both routes?

**Hint**

Follow the left bot with one finger and the right bot with another. At each bend, name the material ahead.

<details>
<summary>Show the solution and teaching notes</summary>

Edit the purple Scout box on the left. Both locked barrels already contain Loop 5, Scout, End. Each calls the same nine slots five times.

| Program | Slots from left to right |
| --- | --- |
| **Scout** | IF → Stone → Right → End → IF → Oak Planks → Left → End → Forward |

Stone means turn right. Oak planks mean turn left. A turns right then left. B turns left then right. Both IFs close before slot 9, so each call moves the bot exactly one square.

**If students get stuck**

If one route fails, check the samples. Slot 2 needs Stone and slot 6 needs Oak Planks. If a bot never moves on open road, put Forward after both Ends.

**How far would each bot move if the first call saw neither material?**

One square. Both IFs skip their turns, but slot 9 still runs. Ask partners to draw a third route using that rule.

</details>

## Building another copy

<img align="right" src="../docs/images/art/happy.png" width="84" alt="Barrelbot smiling">

The downloadable world already contains the check-in bots and Scout. For a custom classroom, see the [teacher key](Maryville-teacher-key.pdf) for the check-in layout, the [setup commands](Maryville-commands.txt) for the pad sensors and the [editor guide](../docs/guide.md) for bounds, supplies and copies. The [puzzle definitions](lab.py) include each grid and a tested solution.
