# Changelog

## Not released yet

New widgets: `popover`, `palette`, `crumbs`, `pager`, `tiles`, `tags`, `suggest`, `combo_many`, `time`, `slider_range`,
`rich`, `markdown`, `dots_chart`, `empty`. Tabs can have a cross with `closable`.

New for fields: `problem` in `next_is` shows what is wrong below them. Areas have line numbers, colors for parts of the
text, tab and ctrl+[ for several lines, alt+up and alt+down to move them, `select_text` and `selection`.

New for drawing: `draw_curve`, `draw_fade`, `draw_image`.

New around them: `waker` for other threads, `animate`, `pointer`, `inspector`, a window that opens where it was with
`remember`, ten more languages, `follow_language`, themes with `with_accent` and `strong`, scrolling with a finger.

Fixed:

- it didn't compile on Windows
- a click on the button of an open menu, combo or date picker opened it again
- a list without a height in a page that scrolls built all of its rows
- a picture that couldn't be read was looked for in every frame, and pictures stayed in memory forever
- pictures in their own size and long lines no longer push a box out of the window

The code moved into folders, and is tested on Linux, Windows and macOS.

## 0.1.0

The first one.
