# sealkit

Native user interfaces for [Nili](https://www.nili-lang.org): windows, fields, tables, charts, menus and everything
else a desktop program needs, drawn with SDL3 on Linux, Windows and macOS.

![A board with three lists of cards](pictures/board.png)

```nili
import sealkit;

func main() {
    mut ui = sealkit.open("Seals", 420, 240);
    mut count = 0;
    while ui.frame() {
        ui.column(pad: 20, gap: 12);
        ui.heading("How many seals?");
        if ui.button("One more", kind: sealkit.Kind.Primary) {
            count += 1;
        }
        ui.label(f"{count} seals so far");
        ui.end();
    }
}
```

There are no callbacks and no tree of objects to keep in step with your data. The loop says what the window shows right
now, and `button` is true in the frame it was clicked. When nothing happens the program sleeps.

## What you get

- **More than sixty widgets**, from buttons to a markdown viewer, a code area with colors and line numbers, sortable
  tables, trees, date and color pickers, five kinds of charts and a command palette
- **Long lists stay fast.** Lists, tables, trees and tiles build only the rows that are seen, a million of them are fine
- **Real text.** Selection, undo, whole words, input methods, right to left scripts and color emojis
- **Keyboard and screen readers.** Everything works without a mouse, and widgets describe themselves through AccessKit
- **Tests without a window.** Click, type and take pictures of your program in `nili test`, also on a server
- **Part of the desktop.** Several windows, file dialogs, a tray icon, drag and drop, the theme and language of the system

| | |
|---|---|
| ![An editor with a preview of its text](pictures/editor.png) | ![Charts in the dark theme](pictures/charts.png) |
| ![Pickers, tags, tabs and buttons](pictures/pickers.png) | ![A table, a long list and a tree](pictures/rows.png) |

## Setting it up

```
nili add sealkit
```

Then install SDL3 and SDL3_ttf, and name them in your `nili.toml`, above `[packages]`:

```toml
link = ["-lSDL3", "-lSDL3_ttf"]
```

| System | SDL3 |
|---|---|
| Arch | `pacman -S sdl3 sdl3_ttf` |
| Fedora | `dnf install SDL3-devel SDL3_ttf-devel` |
| Debian, Ubuntu | `apt install libsdl3-dev libsdl3-ttf-dev` |
| macOS | `brew install sdl3 sdl3_ttf` |
| Windows | in MSYS2 CLANG64: `pacman -S mingw-w64-clang-x86_64-sdl3 mingw-w64-clang-x86_64-sdl3-ttf` |

[Platforms](docs/platforms.md) has the rest: library folders, what to ship with a program, and screen readers.

## Learning it

- [Guide](docs/guide.md): boxes, names, state, looks, threads and more, in the order you need them
- [Widgets](docs/widgets.md): every widget with an example
- [Testing](docs/testing.md): programs that click themselves
- [Platforms](docs/platforms.md): what each system needs, and what was tried there

The [examples](examples) are small programs to read and change. Run them in a copy of this repository:

| | |
|---|---|
| `nili run examples/hello.nili` | a field and a button |
| `nili run examples/notes.nili` | notes that are kept in a file |
| `nili run examples/board.nili` | cards that are dragged between lists |
| `nili run examples/editor.nili` | an editor with tabs, colors, a search and a command palette |
| `nili run examples/work.nili` | long work on another thread |
| `nili run examples/gallery.nili` | every widget |

## Helping

[CONTRIBUTING.md](CONTRIBUTING.md) says how the code is sorted and how to test it. What changed is in
[CHANGELOG.md](CHANGELOG.md).

MIT license. SDL3 and SDL3_ttf are under the zlib license, AccessKit is under MIT or Apache 2.0.
