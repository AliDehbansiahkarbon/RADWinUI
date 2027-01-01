# Changelog

All notable changes to RADWinUI.

## Unreleased

- File > New > RADWinUI Application has many more options: a template (a blank window, a NavigationView or a TabView with pages), the window title, size, smallest size and start position, the app icon (the RADWinUI icon by default), a custom title bar, a settings page with the theme and style choice, a FireDAC data module, languages, the theme, the backdrop, a Styler with its default style and a fixed or Windows accent, the target platforms, the deployment mode (`Deploy.cmd`), the XAML preview host's bitness and adding the project to the open group. It offers a free project name, remembers the choices for the next time, and with an AI engine in the IDE it writes the first screen from a prompt. Tools > RADWinUI Preview starts the 64-bit or the 32-bit preview host as the project asks (`RADWinUIPreviewPlatform`). `Test-Wizard.ps1` also builds and opens a Navigation, a Tabs and a blank project with options. See [the wizard's options](src-IDE-Wizard.md#the-options).
- Apps build and run for Windows 32-bit too: add the Windows 32-bit platform in the Projects window, and the post-build step copies the x86 bootstrap DLL into `Win32\<Config>`. The samples, the preview and the New RADWinUI Application wizard's projects are VCL-framework projects now, so the IDE's Add Platform list offers only Windows targets. When the Windows App Runtime cannot start (no bootstrap DLL, an elevated process), the app shows the reason once and exits with code 1, with no second crash dialog and no leak report. Every sample and community app, and every project the New RADWinUI Application wizard makes, has the Windows 32-bit and Windows 64-bit platforms (64-bit stays the default), and `Test-Samples.ps1 -Platform Win32` runs the 32-bit builds. `Deploy-App.ps1 -Platform Win32` packages a 32-bit app with the x86 bootstrap DLL, or the x86 runtime with `-SelfContained`, and `Build.ps1 -Platform Win32` builds one with dcc32. `TWinUIBindableList<T>` no longer stops the 32-bit compiler with an internal error (F2084).
- New Tool Palette category Theming with two non-visual components (unit `RADWinUI.Styler`) that give the whole app its look with no code:
  - `TWinUIStyler` (`<rw:Styler/>`, one per project, in the main window): `Theme` System default, Dark or Light; 21 presets in `Preset` (Fluent with the Windows accent, the ten gems Sapphire to Diamond, Coral, Lagoon, Iris, Amber, Violet, Sunset, Mint, Aurora, Ocean, and Custom for a StyleBook); an Automatic or Manual accent (`AccentMode`, `AccentColor`, `UseAccent`); styled surfaces, `Backdrop`, `CornerStyle`, `Density` and `AppFont`. Over a Mica, Mica Alt or Acrylic backdrop the page background (`StylerBaseBrush`) turns see-through, and `CornerStyle` changes the corners of the controls already on screen. `StylerCardCornerRadius` gives cards the style's corners. `ThemePicker` and `PresetPicker` name a ComboBox, ListBox, RadioButtons or ToggleSwitch that the Styler fills and follows. `RememberChoice` keeps the user's pick for the next start. `StyledTitleBar` colours the window's title bar and caption buttons at run time. `OnStyleChanged` follows every change. WinUI's own controls follow the style, and `{ThemeResource StylerCardBrush}` and the other `Styler...` brushes colour your own XAML. Changes show at once in Design and after a hot reload.
  - `TWinUIStyleBook` (`<rw:StyleBook/>`): a custom style kept as XAML attributes, with colours left empty derived from the accent. Deleting it in Design sends the Styler back to Fluent at once, and Ctrl+Z brings it back with its style.
  See [Theming](CUSTOM-CONTROLS.md#theming-the-styler-and-the-stylebook). `StylerTest` covers them.
- The Style Designer: double-click a StyleBook in Design, or choose Design Style... on its menu. It edits the 13 colours with their derived defaults, starts from any preset, sets the corners, the font and the overrides, shows a live picture of the light and the dark theme, and opens and saves `.rwstyle` files.
- Designer: non-visual components (Styler, StyleBook, HotKey, MediaSession) show as icons on the form in Design, as in the VCL, and stay hidden at run time. The Object Inspector lists only their own properties and events, and their menu leaves out the layout and DoubleTapped commands. The designer allows one Styler and one StyleBook per window. A page without a Styler previews with the project's Styler.
- Object Inspector: every colour property has a **...** button that opens a colour dialog. It starts from the current value and keeps its alpha.
- Designer: a click in the designer closes a menu the IDE has open, such as the Object Inspector's or the Tool Palette's. The preview's TitleBar stand-in blanks `x:Uid`, so localized pages with a TitleBar load in Design.
- Designer: the IDE package starts the newest preview build, 64-bit or 32-bit, so a project group built only in the 32-bit IDE gets a current preview. A 32-bit preview build copies the x86 Windows App SDK bootstrapper.
- New sample Atelier, a style studio: a Styler with theme and style pickers, a StyleBook of its own, the accent, backdrop, corners, density and title bar set from a column of controls, and a page of cards and WinUI controls that follow every change. It is in `RADWinUISamples.groupproj` and `Test-Samples.ps1`. See [Atelier](samples-Atelier.md).
- New sample Prism, a sales workspace in ten gem themes plus the Windows accent, each dark and light, with a sidebar that folds to icons or gives way to a floating dock. It is in `RADWinUISamples.groupproj`. See [Prism](samples-Prism.md).

- New sample Stride, a physiotherapy clinic app on frosted glass. It is in `RADWinUISamples.groupproj` and `Test-Samples.ps1`.

- New community app Typewriter: a typewriter on a dark desk with a lamp on the carriage, letters that land with a little jitter and uneven ink, the bell before the margin, a carriage return that feeds the paper, the mouse wheel to read back, Ctrl+V to type the clipboard, and a new sheet. Its key strikes, space bar, return, bell and sheet change are made at run time by its own code and played by a small mixer, with no sound files. It is in `community\Community.groupproj`.

- Four new Tool Palette categories with 26 controls written in Delphi (XAML prefix `rw:`), on a shared drawing base (`RADWinUI.DrawnControls`):
  - Text Fields (`RADWinUI.TextFields`): `TWinUIOtpCodeField` (one box per digit, a mint wave or a red shake on `Verify`), `TWinUICardNumberField` (groups in fours, folds to the last four as expiry and CVC slide in), `TWinUIStrengthMeterField` (four segments that fill with the strength), `TWinUIAutoGrowField` (grows a line at a time, Ctrl+Enter sends), `TWinUITagInputField` (words become chips) and `TWinUIGhostCompleteField` (the rest of a word faintly after the caret, Tab takes it). Each is a real text box underneath.
  - Swipe Actions (`RADWinUI.SwipeActions`): `TWinUISwipeCardStack` (tilting cards with LIKE and NOPE stamps), `TWinUIPinSwipeList` (swipe to pin, the row jumps to the top), `TWinUIPeekSwipeList` (a row peeks to hint at its action), `TWinUILiquidDeleteList` (a goo blob snaps off and pops), `TWinUISnoozeSwipeList` (a clock spins through the snooze times) and `TWinUIUndoSwipeList` (an Undo strip with a countdown).
  - Pagination (`RADWinUI.Pagination`): `TWinUIClassicPager`, `TWinUIPillsPager`, `TWinUIDotsPager`, `TWinUIBorderedPager`, `TWinUITrackPager`, `TWinUISegmentedPager`, `TWinUIProgressPager` and `TWinUIStepsPager`, with `PageCount`, `Page` and `PageChanged`.
  - Progress Steps (`RADWinUI.ProgressSteps`): `TWinUINumberedSteps`, `TWinUISegmentBarSteps`, `TWinUICheckoutSteps`, `TWinUIOrderTrackingSteps`, `TWinUIBreadcrumbSteps` and `TWinUIRingSteps`, with `Items`, `Step` and `StepChanged`.
  All of them work with the mouse, touch, the keyboard and screen readers, follow the light and dark theme, and take `AccentFrom` and `AccentTo`. They have their own palette icons, and the designer inserts them with their text, rows, steps or page count written out. The type index lists them. `AdvancedControlsTest` covers them. The tab bar icons know Card, Pin, Check and Package too.
- New sample Advanced Components: all 38 advanced controls (the four new categories, the tab bars and the action buttons) on one page, a section per category, with accent colours, transparency and a status line. It is in `RADWinUISamples.groupproj`, `Make-Release.ps1` and `Test-Samples.ps1`.

- New samples Ember and Ember_VCL: a coffee roastery's app with a dashboard, FireDAC orders in the data controls, a live roast curve, a compact overlay mini roaster, batch-ready notifications with buttons, a theme switch, and English, German and Persian. Ember_VCL shows the same orders on a VCL form, with the current order as a WinUI card in a `TWinUIHost`. Both are in `RADWinUISamples.groupproj` and `Test-Samples.ps1`.

- Designer: holding the mouse over a control shows a tooltip like the VCL designer's: its x:Name and Delphi class, its origin in its parent and size, its Grid cell, whether it is disabled, and its line and column in the XAML. Ctrl+Alt+Space in Design opens Create XAML with AI.

- Create XAML with AI with an image: paste a screenshot or sketch into the prompt bar (Ctrl+V), drop an image file on it, or press Capture for the designer's own picture of the file. A thumbnail shows it, its x removes it. The image, the words and the current XAML go to the vision model chosen in Tools > Options > Third Party > RADWinUI (OpenAI, Anthropic, Google Gemini or Ollama on this PC), because the IDE's AI engine takes text only. Its API key is stored encrypted for the Windows user, and Test checks the setup. The answer is checked against the XAML metadata and applied as one undoable edit, as before. Images are scaled to at most 1568 pixels and sent as PNG, or JPEG when large. Prompts without an image keep using the IDE's engine.
- Create XAML with AI, with or without an image: a request that removes, moves or restyles existing UI gets the whole file back and replaces it (one undoable edit, Ctrl+Z restores it), a request that adds UI still gets a block at the cursor. The prompt describes RADWinUI's own controls (how the tab bars take their tabs and pages, what each one looks like). An answer with a name XAML does not know says which one, and Ctrl+Enter applies it anyway. When no AI is set up, or Smart CodeInsight is turned off, the bar says so and where to change it as soon as it opens, and the AI features stay off until it is turned on.

- Designer: dragging one of several selected controls moves them all by the same offset, each in its own Grid or Canvas, with their outlines following the pointer and the snap guides of the control under it. It is one undoable edit and the selection stays. A drag that starts on a control outside the selection moves that control alone, as before.

- Hot reload: edit a `.xaml` file in the IDE while the app runs in Debug, and its windows, pages and user controls show the change without a rebuild. They keep their DataContext, size, position and Pascal state, and their `x:Name` fields and events are wired again. An edit that needs new code (a removed `x:Name`, other event wiring) keeps the content and says "Rebuild needed", a XAML error keeps the last good content. A bar at the top of the window shows the outcome. Tools > Options > Third Party > RADWinUI sets it to while typing (default), on save or off. TWinUIHost reloads its `XamlFile` too. Release builds have no hot reload code. See [Hot reload](HOT-RELOAD.md).
- XamlCodeGen 0.5: the constructor (or Initialize) calls `WireXaml`, which fills the fields and wires the events of the content. Debug builds get `ReloadXaml` and the `XamlShape` hot reload compares. `TWinUIWindow.LoadContent` keeps the DataContext of the content it replaces. New `TWinUIXamlPage.ReplaceXaml`.

- WinUI inside VCL forms: `TWinUIHost` (unit `RADWinUI.VclHost`, Tool Palette category RADWinUI) shows WinUI 3 content in its area of a VCL form through XAML Islands. Its `Xaml` property, or a `.xaml` file picked with the **...** button of `XamlFile`, holds the content, `FindElement<T>` reaches named elements, `DataContext` feeds `{Binding}`, and `Click="SaveClick"` or a method named `SaveButtonClick` wires an event to a published method of the form. `Theme` picks light or dark from the host's colour (or forces one, with a background its text reads on), Tab moves between the VCL controls and the content, and a XAML error is shown in the control instead of raised. At design time the host is a VCL placeholder: no WinUI code runs in the IDE. See [WinUI inside VCL forms](VCL-HOSTING.md).
- New sample Customers_VCL: a classic VCL screen whose details panel is WinUI, bound two-way to the selected customer. VCL samples carry the `_VCL` suffix.

- The Object Inspector shows the default of `Visibility` (Visible), `IsEnabled` and `IsHitTestVisible` (True) and `Opacity` (1) for every control whose XAML does not set them, in normal type as in the VCL, and picking that default writes no attribute.

- Dialogs closer to the VCL: `ShowMessageFmt`, `InputBox`, `MessageDlg` without a callback, and the VCL names `mtConfirmation`, `mbYes`, `mbYesNo`, `mbOKCancel` and the others in `RADWinUI.Dialogs`. New windows and pages have `RADWinUI.Dialogs` in their uses clause.

- AI suggestions while typing in the XAML editor: on a line still being typed (`<Butt`, `<Button Cont`), a short pause asks the IDE's AI engine (Claude, OpenAI, Gemini or Ollama, set up in the IDE's AI options) how the line goes on, and shows the answer as dimmed ghost text after the cursor. The request is short (the typed line, the elements whose names fit it and a few lines around), and an answer stays usable while the line leads to it, so typing on or deleting back shows it again without a new request. **Tab** inserts it as one undoable edit, **Esc** or moving the cursor dismisses it, and typing its next characters keeps the rest. The request knows the Tool Palette's controls, the project's user controls, the names in use and RADWinUI's XAML rules. Element and attribute names in an answer are checked against the XAML metadata and written as XAML spells them, the part already typed included (`<butt` and Tab gives `<Button ...`); an answer with an unknown element is not offered. - Tools > Options > Third Party > **RADWinUI**: RADWinUI's IDE settings, saved as they change: AI suggestions on or off, their pause (250 ms by default), and code completion for the offline XAML completion to come.
- Create XAML with AI: **Ctrl+Alt+Space** in a `.xaml` file (or Tools > RADWinUI > Create XAML with AI..., or the editor's right-click menu) opens a prompt bar over the IDE. Describe a UI ("a login form with email, password, remember me and a sign-in button") and the IDE's AI engine writes its XAML, built with Grid and StackPanel, checked against the XAML metadata, and placed at the cursor, over the selection or inside the panel the cursor is in, indented and as one undoable edit. Shift+Enter adds a line, Up recalls earlier prompts, Esc closes or cancels. Enter on an empty bar completes the XAML at the cursor, as before.
- Tools > RADWinUI: Preview, Docked Preview, Create XAML with AI... and Settings..., in one submenu.
- **Ctrl+/** in a `.xaml` file comments the current line, or each selected line, out with `<!-- -->` after its indentation, and back in when all of them are comments; the selection stays on the same lines. Empty lines are skipped, and lines that hold `--` stay as they are (a XAML comment cannot contain it) with a beep and a line in Messages.
- Designer multi-selection: Ctrl+click adds or removes an element, Ctrl+drag draws a marquee that selects the children of the panel it starts in that it touches, Ctrl+A selects the children of the current panel (or of the window's content). Delete, Cut, Copy, Paste and Ctrl+Arrow work on all of them as one undoable change, and an Object Inspector change goes to every selected element.
- The prompt bar shows the RADWinUI logo. Lines selected in the editor go into the prompt bar and the answer replaces them (setting "Copy the selected XAML into the prompt", on by default). Tools > RADWinUI > Settings... opens Options on Third Party > RADWinUI. The key is taken before the IDE's own Ctrl+/ and follows the keyboard layout (Ctrl with the key that types "/"), and the code editor's context menu has Toggle XAML Comment and Create XAML with AI for `.xaml` files.
- A handler for an unnamed control with a prefix, such as `<rw:SendButton>`, failed with `"rw:SendButton1Click" is not a method name`: the control is now named `SendButton1`, and handlers of RADWinUI's own controls are created as `(Sender: TObject; const E: TWinValue)`.

- The Object Inspector lists RADWinUI's own `<Window>` attributes when the window is selected: sizes, WindowStyle, Backdrop, WindowStartupLocation, WindowState, Resizable, Minimizable, Maximizable, AlwaysOnTop and the others, with lists for their values, and TitleBar with the window's named elements.
- Setting `WindowState` on a window that is not shown yet no longer shows it.
- `AttachNavigationView` finds menu items nested in another item's `MenuItems` and opens their parent. After a page refuses a menu click, the clicked item no longer stays highlighted.
- Accessibility: RADWinUI's own controls work with Narrator, NVDA and UI Automation like WinUI's. The tab bars are a `Tab` with selectable `TabItem`s, the action buttons are buttons named by their text that Invoke clicks, the NotchPanel is a group that expands and collapses, the data grids are named groups and the DBNavigator a toolbar of named buttons. A focus ring on every interactive own control, and the colours of a Windows contrast theme.
- Controls written in Delphi get an automation peer through virtual methods of `TWinUICustomControl`: `AutomationRole`, `AutomationPatterns`, `AutomationName` and the Invoke, Toggle, ExpandCollapse and Selection callbacks. `HighContrastOn` and `SystemColor` for contrast themes.
- XamlCodeGen warns about a button that shows no text and has no name for a screen reader (RW2003).

- Apps in several languages, without MSIX: `Strings\<language>\Resources.resw` in the project folder, `x:Uid` in XAML, and `resources.pri` built next to the exe by the post-build step (`scripts\Make-Pri.ps1`, with makepri.exe from the Windows SDK build tools that `Get-WindowsAppSDK.ps1` now downloads). New unit `RADWinUI.Resources`: `TWinUIResources.GetString` with fallback to the default language and to a default value. `TWinUIApp.Language` picks the language before `Run` or while the app runs, `TWinUIApp.RightToLeft` lays windows and dialogs out from the right for Arabic, Persian, Hebrew and Urdu.
- The texts of `RADWinUI.Dialogs` (OK, Cancel, Yes, No...) can come from the app's resources (`RADWinUI_OK` and so on), the resourcestrings stay the default.
- File > New > Other > Delphi Files > RADWinUI Resource File adds the texts of one language. The designer and the preview show the en-US texts of `x:Uid` elements. XamlCodeGen warns about an `x:Uid` without a key (RW2001) and a key no `x:Uid` uses (RW2002).
- `Deploy-App.ps1` ships `resources.pri`, merged with WinUI's own for a self-contained app. New projects pass their folder to the post-build step.
- Quill in English, German and Persian, with a language picker in its Settings.

- Several windows like VCL forms: `Close` with `OnCloseQuery` and `OnClose` (Free, Hide or None) also for the close button, `Hide`, `OwnerWindow` for tool windows, and `ShowModal` with a callback that gets `ModalResult`, without a message loop. `TWinUIApp.MainWindow`, `Windows`, `WindowCount` and `ShutdownMode` (MainWindow or LastWindow).
- Window position and state: `Left`, `Top`, `MaxWidth`, `MaxHeight`, `WindowState` (Normal, Minimized, Maximized, FullScreen, CompactOverlay), `Resizable`, `Minimizable`, `Maximizable`, `CenterOnOwner`, `SetIcon`, and `Placement` with `SavePlacement` and `RestorePlacement`.
- Title bar: `<Window TitleBar="Name">` and `UseTitleBar` make an element the title bar, WinUI's TitleBar control included. `SetTitleBarPassthrough` keeps elements of a title bar of your own clickable.
- `<Window>` also takes `MaxWidth`, `MaxHeight`, `WindowState`, `Resizable`, `Minimizable`, `Maximizable`, `AlwaysOnTop` and `WindowStartupLocation="CenterOwner"`.
- The designer shows WinUI's TitleBar as a look-alike with its icon, title, subtitle, back button and content. The real control crashed the docked renderer, and the IDE restarted the renderer without end (a blinking black Design view and a busy IDE). The IDE now stops after three renderer crashes in a row, even when each one answered first, and shows why in the Design view.
- New sample: Tempo, a radio player with WinUI's TitleBar, a tool window, a modal window, a compact overlay mini player, full screen and a remembered window placement.
- Pages: a `.xaml` file with a `<Page>` root and its `.pas` unit, like a window. A `<Frame>` is a `TWinUIPageFrame` (unit `RADWinUI.Pages`) that navigates between them: `Navigate(TPageClass, Parameter)` with any object, string, number or Boolean, `GoBack`, `GoForward`, `BackStack`, WinUI's page transitions, and `NavigatedTo`, `NavigatedFrom` and `NavigatingFrom` on the page, which can cancel and finish the navigation later with `Proceed`. A page with `KeepAlive` keeps its state.
- `AttachNavigationView` lets a NavigationView drive a frame: menu items name their page class in `Tag`, the selection follows navigation and the back button goes back.
- User controls: a `.xaml` file with a `<UserControl>` root and its `.pas` unit. Other XAML of the project uses it as `<local:Name/>` with any `using:` namespace, with its properties and events checked at build time and a typed field in the generated unit.
- File > New > Other > Delphi Files has RADWinUI Page and RADWinUI User Control. The designer and the preview open pages and user controls, and show the project's user controls as labelled frames.
- New sample: Crew, a team directory in a NavigationView with four pages, a page parameter, a page that keeps its state, a page that asks before it is left, and a user control used three times.
- An app with a NavigationView no longer crashes when it ends, and wrapping a NavigationView element whose wrapper class the app does not use no longer corrupts the heap.
- New unit `RADWinUI.Dialogs`: `ShowMessage`, `MessageDlg` and `InputQuery` on WinUI's ContentDialog, and `TWinUIOpenDialog`, `TWinUISaveDialog` and `TWinUIFolderDialog` on the Windows App SDK pickers, with VCL-style filters. The result arrives in a callback on the UI thread. Several dialogs requested at once open one after the other.
- New unit `RADWinUI.Notifications`: `TWinUINotification` shows Windows notifications with a title, text, images, buttons and text boxes, in apps with or without MSIX.
- `TWinUIApp.OnActivated` and `LaunchActivation` tell how the app was started: a normal launch with its arguments, files, a link or a notification click. `SingleInstance` hands a second start to the running app, which comes to the front. `RegisterFileTypes` and `RegisterProtocol` make Windows start the app for files and links.
- `TWinUIApp.Queue` runs code on the UI thread from any thread, `TWinUIApp.Terminate` ends the app, `TWinUIWindow.Active` is the window in use and `BringToFront` restores and activates a window.
- The projection includes `Windows.ApplicationModel.Activation`.
- New sample: Quill, a notes app that uses all of the above: the pickers for Open, Save as, Import and Export all, `MessageDlg` before closing an edited note, `InputQuery` to rename, reminders as notifications with a text box and buttons, and a single instance that Windows starts for `.qnote` files and `quill://` links.
- New sample: AppServicesDemo, one window with a button for each dialog, picker, notification and activation service, and a log of every result.

- Windows App SDK 2.6.5: RADWinUI now builds against the current stable release, so apps need the Windows App Runtime 2.6. `scripts\Get-WindowsAppSDK.ps1 -InstallRuntime` downloads the new packages and installs the runtime.
- The projection covers the whole Windows App SDK, not only the UI: `Microsoft.Windows.*` (app lifecycle, app notifications, file and folder pickers, resources, on-device AI and the rest), `Microsoft.Graphics.Imaging`, and the Windows types these APIs use: `Windows.Storage.*`, `Windows.Graphics.Imaging` and `Windows.ApplicationModel.DataTransfer`. Every existing type keeps its name.
- About 30 members of the wrapper classes now take or return these types instead of `IInspectable`, for example `BitmapSource.SetSource` takes an `IRandomAccessStream` and `DragEventArgs.Data` returns an `IDataPackage`. Code that passed an `IInspectable` needs a cast such as `Stream as IRandomAccessStream`.
- WinMDGen has `--extra-namespace` for namespaces whose types never take a plain name from the UI namespaces, and skips namespaces that are package internals.

- New sample: Data Controls, customers and their orders in a FireDAC data module, shown and edited with the data controls: a grid with a navigator, a form for the current customer, the orders as a master/detail grid you can edit and every customer as a tile. It follows the Windows theme and has a transparency slider.
- New Tool Palette category Data Controls with 17 data-aware controls (unit `RADWinUI.DBControls`, XAML prefix `rw:`) that bind to a Delphi `TDataSource` like the VCL's Data Controls: `TWinUIDBGrid`, `TWinUIDBNavigator`, `TWinUIDBText`, `TWinUIDBEdit`, `TWinUIDBMemo`, `TWinUIDBImage`, `TWinUIDBListBox`, `TWinUIDBComboBox`, `TWinUIDBCheckBox`, `TWinUIDBRadioGroup`, `TWinUIDBLookupListBox`, `TWinUIDBLookupComboBox`, `TWinUIDBRichEdit` and `TWinUIDBCtrlGrid`, plus `TWinUIDBDatePicker`, `TWinUIDBNumberBox` and `TWinUIDBToggleSwitch`. Any dataset works, such as FireDAC or `TClientDataSet`.
- In XAML, `DataSource` is the name of a `TDataSource`: a published field of the window or a component of a data module, also written as `Module.Source`. In code, the `DataSource` property takes the `TDataSource` itself. The Object Inspector offers the data sources and fields it finds in the project's `.dfm` files.
- New sample: Action Buttons, one see-through window that shows all six action buttons, with accent colours, Play all and a transparency slider. It follows the Windows theme.
- New Tool Palette category Action Buttons with six ready-made animated buttons (unit `RADWinUI.ActionButtons`, XAML prefix `rw:`): `TWinUIHoldButton` (hold to confirm), `TWinUISendButton` (a paper plane flies off), `TWinUIConfettiButton` (a confetti burst), `TWinUICopyButton` (copies its text, with a check and a tooltip), `TWinUIShineButton` (a shine sweep with sparkles) and `TWinUISlideButton` (slide to confirm). Each has a `Text`, one event and `Play` to run its effect from code.
- New Tool Palette category Tab Bars with six ready-made animated tab bars (unit `RADWinUI.TabBars`, XAML prefix `rw:`): `TWinUISlidingPillTabBar`, `TWinUILiquidBulgeTabBar`, `TWinUIFloatingNotchTabBar`, `TWinUIIconFillTabBar`, `TWinUIExpandingLabelTabBar` and `TWinUIBubbleFloatTabBar`. Drop one and it shows four tabs right away.
- The tabs are one `Items` text, `Label:Icon` separated by commas. In the Object Inspector its `...` button opens an editor to add, remove and reorder tabs and pick each icon from a grid.
- `Pages` names one element per tab and shows the selected tab's element, so switching pages needs no code. `SelectionChanged` fires for anything else.
- New sample: Tab Bars, one see-through window that shows all six tab bars, with accent colours, speed, labels, a tour and a transparency slider. It follows the Windows theme.
- A `Transparent` backdrop on a window with a normal frame shows the desktop. Windows painted the title bar colour behind it before.
- On a light `Background` the tab bars pick darker colours for the selected tab by themselves.
- Controls written in Delphi can give a property its own Object Inspector editor (`TWinUICustomType.SetEditor`).
- The designer has a context menu: Undo, Redo, Cut, Copy, Paste, Delete, Select Parent, Bring to Front, Send to Back, View Source and Split View, then the commands of the right-clicked control (its default event handler, Add Row and Add Column on a Grid, Orientation on a StackPanel, Add item on TabView, NavigationView, lists, ComboBox, MenuBar, RadioButtons and Pivot, Edit Items... on a tab bar, Edit Text...).
- Split View shows the XAML code and the live designer side by side, the designer in the docked preview panel. Selection and edits follow both ways.
- Ctrl+X cuts and Esc selects the parent in the designer, the Menu key and Shift+F10 open its menu.
- Ctrl+Arrow moves the selected control by one pixel, Ctrl+Shift+Arrow by eight, in a Grid or a Canvas. A row of key presses is one undo step.
- Alignment guides like the VCL designer's: blue lines while a control is dragged or moved with the keys, a drag snaps to them (Alt places it freely).
- In Split View the Structure view shows the design tree while the designer has the focus.
- The designer's dialogs follow the IDE theme: the Edit Text box, the tab items editor, the RADWinUI messages and the File > New messages.

## 1.0.0 (30 Oct 2026)

- Overlay windows: `WindowStyle` Overlay (no frame, always on top, out of Alt+Tab and the taskbar), a `Transparent` backdrop whose window is see-through, `Dock`, `ClickThrough` with `HitTestElement`, and `ShowActivated`, also as `<Window>` attributes.
- Controls written in Delphi: `TWinUICustomControl` (unit `RADWinUI.CustomControls`) makes a Delphi class a XAML element with dependency properties, a template and events.
- New Tool Palette category Overlay with RADWinUI's own controls (unit `RADWinUI.Controls`, XAML prefix `rw:`): `TWinUINotchPanel`, `TWinUIGlowTile`, `TWinUIHotKey` and `TWinUIMediaSession`.
- `TWinUINotchPanel.AttachedEdge` (Top, Bottom, Left, Right): a notch can hang from any screen edge, its pill stands upright on the side edges and the panel opens away from the edge.
- `TWinUIGlowTile` with a see-through `Background` shows what is behind it, the glow stays around its edge. Opaque tiles look as before.
- XamlCodeGen, the designer and the preview know the `rw:` controls. Dropping one declares `xmlns:rw` on the window.
- The projection includes `Windows.Media.Control`, the media sessions of the PC.
- New folder `community`, "Made with RADWinUI": apps that people build with RADWinUI and share as source, with screenshots, under clear rules for safety, usefulness and review. `community\Community.groupproj` builds them, and the release checks that it does.
- Notch, a desk companion that hangs from an edge of the screen, is the first community app. Its panel shows widgets you pick, edit inside the notch and reorder by dragging: installed apps, live Claude Code and Codex activity with usage limits, remote desktops, the calendar, links, notes, the music playing on the PC and a focus timer.
- Windows show the program icon, and new projects get the RAD Studio icon.
- The File > New wizards use themed dialogs, and new projects call the shared build scripts like the samples.
- Structure view fixes: no access violation when a node is clicked, nodes stay until the IDE has rebuilt its tree, and the 32-bit IDE keeps its focus.
- No platform warning for `RegisterExpectedMemoryLeak` when custom controls are compiled.
- Documentation: Overlay windows in the framework API, the Overlay controls and controls written in Delphi in CUSTOM-CONTROLS, and a pull request template for community apps.

## 0.9.3

- Every sample has a `.dproj` and is in `samples\RADWinUISamples.groupproj`. Build events call `scripts\RADWinUI-PreBuild.cmd` and `scripts\RADWinUI-PostBuild.cmd`, and a sample moved out of the repository finds RADWinUI through `RADWINUI_ROOT`.
- Windows have a `Transparency` property, `SystemTransparency` and `BindTransparencySwitch`: Gallery, Luma, Greeter and Lucent have a Transparency switch.
- `Test-Gallery.ps1`, `Test-Luma.ps1` and `Test-Samples.ps1` take `-Monitor offscreen` too.
- New sample: Lucent, an app publishing studio with frosted glass, eight animated pages, live simulated data and a drag-and-drop release board.
- New unit `RADWinUI.Motion`: entrance, exit, drift, reveal, grow, sweep, hero, lift and pulse animations that run on the compositor.
- A published property that returns a view model or a bindable list now passes its own bindable to XAML, so nested `{Binding}` paths follow its changes.
- New sample: Haven, a bento-style savings dashboard that follows the Windows theme and accent colour, with two-way bound toggles and a goals checklist.
- `RADWINUI_TEST_MONITOR=offscreen` runs a test window outside every monitor, for machines with one screen.
- The 32-bit IDE can install RADWinUI: one package per IDE, `RADWinUIWizard` (64-bit IDE) and `RADWinUIWizard32` (32-bit IDE).
- One project group per IDE: `RADWinUI.groupproj` (64-bit IDE) and `RADWinUI32.groupproj` (32-bit IDE), so each shows only its own package.
- Repository cleanup for publishing: the Python XamlCodeGen, the early prototypes and internal notes are gone, the generator's tests are Delphi programs.
- New README, logo, screenshots, CONTRIBUTING and this changelog.
- WinMDGen is a Delphi console program too, so the repository has no Python left, it regenerates `src\Generated` byte for byte as before.

## 0.9.3-rc.5 (21 Oct 2026)

- Source-only releases: `RADWinUI.groupproj` builds the XAML code generator, the preview host and the IDE package on your machine, no unsigned binaries ship.
- `samples\RADWinUISamples.groupproj` builds Gallery and Luma, their pre-build events use `bin\XamlCodeGen.exe`.

## 0.9.3-rc.4 (21 Oct 2026)

- XamlCodeGen is a native Delphi tool, `bin\XamlCodeGen.exe`: no Python needed.
- Apps no longer crash after their window closes: the WinUI DLLs stay loaded until the process ends.
- A native crash writes a report and a minidump to `%LOCALAPPDATA%\RADWinUI\Crashes`.

## 0.9.3-rc.3 (21 Oct 2026)

- Curated Tool Palette: 69 controls in nine categories, `TWinUIButton`-style names, own icons.
- Structure view shows control icons, `.xaml` files open in Design and get XML colouring.
- `Deploy-App.ps1` never deletes folders it did not write and can deploy self-contained, with the Windows App Runtime inside.
- Image cache and event-handler fixes in the Object Inspector, RADWinUI on the splash screen, sample rows at design time.

## 0.9.3-rc.1 and rc.2 (19 Oct 2026)

- Visual designer integrated in the XAML editor: Design view, F12, Tool Palette drag and drop, copy and paste, delete, undo and redo.
- Native Object Inspector with Properties and Events tabs, Structure view, F9 and Ctrl+F9 from Design.
- New samples: Luma and Gallery with 30 controls.
- Release packaging with provenance and checksums.

## 0.9.2 and 0.9.1 (18 Oct 2026)

- Live preview pushes designer events, free placement in Grid and Canvas.
- Docked preview, deployment notes for the Windows App Runtime.
- Second-PC install, build, preview and designer check passed on 0.9.1.

## 0.9.0 (17 Oct 2026)

- First release: projection generator, runtime and framework, XAML with build-time checks and data binding, File > New wizards, live preview and a first designer.
