# Testing

`sealkit.headless()` is a `Ui` without a window. It needs no screen and no graphics card, so tests run on a server too.
Put what a frame shows into a function, and both the program and the tests can call it:

```nili
import sealkit;

struct App {
    seals: int = 0,
}

func view(ui: &mut sealkit.Ui, a: &mut App) {
    ui.column(pad: 20);
    if ui.button("One more") {
        a.seals += 1;
    }
    ui.label(f"{a.seals} seals");
    ui.end();
}

// a click is seen by the next frame, and what it changes by the one after it
func run(ui: &mut sealkit.Ui, a: &mut App) {
    for _ in 0..5 {
        ui.frame();
        view(ui, a);
    }
}

func test_one_more() {
    mut ui = sealkit.headless(400, 300);
    mut a = App {};
    run(&mut ui, &mut a);
    ui.click("One more");
    run(&mut ui, &mut a);
    assert(a.seals == 1);
    assert(ui.find("1 seals").is_some());
}

func main() {
    mut ui = sealkit.open("Seals", 400, 300);
    mut a = App {};
    while ui.frame() {
        view(&mut ui, &mut a);
    }
}
```

## Doing things

| | |
|---|---|
| `click("Save")`, `click("Save", 2)` | with the mouse, twice |
| `click_at(x, y)`, `right_click("Row")`, `hover_on("Save")` | |
| `drag_to(from, to)`, `scroll_on("List", 200.0)` | |
| `type_text("hello")` | into what has the keyboard |
| `press("enter")`, `press("ctrl+shift+z")` | |
| `drop_file("Pictures", "/a.png")` | a file from the desktop |
| `answer("open", &files)` | what the person picked in a file dialog, or nothing |
| `close_window()` | the cross of the window |
| `pass(5000)` | milliseconds go by, for tips, toasts and animations |

Things are found by their name or text. A name that isn't there stops the test and says which names there are.

## Looking

| | |
|---|---|
| `find("Save")` | its place, or None |
| `names()` | everything that has a name, from the top to the bottom |
| `value_of("Volume")` | the number or text of a widget |
| `is_checked("News")`, `has_focus("Name")` | |
| `is_busy()` | something moves or was not looked at yet |
| `picture_to("a.png")` | what it looks like, call it after `ui.frame()` |

Pictures are the same on every run on one computer. Fonts differ between systems, so don't compare them across computers.
