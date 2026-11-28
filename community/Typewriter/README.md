# Typewriter

A typewriter on your desk, made with Delphi, WinUI 3 and RADWinUI. A sheet sits in the platen of a dark machine, a small lamp on the carriage lights the line you type, and every key sounds like the real thing: the typebar hitting the paper, the space bar, the bell before the margin, the ratchet and the carriage sliding back at each return. For writing a letter, a poem or a diary page without the noise of a word processor, or simply for the pleasure of typing.

By Ali Dehbansiahkarbon. MIT licence, like RADWinUI.

![Typewriter in dark mode](screenshots/dark.png)

![Typewriter in light mode](screenshots/light.png)

## Writing

Behind the paper it is a plain text editor, as Notepad, so writing a long letter is as easy as on any PC.

| Keys | What they do |
| --- | --- |
| Any letter, digit or sign | Types it where the caret stands, and the carriage steps on. Every language and input method your keyboard has works. |
| Enter | Returns the carriage and turns the paper up one line. |
| Backspace, Delete | Lift the letter before or after the caret off the paper. With Ctrl, the whole word. |
| Tab | Moves on to the next tab stop, every five letters. |
| Arrow keys, Home, End, Page Up, Page Down | Move the caret. With Ctrl: a word left or right, the start or end of the text, the page before or after. |
| Shift with any of them | Selects, as in Notepad. The mouse selects too: click and drag, double-click a word, Shift+click to extend. |
| Ctrl+A, Ctrl+X, Ctrl+C, Ctrl+V | Select all, cut, copy and paste. |
| Ctrl+Shift+V | Types the clipboard letter by letter at a typist's pace. Any key stops it. |
| Ctrl+Z, Ctrl+Y | Undo and redo. |
| Ctrl+Enter | Starts a new page. |
| Ctrl+N, Ctrl+O, Ctrl+S, Ctrl+Shift+S | New, open, save and save as, for plain text files in UTF-8. |
| F5 | Types the time and the date. |
| Ctrl+Up, Ctrl+Down, mouse wheel | Turn the platen to read the lines above or below. The next letter turns it back. |
| Ctrl+Plus, Ctrl+Minus, Ctrl+wheel | Make the paper wider or narrower. |
| Right Ctrl+Right Shift, Left Ctrl+Left Shift | Right to left and left to right, as in Notepad. |

Long lines wrap at the last word that fits, and the text wraps again when the paper changes width. Drag either edge of the paper to change it, between 30 and 76 letters a line, or pick a width in View, Paper width. The bell rings eight letters before the right margin, as on the real machine, and the third light of the carriage turns amber.

Right to left, for Persian, Arabic or Hebrew, every line starts at the right margin and the carriage runs the other way. Each letter still has its own place on the line, as on a Persian typewriter, and Persian and Arabic letters take their joined forms. Numbers and English words inside the line still read left to right. View, Right to left does the same as the keys.

A page holds 60 lines. When it is full, or after Ctrl+Enter, the sheet comes out and a new one rolls in. The bar under the platen goes to the first, previous, next and last page, shows the page number and starts a new page.

The menus have every command. View sets the theme (light, dark or the Windows setting), the paper width, the lamp and the status bar. Sound turns the sound and the margin bell on and off and sets the volume. The status bar shows the line and column, the letters and words, the page, the paper width and the sound, as Notepad does.

The text, the file name and the settings are kept in `%LOCALAPPDATA%\Typewriter` and come back on the next start, saved or not, as in Notepad.

## Building

Build `RADWinUI.groupproj` first (or `RADWinUI32.groupproj` in the 32-bit IDE), then open `community\Typewriter\Typewriter.dproj` or `community\Community.groupproj` and build it, or run:

```powershell
.\scripts\Build.ps1 -Project community\Typewriter\Typewriter.dpr -Config Release
```

## How it is made

| Unit | What is in it |
| --- | --- |
| `MainWindow.xaml` | The menu, the desk, the sheet, the lamp, the platen, the carriage, the page bar and the status bar |
| `MainWindow.pas` | The sheet on screen, the keys and the mouse, the clipboard, files, the settings and the sound of each action |
| `Typewriter.Document.pas` | The text: caret, selection, word wrap, pages, undo and redo |
| `Typewriter.Bidi.pas` | Right to left: the joined forms of Persian and Arabic letters and the place of each letter on the line |
| `Typewriter.Sounds.pas` | The sounds, made at run time |
| `Typewriter.Audio.pas` | A small mixer that plays many sounds at once |
| `Typewriter.Strike.pas` | The jump of the typebar guide at each letter |
| `Typewriter.Lamp.pas` | The light of the lamp, painted into a bitmap |

- **The stage.** The desk is drawn at a fixed size of 1100 by 760 pixels and a `Viewbox` scales it to the window, so the machine keeps its proportions at any size.
- **The text.** `Typewriter.Document.pas` holds the text as one string, with a line break between lines and a form feed for a new page, and wraps it into rows of the paper's width and pages of 60 rows. Undo keeps a list of steps, and letters typed one after the other make one step per word. The unit uses only the `System` unit.
- **Letters.** Each letter is a `TextBlock` of its own in Courier New. Only the page in the machine is on screen, and only the letters that change are touched, so a letter keeps its place and ink. It lands a fraction of a pixel off its place and takes one of five ink shades, the way a typebar and a ribbon never print two letters alike.
- **Paper and carriage.** The sheet moves up a line at each return and the carriage along the line, both with `TWinUIMotion.SlideTo`, which runs on the compositor thread. The lamp is part of the sheet, so its light ends at the edges of the paper. It moves against the sheet to stay level with the platen.
- **The light.** The beam of the lamp is painted once into a `WriteableBitmap` at start: brightest at the lamp, fading with the distance and soft on both sides, which gradients on XAML shapes cannot give.
- **Right to left.** `Typewriter.Bidi.pas` picks the joined form of each Persian and Arabic letter (alone, at the end, at the start or in the middle of a word) from the Unicode presentation forms, so the letters look joined although each one sits in its own place. It places the letters of a row from the right margin and turns runs of Latin letters and digits around so they read left to right. The unit uses only the `System` unit.
- **The keyboard.** An invisible `TextBox` holds the focus for the whole desk. `PreviewKeyDown` takes the editing keys and the shortcuts, and it types each letter with `ToUnicodeEx`, the keyboard layout of Windows, Shift, AltGr and accent keys included, so the letters do not depend on text arriving in the box. Only the text of an input method, such as Chinese or Japanese, comes through the box itself. The focus goes back to it when the window is activated, after a click and after every menu command.
- **The mouse.** Clicks are worked out from the stage and the known layout of the sheet, not from the moving elements, because the sheet slides on the compositor. The edges of the paper are drawn as two grips, and a drag near them changes the width.
- **Sounds without sound files.** `Typewriter.Sounds.pas` builds every sound from noise bursts and damped resonances, matched to recordings of a real machine and shaped like the parts that make them: the key lever, the typebar on the platen, the escapement, the line feed ratchet, the carriage rack and its slam at the margin stop, and a bell with the slow beat of a real one. Each call changes the timings, pitches and loudness a little, so no two key strikes sound the same. The unit uses only the `System` unit.
- **Playing them.** `Typewriter.Audio.pas` mixes the sounds on a background thread and plays them through the `waveOut` API in buffers of about 9 milliseconds, so fast typing overlaps naturally and stays in time with the keys. After a few quiet seconds the stream stops, so the app never keeps the audio device busy or the PC from sleeping.

## Automated check

`Typewriter.exe -smoke-test` types past the margin, steps back, returns, types a capital and a Cyrillic letter, undoes and redoes, selects a word and all the text, deletes and undoes that, starts a new page, makes the paper narrower and goes back to the first page, and lays out a Persian word right to left, without touching your saved text or settings. It writes what it found to `Typewriter-smoke-test.txt` in the temporary folder and quits. `Typewriter.exe -pictures <folder>` types a few lines and saves the two screenshots above, `dark.png` and `light.png`, into the folder. Run both with `RADWINUI_TEST_MONITOR=offscreen` on a PC with one screen.

## Licence and notices

MIT, see the [LICENSE](../../LICENSE) of RADWinUI. Typewriter uses no third-party code or assets: the sounds are made by its own code, the letters use the Courier New font and the glyphs the Segoe Fluent Icons font of Windows.
