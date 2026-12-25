"""Build the Puzzle Lab in a cleared, loaded site. The installer owns access and travel."""
from __future__ import annotations

import json
from typing import NamedTuple

if __package__:
    from . import items
else:
    import items


class Lesson(NamedTuple):
    title: str
    challenge: str
    directions: str
    hint: str
    grid: tuple[str, ...]
    headings: str
    programs: tuple[str, ...]
    step_limit: int


# Read rows from north to south. A and B are starts, o is road, G is a goal and . is a hazard.
# The remaining letters identify obstacles. Headings and solution programs follow A, B order.
MAIL = Lesson(
    "The Mixed-Up Mail", "Find one wrong turn.",
    "Swap just one turn in the barrel.\nPredict its slot before Run.",
    "Use the top Left in the yellow box. The bottom row is spare stock.",
    ("..G", "ooo", "o..", "A.."), "N", ("F F R F F L F",), 11,
)
ORCHARD = Lesson(
    "Orchard Steps", "Find the repeat.",
    "Three matching bends.\nUse eight slots at most.",
    "Keep the stack of three counters in one slot. One End closes the loop.",
    ("...G", "..oo", "..o.", ".oo.", ".o..", "oo..", "o...", "A..."), "N", ("3 F F R F L E F",), 24,
)
CLEAR = Lesson(
    "Foggy Fork / Clear", "Write one program.",
    "Try the clear fork first.\nKeep your code for 3B.",
    "Use the same instructions in 3B. Put the stone sample after If Block Ahead.",
    ("G..", "o..", "oo.", "A.."), "N", ("F ? S R E F F",), 10,
)
STONE = Lesson(
    "Foggy Fork / Stone", "Same code, new road.",
    "Copy your 3A program.\nNow a stone blocks the lane.",
    "The bot checks the next block at its own height. Compare the route with 3A.",
    ("...", "S..", "ooG", "A.."), "N", CLEAR.programs, 10,
)
LOOKOUT = Lesson(
    "Stone Lookout", "Check before moving.",
    "One Forward item. Two walls.\nHow many times should it turn?",
    "You have two Ends. One closes the IF and one closes the loop.",
    ("S....", "ooooS", "o..o.", "o..G.", "A...."), "N", ("8 ? S R E F E",), 35,
)
ICE = Lesson(
    "Ice Tunnel", "Clear all three blocks.",
    "Blue ice needs three hits.\nNest two loops to get through.",
    "Use two separate stacks of three counters. Leave space above the bot for ice.",
    ("AIIIG",), "E", ("3 3 M E F E F",), 20,
)
RUSH = Lesson(
    "Rush Hour", "Share the crossing.",
    "A goes east. B goes north.\nOnly one cart fits in the middle.",
    "Split the yellow box by rows. Decide who goes first. Both barrels start together.",
    ("..G..", "..o..", "AoooG", "..o..", "..B.."), "EN", ("F F F F", "L R F F F F"), 10,
)
TOOLS = Lesson(
    "Trade Tools", "Open each other's lanes.",
    "A lifts the lantern. B mines ice.\nBoth need the other lane clear.",
    "Take one row each. A faces east and B faces west. Clear the obstacles before turning.",
    (".G..", ".IB.", ".oo.", ".AJ.", "..G."), "EW", ("H L F F F", "M M M L F F F"), 13,
)
SCOUT = Lesson(
    "One Brain, Two Bots", "Write Scout together.",
    "Both bots call Scout five times.\nUse stone and oak as clues.",
    "Program the purple Scout box on the left. The two locked barrels already call it five times.",
    ("..G....G..", "S.o....o.W", "oooW..Sooo", "A........B"), "NN", ("5 C E", "5 C E"), 38,
)
STARTER = "F F R F F R F"
SCOUT_PROGRAM = "? S R E ? W L E F"
OBSTACLES = {"I": "blue_ice", "S": "stone", "J": "jack_o_lantern", "W": "oak_planks"}
YAW = {"N": 0, "E": 90, "S": 180, "W": -90}


class Station(NamedTuple):
    slug: str
    x: int
    z: int
    lesson: Lesson

    @property
    def pair(self):
        return len(self.lesson.headings) == 2 and not self.slug.endswith("p")

    @property
    def label(self):
        return f"{self.slug.upper()} {self.lesson.title}"

    @property
    def hint(self):
        if self.pair:
            return "Stand on the blue and orange pads before Run. " + self.lesson.hint
        if self.slug.endswith("p"):
            return "Practice solo. Program both routes here. " + self.lesson.hint
        return self.lesson.hint

    @property
    def bounds(self):
        return dict(min_x=self.x - 10, min_y=3, min_z=self.z - 14,
                    max_x=self.x + 10, max_y=10, max_z=self.z + 5)

    def tiles(self):
        """Keep the last row five blocks north of the button."""
        grid = self.lesson.grid
        left = self.x - len(grid[0]) // 2
        back = self.z - 4 - len(grid)
        for z, row in enumerate(grid, back):
            for x, tile in enumerate(row, left):
                yield x, z, tile

    def goals(self):
        for x, z, tile in self.tiles():
            if tile == "G":
                yield x, z
        if self.pair:
            yield self.x - 1, self.z - 2
            yield self.x + 1, self.z - 2


# Button coordinates follow the solo route, then pairs and their matching practice stations.
_PLOTS = [
    Station("1", 2278, 2330, MAIL), Station("2", 2304, 2330, ORCHARD), Station("3a", 2330, 2330, CLEAR),
    Station("3b", 2330, 2304, STONE), Station("4", 2304, 2304, LOOKOUT), Station("5", 2278, 2304, ICE),
    Station("6", 2278, 2278, RUSH), Station("7", 2304, 2278, TOOLS), Station("8", 2330, 2278, SCOUT),
    Station("6p", 2278, 2252, RUSH), Station("7p", 2304, 2252, TOOLS), Station("8p", 2330, 2252, SCOUT),
]
STATIONS = [(p.slug, p.lesson.title, p.x, p.z, p.hint) for p in _PLOTS]


def text_component(value, color="white", bold=False):
    return {"text": value, "color": color, "bold": bold}


def panel(x, y, z, text, scale, width=200, background=0, yaw=0):
    entity = dict(Tags=["barrelcourse.lab_panel"], text=text, line_width=width, alignment="center",
                  billboard="fixed", shadow=False, background=background, brightness={"sky": 15, "block": 15})
    fields = json.dumps(entity, separators=(",", ":"))[:-1]
    fields += f",Rotation:[{float(yaw)}f,0.0f]"
    fields += (f",view_range:0.46f,transformation:{{scale:[{scale}f,{scale}f,{scale}f],"
               "translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}")
    return f"summon text_display {x} {y} {z} {fields}"


def _garden(plot):
    """Build one courtyard relative to the Run button, facing the entrance to the south."""
    x, z = plot.x, plot.z
    if plot.pair:
        mode, color, trim, cloth = "TWO PLAYERS", "#8BD9FF", "blue_concrete", "light_blue"
        detail = "One player on each pad"
    elif plot.slug.endswith("p"):
        mode, color, trim, cloth = "PRACTICE", "#FFCA69", "waxed_cut_copper", "orange"
        detail = "Test both routes alone"
    else:
        mode, color, trim, cloth = "SOLO", "#69F9C9", "oxidized_cut_copper", "cyan"
        detail = "Take the yellow box items"

    def block(dx, y, dz, material):
        return f"setblock {x + dx} {y} {z + dz} {material}"

    def fill(x1, y1, z1, x2, y2, z2, material):
        return f"fill {x + x1} {y1} {z + z1} {x + x2} {y2} {z + z2} {material}"

    yield fill(-11, 3, -16, 11, 3, 5, "smooth_sandstone")
    yield fill(-10, 3, -15, 10, 3, 4, "grass_block")
    yield fill(-9, 3, -14, 9, 3, 3, "moss_block")
    yield fill(-8, 3, -3, 8, 3, 2, "birch_planks")
    yield fill(-2, 3, 2, 2, 3, 6, "birch_planks")
    for side in (-1, 1):
        yield fill(side * 11, 3, -15, side * 11, 3, 4, trim)
        yield fill(side * 10, 4, -14, side * 10, 4, 1, "azalea_leaves[persistent=true]")
        yield fill(side * 9, 3, -14, side * 9, 3, 2, "smooth_sandstone")
        for dz in (-13, -7, 0):
            yield block(side * 10, 4, dz, "flowering_azalea_leaves[persistent=true]")
        for dz in (-14, 2):
            yield block(side * 10, 4, dz, "stripped_spruce_log")
            yield block(side * 10, 5, dz, "lantern")
        for dz in (-11, -6):
            yield block(side * 8, 4, dz, "flowering_azalea")
        yield fill(side * 3, 3, 3, side * 8, 3, 3, trim)
        yield block(side * 2, 3, 4, "sea_lantern")
        yield block(side * 2, 4, 4, cloth + "_carpet")
        yield fill(side * 7, 4, -16, side * 7, 9, -16, "stripped_spruce_log")
        yield block(side * 7, 10, -16, "spruce_slab")
        yield block(side * 7, 8, -15, "ochre_froglight")
        yield block(side * 8, 4, 2, "stripped_spruce_log")
        yield block(side * 8, 5, 2, cloth + "_concrete")
        yield block(side * 8, 6, 2, "lantern")
    yield fill(-6, 5, -16, 6, 9, -16, "deepslate_tiles")
    yield fill(-6, 5, -16, 6, 5, -16, trim)
    yield fill(-6, 10, -16, 6, 10, -16, "spruce_slab")
    yield fill(-7, 4, -15, 7, 4, -15, "flowering_azalea_leaves[persistent=true]")

    key = plot.slug.upper()
    title = plot.lesson.title.split(" / ")[0]
    yield panel(x + .5, 8.54, z - 14.92, text_component(f"{key}   /   {title}", color, True), 2.35, 290)
    yield panel(x + .5, 7.55, z - 14.91, text_component(plot.lesson.challenge, "white", True), 1.85, 240)
    yield panel(x + .5, 6.2, z - 14.9, text_component(plot.lesson.directions, "#E3F1FF"), 1.62, 260)
    sign = {"text": "", "extra": [text_component(f"{key}  /  {mode}\n", color, True), text_component(detail)]}
    menu = {"text": "", "extra": [text_component("ROUTE MENU\n", color, True), text_component("/trigger courses")]}
    yield panel(x - 7.5, 5.23, z + 3.03, sign, 1.03, 175, -719836870)
    yield panel(x + 8.5, 5.23, z + 3.03, menu, 1.03, 175, -719836870)
    yield panel(x + 5.5, 5.42, z - .4, text_component("SUPPLIES", "#FFF298", True), 1.08, 120, -719836870)


def _track(plot):
    grid = plot.lesson.grid
    width = len(grid[0])
    left = plot.x - width // 2
    yield f"fill {left - 1} 3 {plot.z - 5 - len(grid)} {left + width} 3 {plot.z - 4} black_concrete"
    for x, z, tile in plot.tiles():
        if tile == ".":
            continue
        floor = "lime_concrete" if tile == "G" else "white_concrete"
        yield f"setblock {x} 3 {z} {floor}"
        if tile in OBSTACLES:
            yield f"setblock {x} 4 {z} {OBSTACLES[tile]}"
        if tile in "AB":
            index = "AB".index(tile)
            yaw = YAW[plot.lesson.headings[index]]
            yield f"execute positioned {x} 4 {z} rotated {yaw} 0 run function {items.BB}dev/spawn_bot"
            if plot.lesson is MAIL:
                yield from items.fill_program(x, 4, z, STARTER)
            if plot.lesson is SCOUT:
                yield from items.fill_program(x, 4, z, plot.lesson.programs[index])
                yield from items.lock_bot(x, 4, z)
            if len(plot.lesson.headings) == 2:
                marker = text_component(tile, "#8DFFEA" if tile == "A" else "#A4D9FF", True)
                yield panel(x + .5 + (-.82 if tile == "A" else .82), 4.6, z + .52, marker, 1.25, 120, -719836870)


def _supplies(lesson):
    """Group materials without giving away the solution. Each player gets a separate row."""
    if lesson is MAIL:
        # The top Left repairs the starter. The bottom row replaces it after a full reset.
        rows = [(0, "L"), (18, STARTER)]
    elif lesson is SCOUT:
        rows = [(0, SCOUT_PROGRAM)]
    else:
        rows = [(9 * row, code) for row, code in enumerate(lesson.programs)]
    for offset, code in rows:
        # Two equal counters in Ice Tunnel must remain separate stacks.
        tokens = sorted(code.split(), key=lambda word: -1 if word.isdigit() else "FLR?SWHME".index(word))
        if len(tokens) > 9:
            raise ValueError(f"{lesson.title} has too many items for a single supply row")
        for slot, word in enumerate(tokens, offset):
            yield slot, *items.stack(word)


def _station(plot):
    x, z = plot.x, plot.z
    yield from _garden(plot)
    yield from _track(plot)
    yield f"setblock {x} 3 {z} gold_block"
    yield from items.manager(x, 4, z, plot.label, plot.bounds)
    if plot.pair:
        for pad_x, color in ((x - 1, "light_blue"), (x + 1, "orange")):
            yield f"setblock {pad_x} 3 {z} {color}_concrete"
            yield f"setblock {pad_x} 3 {z - 2} lime_concrete"
            yield from items.guard(pad_x, 4, z - 1)
    if plot.lesson is SCOUT:
        yield f"setblock {x - 5} 3 {z - 1} purple_concrete"
        yield from items.named_scout(x - 5, 4, z - 1)
    yield f"setblock {x + 5} 3 {z - 1} yellow_concrete"
    yield from items.instructor(x + 5, 4, z - 1, _supplies(plot.lesson))
    yield from items.save_supplies(x, 4, z)


def build(emit):
    """Emit the paths and twelve stations. The caller checks and loads the site first."""
    paths = ["fill 2264 3 2232 2344 3 2340 smooth_stone"]
    aisles = (2265, 2291, 2317, 2343)
    for x in aisles:
        paths.append(f"fill {x - 1} 3 2232 {x + 1} 3 2340 spruce_planks")
    for z in (2252, 2278, 2304, 2330):
        paths.append(f"fill 2264 3 {z + 6} 2344 3 {z + 8} birch_planks")
        paths.append(f"fill 2264 3 {z + 7} 2344 3 {z + 7} stripped_spruce_log[axis=x]")
        paths.extend(f"setblock {x} 3 {z + 7} sea_lantern" for x in aisles)
    for plot in _PLOTS:
        key = "lab/station/" + plot.slug
        emit(key, list(_station(plot)))
        paths.append(f"function barrelcourse:{key}")
    emit("lab/build", paths)


def _check(plot):
    x, z = plot.x, plot.z
    expected = {"text": {"extra": [{"text": plot.label}]},
                "Passengers": [{"data": {"bounding_box": plot.bounds}}]}
    box = f"{x + 5} 4 {z - 1}"
    teacher = (f"@e[type=item_display,tag=whimc.instructor,x={x + 5},y=4,z={z - 1},"
               "dx=0,dy=0,dz=0,limit=1]")
    tests = [
        "if data entity @s " + json.dumps(expected, separators=(",", ":")),
        f"if block {x} 4 {z} stone_button",
        f"if block {box} yellow_shulker_box",
        f"if score {teacher} {items.PUZZLE_ID} = @s {items.PUZZLE_ID}",
        f'if data entity {teacher} item.components."minecraft:custom_data".barrelbot.items[0]',
    ]
    for slot, _, count in _supplies(plot.lesson):
        tests.append(f"if data block {box} Items[{{Slot:{slot}b,count:{count}}}]")
    for tx, tz, tile in plot.tiles():
        if tile in "AB":
            bot = f"{tx} 4 {tz}"
            tests.append(f"if block {bot} barrel")
            if plot.lesson is MAIL:
                tests.append(f"if data block {bot} Items[6]")
            elif plot.lesson is SCOUT:
                tests.append(f'if data block {bot} components."minecraft:lock"')
                tests.append(f'if items block {bot} container.1 paper[custom_data~{{barrelbot:{{function_id:"Scout"}}}}]')
            else:
                tests.append(f"unless data block {bot} Items[0]")
        if tile in OBSTACLES:
            tests.append(f"if block {tx} 4 {tz} {OBSTACLES[tile]}")
    for gx, gz in plot.goals():
        tests.append(f"if block {gx} 3 {gz} lime_concrete")
    if plot.pair:
        for pad_x in (x - 1, x + 1):
            tests.append(f'if data block {pad_x} 4 {z - 1} components."minecraft:lock"')
            tests.append(f"if data block {pad_x} 4 {z - 1} Items[2]")
    if plot.lesson is SCOUT:
        tests.append(f"if block {x - 5} 4 {z - 1} shulker_box")
        tests.append(f"unless data block {x - 5} 4 {z - 1} Items[0]")
    return items.at_manager(x, 4, z) + "execute " + " ".join(tests) + f" run say LAB_OK_{plot.slug}"


def verify() -> list[str]:
    """One independent assertion per freshly built station."""
    return [_check(plot) for plot in _PLOTS]


def solve(slug: str) -> list[str]:
    """Commands for a disposable test only. The three paired routes require players on both pads."""
    plot = next(p for p in _PLOTS if p.slug == slug)
    run = items.at_manager(plot.x, 4, plot.z)
    commands = []
    if plot.lesson is SCOUT:
        commands.extend(items.fill_program(plot.x - 5, 4, plot.z - 1, SCOUT_PROGRAM))
    else:
        for x, z, tile in plot.tiles():
            if tile in "AB":
                commands.extend(items.fill_program(x, 4, z, plot.lesson.programs["AB".index(tile)]))
    commands.append(run + f"function {items.BB}manager/start_execution")
    commands.extend([run + f"function {items.BB}manager/step"] * plot.lesson.step_limit)
    goals = " ".join(f"if block {x} 4 {z} barrel" for x, z in plot.goals())
    commands.append(run + f"execute if entity @s[tag=whimc.success] {goals} run say LAB_SOLVED_{slug}")
    commands.append(run + f"function {items.BB}manager/stop_execution")
    return commands
