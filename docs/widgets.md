# Widgets

Everything is a method of `ui`. What opens something, like `row`, `card` or `dialog`, needs a `ui.end()`. The
[guide](guide.md) explains boxes and names first.

- [Boxes](#boxes)
- [Showing](#showing)
- [Buttons and choices](#buttons-and-choices)
- [Fields](#fields)
- [Pickers](#pickers)
- [Menus, dialogs and what opens](#menus-dialogs-and-what-opens)
- [Finding the way](#finding-the-way)
- [Many rows](#many-rows)
- [Charts](#charts)
- [Drawing](#drawing)
- [The mouse, dragging and files](#the-mouse-dragging-and-files)
- [The system](#the-system)

## Boxes

`row`, `column`, `grid`, `layers`, `card`, `scroll`, `space`, `push`, `separator`

```nili
ui.card();
ui.grid(3, gap: 10);
for i in 0..6 {
    ui.button(f"Seal {i}");
}
ui.end();
ui.end();
```

`split` has two panes with a bar between them that can be dragged:

```nili
ui.split("panes", 200);
ui.label("Left");
ui.split_next();
ui.label("Right");
ui.split_end();
```

`section` opens and closes what is in it:

```nili
if ui.section("More", open: true) {
    ui.label("Hidden until somebody wants it");
    ui.end();
}
```

`ui.begin_disabled()` and `ui.end_disabled()` turn off everything between them.

## Showing

| | |
|---|---|
| `label(text)` | with `size`, `weight`, `tone`, `align`, `wrap: false` |
| `heading(text, level)` | |
| `code(text)` | in letters of the same width |
| `link(text, address)` | opens the browser |
| `badge(text, tone)` | a word in a small box |
| `note(text, tone)` | a line that should be seen, for warnings and good news |
| `empty(icon, title, text)` | for a place with nothing in it yet, needs a `ui.end()` |
| `icon(icon, size, tone)` | there are more than sixty in `sealkit.Icon` |
| `image(file)` | with `width` or `height`, or in its own size as far as there is room |
| `pixels(name, w, h, bytes, version)` | a picture the program makes |
| `progress(name, part)`, `spinner()` | |
| `toast(text, tone)` | a message in the corner that goes away |

`markdown` shows headings, lists, tables, code, quotes, pictures and links. `rich` is one paragraph out of parts:

```nili
ui.markdown("about", "# Seals\n\nThey can **swim**.\n\n- and sleep\n- and eat");
ui.rich(&Vec.from([sealkit.span("Saved "), sealkit.span("three", bold: true), sealkit.span(" files")]));
```

## Buttons and choices

```nili
if ui.button("Save", kind: sealkit.Kind.Primary, icon: sealkit.Icon.Save) {
    saves += 1;
}
ui.icon_button(sealkit.Icon.Bell, "Notifications");
ui.check("Send me news", &mut on);
ui.toggle("Wireless", &mut on);
ui.radio("Small", &mut picked, 0);
ui.radio("Large", &mut picked, 1);
ui.choice("View", &mut picked, &Vec.from(["List", "Grid"]));
ui.slider("Volume", &mut value, 0.0, 100.0);
ui.slider_int("Days", &mut count, 1, 7);
ui.slider_range("Price", &mut price, 0.0, 100.0, 5.0);
```

They are true when something changed. The kinds are `Normal`, `Primary`, `Danger` and `Ghost`. `nav` is a button for a list
of pages at the side.

## Fields

```nili
ui.field("Name", &mut name, "What are you called?");
if ui.entered() {
    saves += 1;
}
ui.search("Search", &mut name);
ui.number("Amount", &mut value, 0.5);
ui.whole("Count", &mut count, 1, 0, 10);
ui.area("Diary", &mut text, height: 120);
```

`entered` is true when enter was pressed in the field before it. `password: true` hides what is typed. What is wrong goes
below the field:

```nili
ui.next_is(problem: if name.contains("@") { "" } else { "An address has an @ in it" });
ui.field("Address", &mut name);
```

An `area` can be for code. `marks` gives parts of the text a color, in the order they come, counted in bytes:

```nili
blue = sealkit.rgb(0x1565a8);
ui.area("Program", &mut text, code: true, wrap: false, numbers: true, marks: &Vec.from([sealkit.Mark { from: 0, to: 4, color: blue }]));
let (from, to) = ui.selection("Program");
ui.label(f"{to - from} bytes are picked");
```

`select_text("Program", from, to)` picks a part and scrolls to it. `selectable` is a text that can only be read and copied.

## Pickers

```nili
ui.combo("Fish", &mut picked, &Vec.from(["Herring", "Cod", "Squid"]));
ui.combo_many("Fishes", &mut many, &Vec.from(["Herring", "Cod", "Squid"]));
ui.suggest("Town", &mut name, &Vec.from(["Bergen", "Bodø", "Tromsø"]));
ui.tags("Labels", &mut labels, &Vec.from(["ice", "swimming"]));
ui.date("Birthday", &mut day);
ui.time("Alarm", &mut clock);
ui.color("Color", &mut color);
```

A `combo` with more than eight options has a search in it. `suggest` takes any text, its list is only for help.

## Menus, dialogs and what opens

`menu_bar`, `menu`, `menu_button`, `menu_item`, `submenu` and `context_menu`:

```nili
if ui.menu_button("Actions") {
    if ui.menu_item("Rename", "f2", sealkit.Icon.Edit) {
        open = true;
    }
    ui.menu_item("Show hidden files", checked: 1);
    if ui.submenu("Send to") {
        ui.menu_item("Mail");
        ui.end();
    }
    ui.end();
}
```

`dialog`, `confirm` and `popover` are in the [guide](guide.md#dialogs-and-menus). `palette` is a list of everything a program
can do, with a search that also finds "Go to line" by "gtl":

```nili
if ui.shortcut("ctrl+k") {
    open = true;
}
all = Vec.from([sealkit.command("New file", "ctrl+n", sealkit.Icon.File), sealkit.command("Quit")]);
if let Some(k) = ui.palette(&mut open, &all) {
    ui.toast(all[k].name);
}
```

## Finding the way

```nili
files = Vec.from(["main.nili", "seal.nili"]);
ui.tabs("Files", &mut picked, &files, closable: true);
if ui.closed_tab() >= 0 {
    ui.toast(f"{files[ui.closed_tab()]} should go");
}
k = ui.crumbs("Way", &Vec.from(["Home", "Pictures", "Seals"]));
if k >= 0 {
    picked = k;
}
ui.pager("Page", &mut count, 20);
```

## Many rows

`list` and `list_many` pick one or several rows. `ui.opened()` is the row that was clicked twice or opened with enter, or -1.

```nili
for i in ui.list("Notes", len(notes), &mut picked, height: 200) {
    ui.item(i);
    ui.icon(sealkit.Icon.File, 16);
    ui.label(notes[i].text, wrap: false);
    ui.end();
}
ui.list_end();
```

`tiles` puts them side by side, for pictures and files:

```nili
for i in ui.tiles("Photos", 1000, &mut picked, 140, 110) {
    ui.tile(i);
    ui.icon(sealkit.Icon.Image, 40);
    ui.label(f"photo {i}", wrap: false);
    ui.end();
}
ui.tiles_end();
```

A `table` has columns that can be moved with the mouse and sorted. The sorting is up to the program, `ui.sorted()` says when:

```nili
columns = Vec.from([sealkit.column("Name", 180, grow: true), sealkit.column("Size", 90, sealkit.Align.End)]);
shown = ui.table("Files", &columns, len(notes), &mut table, height: 200);
if ui.sorted() {
    down = table.down;
    notes.sort_by(func(a: &Note, b: &Note) -> bool { return if down { a.text > b.text } else { a.text < b.text }; });
}
for i in shown {
    ui.table_row(i);
    ui.cell(notes[i].text);
    ui.cell(f"{len(notes[i].text)} bytes", sealkit.Tone.Quiet);
    ui.end();
}
ui.table_end();
```

A `tree` keeps the way to what is picked, like `src/main.nili`:

```nili
ui.tree("Project", &mut name, height: 200);
if ui.branch("src", open: true) {
    ui.leaf("main.nili");
    ui.branch_end();
}
ui.leaf("README.md");
ui.tree_end();
```

## Charts

```nili
days = Vec.from(["Mon", "Tue", "Wed"]);
fish = Vec.from([sealkit.series("Herring", &Vec.from([12.0, 9.0, 14.0])), sealkit.series("Cod", &Vec.from([5.0, 7.0, 3.0]))]);
ui.line_chart("Fish by day", &days, &fish, 200, area: true);
ui.bar_chart("Fish by kind", &days, &fish, 200, stacked: true);
ui.pie_chart("Time", &Vec.from(["Sleep", "Swim"]), &Vec.from([11.0, 8.0]));
ui.dots_chart("Length and weight", &Vec.from([sealkit.dots("Ringed", &Vec.from([sealkit.at(1.2, 55.0), sealkit.at(1.5, 70.0)]))]));
ui.spark("Trend", &Vec.from([3.0, 4.0, 2.0, 6.0]));
```

They show the numbers under the mouse, and tell them to screen readers.

## Drawing

`canvas` gives the place it got, and what is drawn after it is counted from its top left corner:

```nili
r = ui.canvas("Paper", height: 200);
ui.draw_fade(0.0, 0.0, r.w, 200.0, sealkit.rgb(0x2f8fd0, 0.3), sealkit.rgb(0x2f8fd0, 0.0));
ui.draw_circle(60.0, 60.0, 24.0, Some(sealkit.rgb(0xe9b95c)));
ui.draw_line(&Vec.from([sealkit.at(0.0, 150.0), sealkit.at(r.w, 120.0)]), 3.0);
ui.draw_text("Arp", 20.0, 100.0, 20);
if ui.held_down() {
    ui.draw_icon(sealkit.Icon.Seal, ui.mouse().x, ui.mouse().y, 40);
}
```

There are also `draw_rect`, `draw_shape`, `draw_arc`, `draw_curve` and `draw_image`. `ui.animate("name", to)` goes to a value
over a few frames.

## The mouse, dragging and files

These are about the widget or box before them: `clicked`, `hovered`, `held_down`, `mouse`, `context_menu`, `draggable`,
`dropped`, `dropped_files`. `ui.pointer(sealkit.Pointer.Move)` changes how the mouse looks.

```nili
ui.row(pad: 10, look: sealkit.Look.Card);
ui.label("Drag me");
ui.end();
ui.draggable("the first card");
ui.card();
ui.label("Drop it here");
ui.end();
if let Some(what) = ui.dropped() {
    ui.toast(what);
}
for file in ui.dropped_files() {
    ui.toast(file);
}
```

## The system

| | |
|---|---|
| `window(title, &mut open)` | one more window |
| `ask_open`, `ask_save`, `ask_folder`, `chosen` | dialogs for files |
| `message(title, text)` | a box of the system, for when there is no window |
| `copy(text)`, `clipboard()` | |
| `open_url(address)` | in the browser |
| `tray(tip, items)`, `tray_picked()` | an icon next to the clock with a menu |
| `data_folder(app)` | where a program keeps its files |
| `waker()` | wakes the window from another thread |
| `set_title`, `set_icon`, `min_size`, `set_fullscreen`, `maximize`, `minimize`, `stay_on_top`, `call_attention` | |
| `close_asked()`, `keep_open()`, `quit()` | |
| `set_theme`, `set_dark`, `is_dark`, `follow_system`, `set_zoom`, `set_fonts`, `set_language`, `follow_language` | |
