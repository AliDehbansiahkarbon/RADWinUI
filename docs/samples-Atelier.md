# Atelier

A style studio made with Delphi and WinUI 3. One `Styler` and one `StyleBook` from the Tool Palette's Theming category give the whole window its look, and the page shows what a style does to cards, gradients and WinUI's own controls. Pick a theme or a style and everything changes at once.

Open `samples\Atelier\Atelier.dproj` in RAD Studio 13 and run Win64. Or, from the repository root:

```powershell
.\scripts\Build.ps1 -Project samples\Atelier\Atelier.dpr -Config Release
.\samples\Atelier\Win64\Release\Atelier.exe
```

## What to try

- **Theme and Style.** The two boxes in the header are the Styler's `ThemePicker` and `PresetPicker`. The Styler fills them and follows them with no code: System default, Dark or Light, and the 20 predefined styles plus Atelier, the window's own StyleBook.
- **Accent.** Automatic takes the style's own accent, and under Fluent the Windows accent, so Atelier follows when you change it in Windows. A swatch sets a manual accent with `UseAccent`, and the switch goes back to Automatic.
- **Backdrop.** The page background is the Styler's `StylerBaseBrush`, which turns see-through over Mica, Mica Alt or Acrylic: clear under Fluent, a tint of the room's colour under the other styles. The window already has Mica, so Default shows it too, and None makes the page solid. Try it in the Dark and the Light theme. Mica and Acrylic are drawn only while the window is active and Windows' Transparency effects are on; otherwise Windows shows their plain fallback colour.
- **Corners.** Square, rounded or pill corners for the buttons, boxes and cards on screen at once. The Atelier StyleBook has corners of its own (`CornerSize`), so the box is off under the Atelier style: pick another style to try it.
- **Density.** WinUI's compact sizing.
- **Styled title bar.** The window's title bar and caption buttons take the style's colours. Off, Windows draws them as usual.
- **The showcase.** A hero card on the accent gradient, cards on the style's surfaces, soft light in the style's gradient colours, and WinUI's buttons, toggle switch, check box, radio buttons, slider, progress bar and ring, text box, combo box, calendar date picker and info bar, all in the style.
- **The next start.** `RememberChoice` keeps the theme and style you picked under `HKCU\Software\Atelier\Styler`.

The status line at the bottom comes from the Styler's `OnStyleChanged`.

## How it is made

- `MainWindow.xaml` holds the whole page. The `Styler` and the `StyleBook` sit at the end of the root Grid. At design time they show as icons on the form, at run time they have no look.
- Every colour of the page is a `{ThemeResource Styler...}` brush: `StylerBaseBrush`, `StylerPanelBrush`, `StylerCardBrush`, `StylerLineBrush`, `StylerTextBrush`, `StylerMutedBrush`, `StylerAccentGradientBrush`, `StylerOnAccentBrush`, `StylerAccentSoftBrush` and the status brushes. The glow uses the colours `StylerGradientFromColor` and `StylerGradientToColor`. The hero, the cards and the left panel take their corners from `StylerCardCornerRadius`.
- The `StyleBook` named `AtelierStyle` is a warm clay palette with a room of its own (`BaseLight`, `BaseDark`), a gradient, glows and 10 pixel corners. Double-click it in Design to change it in the Style Designer.
- `MainWindow.pas` has a few lines per control of the left column: each one sets a property of the Styler, and `StyleChanged` puts the Styler's state back into the controls and the status line.

## Automated check

`scripts\Test-Samples.ps1` starts Atelier, checks the status line, presses a swatch and checks that the manual accent reaches the status line through `OnStyleChanged`.
