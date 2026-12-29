# Guide

## Frames

A program has one loop. `ui.frame()` waits until something happens, a key, the mouse, a timer, and then the loop says
again what is in the window. It is false when the window is closed.

```nili
import sealkit;

func main() {
    mut ui = sealkit.open("Hello", 400, 200);
    mut name = String.new();
    while ui.frame() {
        ui.column(pad: 20);
        ui.field("Name", &mut name, "What are you called?");
        ui.label(f"Hello {name}");
        ui.end();
    }
}
```

The state is yours. `field` gets a `&mut String` and changes it when somebody types, and there is no second copy to keep
in step. What only the look needs, like how far a list was scrolled, sealkit remembers itself.

Widgets that ask something return true in the frame in which it was answered:

```nili
if ui.button("Save") {
    saves += 1;
}
```

Building a frame is cheap, so there is no reason to leave a part out because it didn't change. Reading a file or asking a
server is not cheap: do it once, keep the answer in your state, or see [threads](#work-on-another-thread).

## Boxes

Widgets go into boxes, and a box ends with `ui.end()`.

```nili
ui.row(gap: 12);
ui.label("Left");
ui.push();
ui.button("Right");
ui.end();
```

- `column` puts things below each other, `row` next to each other, `wrap: true` starts a new line when a row is full
- `grid(3)` has columns of the same width, `layers` puts things on top of each other
- `grow: 1` takes the room that is left. Two boxes with `grow: 1` share it, `grow: 2` gets twice as much as `grow: 1`
- `width` and `height` set a size, `pad` is the room inside of the edge, `gap` the room between things
- `align` is where things sit across the direction of the box, `justify` along it
- `push()` takes all the room there is, `space(20)` takes that much
- `look: sealkit.Look.Card` or `Panel` gives it a ground, and `card()` is a short way to write one
- `scroll("name")` scrolls when its content is too high

The window itself is a column.

## Names

A widget needs to be found again in the next frame, or a click on it would be lost. sealkit goes by its name and by the
box it is in. Two of the same name in one box are told apart by their order, which is fine until the order changes. Give
them a key then:

```nili
for note in &notes {
    ui.next_is(key: to_string(note.id));
    ui.row();
    ui.label(note.text);
    ui.button("Delete");
    ui.end();
}
```

`next_is` is for the widget or box that comes next, and knows more than keys:

```nili
ui.next_is(tip: "Everything is kept", disabled: saves > 3, width: 200);
ui.button("Save");
```

`name` is what screen readers and tests call it, `focus: true` puts the keyboard there, `problem` writes what is wrong
under a field.

After a widget you can ask about it: `ui.clicked()`, `ui.hovered()`, `ui.held_down()` and `ui.mouse()` work for boxes too,
so a card can be a button.

## Dialogs and menus

What opens has a bool of yours, and is an `if`:

```nili
if ui.button("Rename") {
    open = true;
}
if ui.dialog("Rename the file", &mut open) {
    ui.field("New name", &mut name);
    if ui.button("Rename it", kind: sealkit.Kind.Primary) || ui.entered() {
        open = false;
    }
    ui.end();
}
```

`popover` works the same and opens next to the widget before it. `confirm` asks a question and gives `Some(true)` or
`Some(false)` once. Menus keep their own state:

```nili
ui.menu_bar();
if ui.menu("File") {
    if ui.menu_item("Save", "ctrl+s", sealkit.Icon.Save) {
        saves += 1;
    }
    ui.end();
}
ui.end();
if ui.shortcut("ctrl+s") {
    saves += 1;
}
```

The keys in a `menu_item` are only shown, `shortcut` listens to them. ctrl is the command key on a Mac.

`ui.context_menu()` after a box or a widget opens on a right click there.

## Many rows

`list`, `table` and `tiles` give the numbers of the rows that are seen, and only those are built:

```nili
for i in ui.list("Notes", len(notes), &mut picked) {
    ui.item(i);
    ui.label(notes[i].text);
    ui.end();
}
ui.list_end();
```

A list that is a part of a longer page needs a `height`. In a window or a column of its own it takes the room there is.

## Looks

A program follows the light or dark theme of the system. `ui.set_dark(true)` picks one, and a theme can be built around
your own color. It is changed as far as it has to be so that text stays readable:

```nili
ui.set_theme(sealkit.with_accent(sealkit.light(), sealkit.rgb(0x3f8f4f)));
```

`sealkit.strong()` is black and white with clear lines. A `Theme` is a struct, so every color and size in it can be set by
hand. `ui.set_zoom(1.5)` makes everything bigger, and `ui.set_fonts("Inter.ttf", "JetBrainsMono.ttf")` takes your own fonts.

The few words sealkit has itself, like Cancel or the names of the months, come in English, German, French, Spanish,
Italian, Portuguese, Dutch, Polish, Russian, Turkish, Japanese and Chinese. `ui.follow_language()` takes the one of the
system, `ui.set_language("tr")` a certain one, and `ui.words` can be filled for others.

## Work on another thread

Work in the loop stops the window. Give it to a thread, send what it finds through a channel, and wake the window:

```nili
import sealkit;
import std.thread;

struct Job {
    waker: sealkit.Waker,
    news: thread.Sender[int],
}

func work(job: Job) -> int {
    job.news.send(42);
    job.waker.wake();
    return 0;
}

func main() {
    mut ui = sealkit.open("Work", 300, 100);
    let (send, news): (thread.Sender[int], thread.Receiver[int]) = thread.channel();
    thread.spawn(Job { waker: ui.waker(), news: send }, work);
    mut answer = 0;
    while ui.frame() {
        if let Some(n) = news.try_receive() {
            answer = n;
        }
        ui.label(f"The answer is {answer}");
    }
}
```

`examples/work.nili` does this with a progress bar. All calls to `ui` stay on the thread that opened the window.

## Files and windows

Dialogs for files belong to the system and answer later:

```nili
if ui.button("Open") {
    ui.ask_open("pictures", &Vec.from(["Pictures: png jpg", "Everything: *"]), many: true);
}
if let Some(files) = ui.chosen("pictures") {
    ui.toast(f"{len(files)} files");
}
```

The list is empty when nothing was picked. `ask_save` and `ask_folder` work the same.

`ui.window("Title", &mut open)` is one more window, used like a dialog. `ui.data_folder("my-app")` is where a program keeps
its files, and `sealkit.open("My app", remember: "my-app")` opens the window where it was the last time.

To ask before the window closes:

```nili
if ui.close_asked() && saves == 0 {
    ui.keep_open();
    open = true;
}
if let Some(yes) = ui.confirm("Close without saving?", "What you wrote is lost.", &mut open, "Close", danger: true) {
    if yes {
        ui.quit();
    }
}
```

## When something is in the wrong place

Call `ui.inspector()` in the loop. ctrl+shift+i then shows the box under the mouse with its size, gap and pad.
