# sealkit

Windows, buttons, lists, charts and the rest of a user interface, for [Nili](https://www.nili-lang.org). It draws
everything itself with SDL3, so a program looks the same everywhere, and it is one small file.

```nili
import sealkit;

func main() {
    mut ui = sealkit.open("Seals", 420, 240);
    mut count = 0;
    mut name = String.from("Nili");
    while ui.frame() {
        ui.column(pad: 20, gap: 12);
        ui.heading("How many seals?");
        ui.field("Name", &mut name);
        if ui.button("One more", kind: sealkit.Kind.Primary, icon: sealkit.Icon.Plus) {
            count += 1;
        }
        ui.label(f"{name} saw {count} seals");
        ui.end();
    }
}
```

There are no callbacks and no tree of objects to keep in step with your data. The loop says what the window has in it
right now, and `button` is true in the frame it was clicked. When nothing happens the program sleeps.

![A program for notes, written with sealkit](pictures/notes.png)

![A table, a list with a million rows and a tree](pictures/rows.png)

![Charts in the dark theme](pictures/charts.png)

## Setting it up

```
nili add sealkit
```

It needs SDL3 and SDL3_ttf. Say that in your `nili.toml`, above `[packages]`, the `link` of a package isn't passed on:

```toml
link = ["-lSDL3", "-lSDL3_ttf"]
```

- Arch: `sdl3 sdl3_ttf`. Fedora: `SDL3-devel SDL3_ttf-devel`. Debian and Ubuntu: `libsdl3-dev libsdl3-ttf-dev`
- macOS: `brew install sdl3 sdl3_ttf`, and `"-L/opt/homebrew/lib"` in `link` as well
- Windows: the VC files from the releases of [SDL](https://github.com/libsdl-org/SDL/releases) and
  [SDL_ttf](https://github.com/libsdl-org/SDL_ttf/releases), with a `-L` to their `lib` folder and the dlls next to the
  program

Tried on Linux, with Wayland. It has code for Windows and macOS, but nobody has run it there yet.

Two more libraries are used when they are there, and nothing breaks without them:

- **AccessKit**, for screen readers. Put `libaccesskit.so`, `accesskit.dll` or `libaccesskit.dylib` out of the
  [0.24 release](https://github.com/AccessKit/accesskit-c/releases) next to your program
- **SDL3_image**, for jpg, webp and other pictures. png and bmp work without it

`nili run gallery.nili` in this folder shows every widget, and `notes.nili` is a small finished program.

## What there is

Everything is a method of `ui`. What opens something, like `row` or `dialog`, needs a `ui.end()`.

**Boxes**: `row`, `column`, `grid`, `layers`, `card`, `scroll`, `split` with `split_next` and `split_end`, `section`,
`space`, `push`, `separator`. `grow: 1` takes the room that is left.

**Showing**: `label`, `heading`, `code`, `link`, `badge`, `note`, `icon`, `image`, `pixels`, `progress`, `spinner`, `toast`,
`line_chart`, `bar_chart`, `pie_chart`, `spark`

**Asking**: `button`, `icon_button`, `nav`, `check`, `toggle`, `radio`, `choice`, `slider`, `slider_int`, `field`, `search`,
`area`, `selectable`, `number`, `whole`, `combo`, `date`, `color`, `tabs`

**Menus and dialogs**: `menu_bar`, `menu`, `menu_button`, `menu_item`, `submenu`, `context_menu`, `dialog`, `confirm`,
`shortcut("ctrl+s")`

**Many rows**: `list`, `list_many`, `table` and `tree`. Only the rows that are seen are built:

```nili
for i in ui.list("Notes", len(notes), &mut picked) {
    ui.item(i);
    ui.label(notes[i]);
    ui.end();
}
ui.list_end();
```

**Drawing by hand**: `canvas`, then `draw_line`, `draw_shape`, `draw_rect`, `draw_circle`, `draw_arc`, `draw_text`,
`draw_icon`

**About the last widget**: `clicked`, `hovered`, `held_down`, `mouse`, `draggable`, `dropped`, `dropped_files`,
`context_menu`

**About the next widget**: `ui.next_is(tip: "...", key: "...", disabled: true, focus: true, width: 200)`. Two widgets of the
same name in one box are told apart by their order, give them a `key` when that changes.

**The system**: `window` for more windows, `ask_open`, `ask_save` and `ask_folder` with `chosen` for the answer, `copy`,
`clipboard`, `open_url`, `tray`, `message`, `data_folder`, `set_title`, `set_icon`, `min_size`, `set_fullscreen`,
`close_asked` and `keep_open`

**Looks**: it follows the light or dark theme of the system. `set_dark`, `set_theme`, `set_zoom`, `set_fonts`,
`set_language("tr")` for the few words sealkit has itself.

Fields know selection with the mouse and the keyboard, copy and paste, undo, whole words, input methods for Chinese,
Japanese and Korean, right to left text and emojis. Everything works with the keyboard alone.

## Tests without a window

```nili
import sealkit;

func test_one_more() {
    mut ui = sealkit.headless();
    mut count = 0;
    for i in 0..6 {
        ui.frame();
        if ui.button("One more") {
            count += 1;
        }
        if i == 2 {
            ui.click("One more");
        }
    }
    assert(count == 1);
}
```

`click`, `right_click`, `hover_on`, `drag_to`, `scroll_on`, `type_text`, `press("ctrl+z")`, `drop_file`, `answer` for file
dialogs, and then `find`, `names`, `value_of`, `is_checked`, `has_focus` to look at what is there. `picture_to("a.png")`
keeps what it looks like. They need no screen and no graphics card.

`nili test tests.nili` runs the tests of sealkit itself.

## License

MIT. SDL3 and SDL3_ttf are under the zlib license, AccessKit under MIT or Apache 2.0.
