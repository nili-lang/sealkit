# Platforms

| | Tested on every change | Tried by hand |
|---|---|---|
| Linux | all tests, pictures | windows on Wayland, screen readers through AT-SPI |
| Windows | all tests, pictures | not yet |
| macOS | all tests, pictures | not yet |

The tests cover widgets, layout, text and drawing without a window. File dialogs, the tray icon and real windows on
Windows and macOS were written after the documentation of SDL, and nobody has tried them there yet. If you do, an
[issue](https://github.com/nili-lang/sealkit/issues) that says how it went helps a lot, also when all is well.

## Linux

sealkit asks fontconfig for the fonts of the system. Without it, it looks for DejaVu and Noto in `/usr/share/fonts`.

## Windows

The simplest way is an MSYS2 CLANG64 shell, as in the table of the [README](../README.md). A program then needs these next
to it when it goes to another computer: `SDL3.dll`, `SDL3_ttf.dll` and the dlls they use, which `ldd program.exe` lists.

In the SDL_ttf of MSYS2 the letters of Arabic aren't joined.

## macOS

Homebrew keeps its libraries in a folder of its own, so `nili.toml` needs it:

```toml
link = ["-L/opt/homebrew/lib", "-lSDL3", "-lSDL3_ttf"]
```

## Libraries that may be missing

Two more libraries are used when they are there, and nothing breaks without them:

- **AccessKit** for screen readers. Put `libaccesskit.so`, `accesskit.dll` or `libaccesskit.dylib` out of the
  [0.24 release](https://github.com/AccessKit/accesskit-c/releases) next to your program
- **SDL3_image** for jpg, webp and other pictures. png and bmp work without it
