# XAML reference

What a RADWinUI window, page or user control `.xaml` may contain, what the build checks, and what the preview and designer do with it. The tool is `tools\XamlCodeGen` (details in [tools-XamlCodeGen.md](tools-XamlCodeGen.md)), the build stops on every rule below with the file, the line and the reason.

## A window file

![Gallery's MainWindow.xaml in the Code view](images/xaml-code-view-dark.png)

```xml
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        mc:Ignorable="d"
        x:Class="TMainWindow"
        Title="Counter" Width="480" Height="320" WindowStartupLocation="CenterScreen"
        DataContextType="TMainViewModel">
    <StackPanel Spacing="16" Padding="32">  <!-- exactly one content element -->
        ...
    </StackPanel>
</Window>
```

| Rule | Why |
| --- | --- |
| The root is `<Window>` with `x:Class="TName"` | XamlCodeGen writes `TNameBase` into `<File>.Xaml.pas`, your `TName` in `<File>.pas` inherits it |
| One content element | a WinUI window has one `Content` |
| `<Window>` attributes: `Title`, `Width`, `Height`, `MinWidth`, `MinHeight`, `MaxWidth`, `MaxHeight`, `Backdrop` (None, Mica, MicaAlt, Acrylic, Transparent), `ExtendsContentIntoTitleBar`, `TitleBar` (the x:Name of the title bar element), `WindowStartupLocation` (Manual, CenterScreen, CenterOwner), `WindowState` (Normal, Minimized, Maximized, FullScreen, CompactOverlay), `Resizable`, `Minimizable`, `Maximizable`, `AlwaysOnTop`, `WindowStyle` (Normal, Overlay), `Dock` (None, TopCenter, TopLeft, TopRight, BottomCenter), `ClickThrough` (None, Background), `ShowActivated`, `DataContextType` | WinUI's `Window` takes no other XAML attributes, these become `TWinUIWindow` properties (overlay windows: [FRAMEWORK-API.md](FRAMEWORK-API.md#overlay-windows)) |
| `x:Name` must not hide a window member (`Title`, `Content`, `Width`, `Show`, ...) or be a Pascal keyword | each name becomes a field of the base class |
| `x:Name` is unique | same |

## Page and user control files

A page has a `<Page x:Class="TName">` root, a user control a `<UserControl x:Class="TName">` root, each with its `.pas` unit, made with File > New > **RADWinUI Page** and **RADWinUI User Control**. XamlCodeGen writes `TNameBase` like for a window: a field per `x:Name`, the event wiring, and for a user control its registration. See [FRAMEWORK-API.md](FRAMEWORK-API.md#pages-and-navigation-radwinuipages).

| Rule | Why |
| --- | --- |
| `<Page>` keeps its own attributes (`Background`, `NavigationCacheMode` is ignored, use `KeepAlive`), and an event of the page itself such as `Loaded="PageLoaded"` is wired to the page | the whole page is loaded as it is written |
| `<UserControl>` takes only `x:Class` and one content element | its look is its content, set sizes and colours there |
| `DataContextType` works on `<Page>` like on `<Window>` and gives a `ViewModel` property, not on `<UserControl>` | a user control binds to the DataContext of the place that uses it |
| `x:Name` must not hide a member of the page or the user control (`Frame`, `Content`, `Background`, the user control's own properties, ...) | each name becomes a field |
| A `<Frame>` in any XAML is a `TWinUIPageFrame` | it navigates between the project's pages |

## The project's user controls

Any `using:` namespace declared on the root refers to the project's user controls: the `.xaml` files with a `<UserControl>` root in the same folder.

```xml
<Page ... xmlns:local="using:MyApp" x:Class="THomePage">
    <local:PersonCard x:Name="AdaCard" PersonName="Ada Lovelace" Opened="CardOpened"/>
</Page>
```

The element gets a field of the user control's class, its unit is added to the uses clause, and its events take `(Sender: TObject; const E: TWinValue)` or `(Sender: TObject)`. The build stops on an element that is not a user control of the project (`<Nope> is not a user control of this project`), on an attribute that is neither one of its properties or events nor a `ContentControl` property, and on a user control that contains itself.
## Texts in several languages

`x:Uid="Name"` takes the element's texts from `Strings\<language>\Resources.resw`: `Name.Text`, `Name.Content`, `Name.PlaceholderText`, `Name.Header` and any other property, `Name.[using:Microsoft.UI.Xaml.Automation]AutomationProperties.Name` for an attached one. The app shows the language of `TWinUIApp.Language`, the designer and the preview the en-US texts. See [Languages](FRAMEWORK-API.md#languages-radwinuiresources).

## Names for screen readers

A control that shows text needs nothing more. An icon-only button needs `AutomationProperties.Name` (a ToolTip or an `x:Uid` with a name works too), a list or a tab bar is clearer with one. XamlCodeGen warns about a button that has none (RW2003). See [Accessibility](FRAMEWORK-API.md#accessibility).

## Default window appearance

Give a normal window's root panel a theme resource background:

```xml
<Grid RequestedTheme="Default"
      Background="{ThemeResource ApplicationPageBackgroundThemeBrush}">
    ...
</Grid>
```

This paints the window surface using its current light/dark theme. The new-window
templates also set `AppWindow.TitleBar.PreferredTheme` to
`TWinUITitleBarTheme.UseDefaultAppMode` in Pascal. With no application theme
override, the default comes from Windows. For a Mica/Acrylic window, use
`Background="Transparent"` to expose the backdrop instead, see the Gallery and
Luma samples.

## Events

| Written as | Handler |
| --- | --- |
| `<Button x:Name="OkButton"/>` and a published `OkButtonClick` | wired by name: `<x:Name><Event>` |
| `<Button Click="SaveClick"/>` | the published `SaveClick` must exist when `<File>.pas` is there |

A handler is `(Sender: TObject; E: <args class>)` or `(Sender: TObject)`, the args class is the event's (`TWinUIRoutedEventArgs` for `Click`). Event attributes are removed from the XAML the app loads, because `XamlReader.Load` rejects them.

## RADWinUI's own controls

`xmlns:rw="using:RADWinUI.Controls"` on `<Window>` makes RADWinUI's own controls available as `<rw:NotchPanel>`, `<rw:GlowTile>`, `<rw:HotKey>`, `<rw:MediaSession>`, the tab bars such as `<rw:SlidingPillTabBar>`, the action buttons such as `<rw:SlideButton>`, the data controls such as `<rw:DBGrid>`, the text fields such as `<rw:OtpCodeField>`, the swipe actions such as `<rw:UndoSwipeList>`, the pagers such as `<rw:ClassicPager>`, the progress steps such as `<rw:CheckoutSteps>`, and the Theming components `<rw:Styler>` and `<rw:StyleBook>`. They get typed fields and event wiring like WinUI's controls, their events take `(Sender: TObject; const E: TWinValue)` or `(Sender: TObject)`, and an unknown `rw:` element stops the build. See [CUSTOM-CONTROLS.md](CUSTOM-CONTROLS.md).

## Accessing designer controls from Pascal

The **Name** shown in Delphi's Object Inspector is the field name in your window class.
For example, `<ColorPicker x:Name="ColorPicker1"/>` generates a typed
`ColorPicker1: TWinUIColorPicker` field in `MainWindow.Xaml.pas`. Use
`ColorPicker1.Color` inside `TMainWindow` methods, a control named `cp` is accessed
as `cp.Color`. Do not edit the generated unit yourself.

Palette insertions assign unique names such as `Button1` and `ColorPicker1`.
The IDE regenerates the base unit from its current XAML and Pascal buffers after
designer edits, and before navigating to a generated event handler. The build
still regenerates it as usual. Invalid XAML keeps the last generated version,
generation errors are recorded in `%TEMP%\RADWinUI\ide.log`.

Double-click a designer control to create or open its default event: `Click`
for buttons, `ColorChanged` for a color picker, and the corresponding change
event for text, selection and value controls. The Events tab can select any
other event.

Colors are `TWinUIColor` records (from `RADWinUI.Xaml`). For example:

```pascal
procedure TMainWindow.Button1Click(Sender: TObject; E: TWinUIRoutedEventArgs);
var
  Red: TWinUIColor;
begin
  Red.A := 255;
  Red.R := 255;
  Red.G := 0;
  Red.B := 0;
  ColorPicker1.Color := Red;
end;
```

The current generated `TWinUIColorHelper` does not expose a static `FromArgb`
method. Use the color record above.

## Bindings

| Written as | Checked against |
| --- | --- |
| `{Binding Path}` in the window | published properties of `DataContextType` (in its own unit) |
| `{Binding Path}` inside `<DataTemplate x:DataType="TItem">` | published properties of `TItem` |
| `Converter={StaticResource Name}` | built-ins (`BoolToVisibility`, `InverseBoolToVisibility`, `Format`), `TWinUIApp.RegisterConverter('Name', ...)` in the project's sources, or an `x:Key` in the XAML |
| `ConverterParameter` of `Format` | a Delphi format string with one `%s` |

An element that sets its own `DataContext` stops the checks below it. Template content creates no fields and no event wiring.

## Design-time values

`d:<Property>="value"` (with `mc:Ignorable="d"` on the root) is shown by the designer instead of the property's binding or value. XamlCodeGen removes design-time attributes and entire design-time element subtrees before checking fields, bindings and handlers, so the app never sees them. In the designer, a bound `Text`, `Content`, `Header` or `PlaceholderText` without a `d:` value shows its binding path (`{Summary}`).

### Sample rows in lists

Use inline `d:ListView.Items`, `d:GridView.Items`, `d:ListBox.Items` or
`d:ComboBox.Items`. This follows the inline Items pattern in Microsoft's
[design-time data guidance](https://learn.microsoft.com/en-us/visualstudio/xaml-tools/xaml-designtime-data?view=visualstudio).
Keep the usual `xmlns:d`, `xmlns:mc` and `mc:Ignorable="d"` declarations on the root.

```xml
<ListView x:Name="People" ItemsSource="{Binding People}">
    <d:ListView.Items>
        <x:String>Alex Morgan</x:String>
        <x:String>Bea Chen</x:String>
    </d:ListView.Items>
    <ListView.ItemTemplate>
        <DataTemplate>
            <TextBlock Text="{Binding Name}" d:Text="{Binding}"/>
        </DataTemplate>
    </ListView.ItemTemplate>
</ListView>
```

The designer blanks the owning control's `ItemsSource` attribute and loads the
sample Items. A template can use `d:Text="{Binding}"` to show a sample string,
or a literal `d:Text` for another field. Visual items work too. Clicking a sample
row selects its real list, sample descendants are excluded from Structure and
the Object Inspector control selector. Their names and event attributes do not
become Pascal fields or handlers. Source line/column positions remain intact.

Use this with an `ItemsSource` attribute or a list populated by Pascal. Do not
combine it with real inline Items or an `ItemsSource` property element.
`d:ItemsSource` attribute data, WPF `x:Array`, external design-data files and
automatic mock Pascal objects are not supported. See `samples\Contacts` for a
complete example whose preview rows differ from its real application data.

## Preview and designer

### AI in the XAML editor

The Code view of a `.xaml` file uses the IDE's AI engine: the plugin chosen for
the editor in the IDE's AI options (Claude, OpenAI, Gemini or Ollama), else the
first enabled one. Every request carries the Tool Palette's controls with their
`rw:` prefix, the project's user controls, the `x:Name`s in use and the rules of
this page.

- **Suggestions while typing.** On a line still being typed, a start tag such
  as `<Butt` or `<Button Cont`, a short pause (250 ms by default) sends the
  engine the line, the elements whose names fit it and a few lines around, and
  its answer shows as dimmed ghost text after the cursor, up to the end of the
  line. Empty lines and finished elements get no suggestion: use Complete XAML
  with AI there. **Tab** inserts it as one undoable edit, **Esc** or
  moving the cursor dismisses it, and typing its next characters keeps the rest.
  The lines of a longer suggestion cover the lines below until Tab or Esc. One
  request is out at a time, and an answer that arrives after the text changed is
  dropped, unless the line typed since still leads to it: then it shows at
  once, as it does when you delete back into it. Element and attribute names in an answer are checked against the
  XAML metadata and written as XAML spells them, the part already typed
  included (`<butt` and Tab gives `<Button ...`). An answer with an element
  that does not exist is not offered. Tools > Options > Third Party >
  **RADWinUI** turns the suggestions off or changes the pause, and saves each
  change at once.
- **Create XAML with AI.** **Ctrl+Alt+Space** (or **Tools > RADWinUI > Create
  XAML with AI...**, or the editor's right-click menu) opens a prompt bar over
  the IDE. Describe the UI ("a login form with email, password, remember me and
  a sign-in button") and press Enter: the engine gets the description, the whole
  file and the rules, and its XAML goes in at the cursor, over the selection, or
  as children of the panel the cursor is in, indented like the file, as one
  undoable edit. The bar shows the progress and any error; Esc cancels. Shift+Enter
  adds a line, Up and Down recall earlier prompts. Enter on an empty bar
  completes the XAML at the cursor instead. Lines selected in the editor go into
  the bar, so you can say what to make of them, and the answer replaces them
  (Tools > RADWinUI > Settings..., "Copy the selected XAML into the prompt").
- **An image with the prompt.** Paste a screenshot or a sketch into the bar
  (**Ctrl+V**), drop an image file on it, or press **Capture** for the
  designer's own picture of the file (nothing else on the screen goes along).
  It shows as a thumbnail; its **x** removes it. Draw arrows or notes over a
  captured design in Paint, paste it back and say what to change ("make this
  card like the left one"). The model gets the image, your words and the
  current XAML, and its answer is checked and placed like any other. To change
  the whole layout, select it first: the answer replaces the selection. The
  IDE's AI engine takes text only, so a prompt with an image goes straight to
  the vision model chosen in Tools > Options > Third Party > **RADWinUI**
  (OpenAI, Anthropic, Google Gemini, or Ollama on this PC), with its own API
  key, stored encrypted for your Windows account. That call is under your own
  agreement with the provider, not RAD Studio's AI terms. **Test** next to the
  key checks the setup. Prompts without an image keep using the IDE's engine.

Kai's ghost text does not cover `.xaml` files, and Kai does not offer its engine
to other packages, so these use the IDE's own AI engine (`ToolsAPI.AI`).

### Comments

**Ctrl+/** comments the current line, or each selected line, out:
indentation + `<!-- ` + the line + ` -->`. When every selected line is a
comment (or the lines are one comment), it takes the markers away. Empty lines
are skipped; a line that holds `--` stays as it is, because a XAML comment cannot
contain it, and Messages names it. It is one undoable edit, and the selection
stays on the same lines. In Pascal files Ctrl+/ stays the IDE's own. The key is Ctrl with the key
that types "/" in the current keyboard layout, Ctrl+Shift+7 on Turkish Q for
example, and the code editor's context menu has **Toggle XAML Comment** too.

### Keyboard and Structure

<img src="images/structure-view-dark.png" alt="The element tree with icons in the Structure view" width="260" />

In Design, **Ctrl+click** adds a control to the selection or takes it out,
**Ctrl+drag** draws a marquee that selects the children of the panel it starts in
that it touches, and **Ctrl+A** selects the children of the selected control's
panel (or of the window's content). The first control is the one the Object
Inspector shows; a change there goes to every selected control. Delete, Cut,
Copy, Paste and Ctrl+Arrow act on all of them as one undoable edit. Dragging one
of the selected controls moves them all by the same offset, each in its own Grid
or Canvas, as one undoable edit, and they stay selected. A drag that starts on a
control outside the selection selects and moves that control alone.

In Design, **Delete** removes the selected control with one undoable XAML edit.
**Ctrl+Z** undoes the edit, and **Ctrl+Y** or **Ctrl+Shift+Z** redoes it. These
commands use the XAML editor's own history, including property, layout, insertion
and movement edits. The Window and its required root content are protected from
deletion. **Ctrl+X** cuts the selected control, **Esc** selects its parent.
**Ctrl+Arrow** moves it by one pixel in a Grid or Canvas, **Ctrl+Shift+Arrow** by
eight. Blue guide lines show when its edges or centre line up with a neighbour or
its panel, a drag snaps to them (hold Alt to place it freely).

Hold the mouse over a control in Design and a tooltip shows, like the VCL designer's: its
`x:Name` and Delphi class (`SaveButton: TWinUIButton`), its origin in its parent and its size,
its Grid cell when it is in a Grid, and its line and column in the XAML. **Ctrl+Alt+Space** in
Design opens Create XAML with AI for the designed file.

Right-click a control for the designer's menu, the same commands plus Bring to
Front, Send to Back, View Source, Split View and the control's own commands, such
as Add Row on a Grid or Add TabViewItem on a TabView. Every command is one
undoable XAML edit.

RAD Studio's existing **Structure** view shows the Window and its visual control
hierarchy while Design is active. Clicking a tree item selects that control and
its Properties, clicking the designer selects the corresponding tree item.
Double-clicking a tree item opens its default event. Delete and undo/redo also
work with Structure focused. Template and resource contents are omitted from this
visual hierarchy.

### Align

Direct children of a **Grid** expose an **Align** drop-down in Delphi's Object Inspector:

| Value | Layout |
| --- | --- |
| `alNone` | Free positioning with Left/Top alignment |
| `alTop`, `alBottom` | Full-width horizontal strips |
| `alLeft`, `alRight` | Vertical strips between the top and bottom strips |
| `alClient` | Fills the remaining center area |

For example, put a sidebar and an editor in the same Grid. Set the sidebar's
Width to 240 and Align to `alRight`, set the editor's Align to `alClient`.
The sidebar reserves space and the editor fills the rest as the window resizes.
Controls dock from their respective edges in XAML child order.

Align writes normal [WinUI Grid rows and columns](https://learn.microsoft.com/en-us/windows/apps/develop/ui/layout-panels),
with Auto-sized edge tracks and a star-sized center. It resets the selected
control's placement Margin and clears explicit Width/Height on stretched axes.
The generated definitions are marked by `RADWinUI Align` comments in the original
XAML. The compiled app uses the same native layout without a custom panel or
runtime alignment engine. A Grid with custom row/column definitions is preserved,
use a nested Grid for Align in that case. Multiple `alClient` controls share the
center cell, so use a nested layout to arrange them individually.

### Rendering and edits

- The preview loads the same XAML text as the editor, with event attributes, `x:Class`, `x:DataType` and `DataContextType` blanked and `<Window>` turned into a `Grid`, error lines are those of the file.
- Elements without `x:Name` get a `Tag="__rwN"` (or `Name="__rwnN"` when they have their own `Tag`) in the preview only, so a click finds their start tag.
- The designer edits the text: one attribute (property grid), one element inserted, moved or deleted (toolbox click or drag, element drag, Delete). Formatting, comments and attribute order elsewhere stay as they are. Drops go into a `StackPanel` (by position, at the insertion line) or, placed where dropped, into a `Grid` (cell under the point, `Margin` with Left/Top alignment) or a `Canvas` (`Canvas.Left`/`Canvas.Top`). New windows from the wizard have a Grid root.
- Double-clicking an IDE Tool Palette item inserts it immediately near the selected element, or near the surface's top-left when nothing is selected. Palette drags use OLE text data received by the isolated WinUI overlay, following the [Windows drag-and-drop API](https://learn.microsoft.com/en-us/windows/apps/develop/data/drag-and-drop), the IDE still applies the resulting XAML edit.
- Not in the designer: templates and styles, animations, custom controls in the toolbox.
