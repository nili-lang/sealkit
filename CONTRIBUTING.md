# Helping with sealkit

Bugs, ideas and pull requests are welcome. For something big, open an issue first, so nobody works in vain.

## Where things are

| | |
|---|---|
| `sealkit.nili` | what programs import, short names for the types and functions of the rest |
| `src/core` | frames, windows, input, layout, painting, the texts of fields, languages |
| `src/widgets` | everything a program calls, one file for each kind |
| `src/graphics` | shapes, fonts, icons, themes |
| `src/native` | SDL3 and AccessKit. `sdl.nili` and `accesskit.nili` were made by `nili bind`, don't change them by hand |
| `src/system` | dialogs, tray, folders and other things that belong to the desktop |
| `src/testing.nili` | clicking and looking without a window |
| `tests` | tests by subject, `tests/support` has what they share |

A frame goes like this: `frame()` paints what the last loop built and takes one key or press, then the widgets of your
loop add nodes. At the next `frame()` they are laid out, painted, and kept as spots, so that clicks find them.

## Testing

```
sh tests/run.sh                      all tests
sh tests/run.sh tests/fields.nili    those of one file
sh tests/docs.sh                     builds and runs the code in docs/
nili run examples/gallery.nili out   a picture of every page into the folder out
```

A new widget comes with a test, a place in the gallery and a paragraph in [docs/widgets.md](docs/widgets.md). It should
work with the keyboard alone, and say what it is with `self.say`.

`nili fmt` keeps the code in shape. Comments are short and say why, not what.
