program StylerTest;

(*
  Checks the Theming components (RADWinUI.Styler): the Styler merges its
  dictionary into the app's resources, gives windows its theme, fills and
  follows its pickers, recolours {ThemeResource} brushes when the preset, the
  theme or the accent changes, uses a StyleBook for Preset Custom, sets the
  corners (of the controls on screen too), makes the page see-through over a
  backdrop, goes back to Fluent while its StyleBook is out of the window (deleted
  in the designer) and takes it again when it is back (undo), remembers the user's choice and takes everything away again when it
  is gone. The window opens where RADWINUI_TEST_MONITOR puts test windows.
*)

{$APPTYPE CONSOLE}

uses
  Winapi.Windows,
  System.SysUtils,
  RADWinUI.Interop.Core,
  RADWinUI.Abi,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Forms,
  RADWinUI.CustomControls,
  RADWinUI.Styler;

type
  TTestWindow = class(TWinUIWindow)
  private
    FTimer: TWinUITimer;
    FStep: Integer;
    FFailures: Integer;
    FChanges: Integer;
    FMergedBefore: Integer;
    FToggleBefore: Cardinal;
    FBook: IUIElement; // the StyleBook while it is out of the tree
    FNewButton: IControl; // a Button made after the corners changed
    procedure Check(AOk: Boolean; const AWhat: string);
    procedure Step(Sender: TObject);
    function Styler: TWinUIStyler;
    function ProbeRgb(const AName: string): Cardinal;
    function ResourceRgb(const ATheme, AKey: string): Cardinal;
    function ResourceAlpha(const ATheme, AKey: string): Integer;
    function Corner(const AName: string): Double;
    function MergedCount: Integer;
    function SolidBrush(ARgb: Cardinal): TWinUISolidColorBrush;
    procedure StyleChanged(Sender: TObject; const E: TWinValue);
  public
    constructor Create; override;
    destructor Destroy; override;
    class procedure Failed(Sender: TObject; E: Exception);
  end;

const
  ContentXaml =
    '<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" ' +
    'xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" xmlns:rw="using:RADWinUI.Controls" ' +
    'Background="{ThemeResource ApplicationPageBackgroundThemeBrush}">' +
    '<StackPanel Spacing="8" Padding="12">' +
    // Before the Styler in the XAML: found again once the Styler is in
    '<Border x:Name="AccentProbe" Width="40" Height="20" Background="{ThemeResource StylerAccentBrush}"/>' +
    '<Border x:Name="WinUIProbe" Width="40" Height="20" Background="{ThemeResource AccentFillColorDefaultBrush}"/>' +
    '<ComboBox x:Name="ThemeBox"/>' +
    '<ComboBox x:Name="PresetBox"/>' +
    '<Button Style="{StaticResource AccentButtonStyle}" Content="Accent"/>' +
    '<ToggleSwitch IsOn="True"/>' +
    '<Button x:Name="CornerButton" Content="Corners"/>' +
    '<Button x:Name="OwnCornerButton" Content="Own corners" CornerRadius="4"/>' +
    '<Border x:Name="CardProbe" Width="40" Height="20" CornerRadius="{ThemeResource StylerCardCornerRadius}"/>' +
    '</StackPanel>' +
    '<rw:Styler x:Name="AppStyler" Theme="Dark" Preset="Lagoon" ThemePicker="ThemeBox" PresetPicker="PresetBox"/>' +
    '<rw:StyleBook x:Name="Harbour" Title="Harbour" AccentLight="#0F6E8C" AccentDark="#38BDF8" ' +
    'BaseDark="#0B1A22" BaseLight="#F0F6F8" CornerSize="12" Overrides="Dark:StylerInfoBrush=#FF123456"/>' +
    '</Grid>';

  RememberXaml =
    '<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" ' +
    'xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" xmlns:rw="using:RADWinUI.Controls">' +
    '<rw:Styler x:Name="AppStyler" Theme="Dark" Preset="Fluent" RememberChoice="True"/>' +
    '</Grid>';

  PlainXaml =
    '<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" ' +
    'xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml">' +
    '<Border x:Name="WinUIProbe" Width="40" Height="20" Background="{ThemeResource AccentFillColorDefaultBrush}"/>' +
    '</Grid>';

function Rgb(const AColor: RADWinUI.Abi.Color): Cardinal;
begin
  Result := (Cardinal(AColor.R) shl 16) or (Cardinal(AColor.G) shl 8) or AColor.B;
end;

{ TTestWindow }

class procedure TTestWindow.Failed(Sender: TObject; E: Exception);
begin
  Writeln('  [failed] ', E.ClassName, ': ', E.Message);
  Flush(Output);
  ExitProcess(1);
end;

constructor TTestWindow.Create;
begin
  inherited;
  Title := 'Styler test';
  Width := 480;
  Height := 420;
  Writeln('Styler');
  // A clean start: no choice kept from an earlier run
  RegDeleteKey(HKEY_CURRENT_USER, 'Software\StylerTest\Styler');
  FMergedBefore := MergedCount;
  // A lookup falls back to WinUI's own resources: what a key gives without a Styler
  FToggleBefore := ResourceRgb('Dark', 'ToggleSwitchFillOn');
  Check(FMergedBefore > 1, 'the base dictionary is in the app''s resources before any Styler');
  LoadContent(ContentXaml);
  Check(Styler <> nil, 'XAML with rw:Styler and rw:StyleBook loads');
  Styler.OnStyleChanged := StyleChanged;
  FTimer := TWinUITimer.Create;
  FTimer.Interval := 400;
  FTimer.OnTimer := Step;
  FTimer.Enabled := True;
end;

destructor TTestWindow.Destroy;
begin
  FTimer.Free;
  inherited;
  if FFailures > 0 then
    ExitCode := 1;
end;

procedure TTestWindow.Check(AOk: Boolean; const AWhat: string);
begin
  if AOk then
    Writeln('  [ok] ', AWhat)
  else
  begin
    Writeln('  [failed] ', AWhat);
    Inc(FFailures);
  end;
end;

procedure TTestWindow.StyleChanged(Sender: TObject; const E: TWinValue);
begin
  Inc(FChanges);
end;

function TTestWindow.Styler: TWinUIStyler;
begin
  Result := FindElement<TWinUIStyler>('AppStyler');
end;

function TTestWindow.ProbeRgb(const AName: string): Cardinal;
var
  Probe: TWinUIBorder;
  Solid: ISolidColorBrush;
begin
  Result := $FFFFFFFF;
  Probe := FindElement<TWinUIBorder>(AName);
  if (Probe <> nil) and Supports(TWinUIObject.IntfOf(Probe.Background, IInspectable), ISolidColorBrush, Solid) then
    Result := Rgb(Solid.Color);
end;

// The uniform CornerRadius of a control or a Border, -1 when the corners differ
function TTestWindow.Corner(const AName: string): Double;
var
  Element: TWinUIFrameworkElement;
  Control: IControl;
  Border: IBorder;
  Radius: CornerRadius;
begin
  Result := -1;
  Element := FindElement<TWinUIFrameworkElement>(AName);
  if Element = nil then
    Exit;
  if Supports(TWinUIObject.IntfOf(Element, IInspectable), IControl, Control) then
    Radius := Control.CornerRadius
  else if Supports(TWinUIObject.IntfOf(Element, IInspectable), IBorder, Border) then
    Radius := Border.CornerRadius
  else
    Exit;
  if (Radius.TopLeft = Radius.TopRight) and (Radius.TopLeft = Radius.BottomRight) and
    (Radius.TopLeft = Radius.BottomLeft) then
    Result := Radius.TopLeft;
end;

function TTestWindow.SolidBrush(ARgb: Cardinal): TWinUISolidColorBrush;
var
  C: TWinUIColor;
begin
  C.A := $FF;
  C.R := (ARgb shr 16) and $FF;
  C.G := (ARgb shr 8) and $FF;
  C.B := ARgb and $FF;
  Result := TWinUISolidColorBrush.Create(Self);
  Result.Color := C;
end;

function TTestWindow.MergedCount: Integer;
var
  App: IApplication;
begin
  App := RADWinUI.Abi.Application.Current;
  if (App = nil) or (App.Resources = nil) then
    Exit(0);
  Result := App.Resources.MergedDictionaries.get_Size;
end;

// A brush or colour of the Styler's dictionary (the last merged one), $FFFFFFFF when missing
function TTestWindow.ResourceRgb(const ATheme, AKey: string): Cardinal;
var
  Merged: IVector_ResourceDictionary;
  Themes, Map: IMap_Object_Object;
  Value: IInspectable;
  Solid: ISolidColorBrush;
  Reference: IReference_Color;
begin
  Result := $FFFFFFFF;
  Merged := RADWinUI.Abi.Application.Current.Resources.MergedDictionaries;
  if Merged.get_Size = 0 then
    Exit;
  if ATheme = '' then
    Map := Merged.GetAt(Merged.get_Size - 1) as IMap_Object_Object
  else
  begin
    Themes := Merged.GetAt(Merged.get_Size - 1).ThemeDictionaries;
    if not Themes.HasKey(PropertyValue.CreateString(WinStr(ATheme))) then
      Exit;
    Map := Themes.Lookup(PropertyValue.CreateString(WinStr(ATheme))) as IMap_Object_Object;
  end;
  if not Map.HasKey(PropertyValue.CreateString(WinStr(AKey))) then
    Exit;
  Value := Map.Lookup(PropertyValue.CreateString(WinStr(AKey)));
  if Supports(Value, ISolidColorBrush, Solid) then
    Result := Rgb(Solid.Color)
  else if Supports(Value, IReference_Color, Reference) then
    Result := Rgb(Reference.Value);
end;

// The alpha of a brush of the Styler's dictionary, -1 when missing
function TTestWindow.ResourceAlpha(const ATheme, AKey: string): Integer;
var
  Merged: IVector_ResourceDictionary;
  Map: IMap_Object_Object;
  Solid: ISolidColorBrush;
begin
  Result := -1;
  Merged := RADWinUI.Abi.Application.Current.Resources.MergedDictionaries;
  Map := Merged.GetAt(Merged.get_Size - 1).ThemeDictionaries.Lookup(PropertyValue.CreateString(WinStr(ATheme)))
    as IMap_Object_Object;
  if Map.HasKey(PropertyValue.CreateString(WinStr(AKey))) and
    Supports(Map.Lookup(PropertyValue.CreateString(WinStr(AKey))), ISolidColorBrush, Solid) then
    Result := Solid.Color.A;
end;

procedure TTestWindow.Step(Sender: TObject);
var
  ThemeBox, PresetBox: TWinUIComboBox;
  Content: TWinUIFrameworkElement;
  Value: Integer;
  Key: HKEY;
  Size, Kind: DWORD;
  CornerValue: IInspectable;
  Map: IMap_Object_Object;
  Panel: IPanel;
  Index: Cardinal;
  Added: IUIElement;

  function NewCorner: Double;
  begin
    Result := -1;
    if (FNewButton <> nil) and (FNewButton.CornerRadius.TopLeft = FNewButton.CornerRadius.BottomRight) then
      Result := FNewButton.CornerRadius.TopLeft;
  end;

begin
  Inc(FStep);
  try
    case FStep of
      1:
        begin
          Content := Self.Content as TWinUIFrameworkElement;
          Check(MergedCount = FMergedBefore, 'the Styler''s dictionary takes the place of the base one');
          Check(TWinUIStyler.Current = Styler, 'TWinUIStyler.Current is the window''s Styler');
          Check(Theme = TWinUIElementTheme.Dark, 'Theme Dark gives the window the dark theme');
          Check(Content.ActualTheme = TWinUIElementTheme.Dark, 'the content shows in the dark theme');
          Check(ResourceRgb('Dark', 'StylerAccentBrush') = $14B8A6, 'Lagoon puts its accent in StylerAccentBrush');
          Check(ResourceRgb('Dark', 'ToggleSwitchFillOn') = $14B8A6, 'and in the ToggleSwitch''s own key');
          Check(ProbeRgb('AccentProbe') = $14B8A6, Format('a {ThemeResource StylerAccentBrush} above the Styler ' +
            'shows the accent (%.6x)', [ProbeRgb('AccentProbe')]));
          Check(ProbeRgb('WinUIProbe') = $14B8A6, Format('{ThemeResource AccentFillColorDefaultBrush} shows it too ' +
            '(%.6x)', [ProbeRgb('WinUIProbe')]));
          Check(ResourceRgb('Dark', 'StylerBaseBrush') = $0A0B0F, 'Lagoon has a room of its own');
          Check((AppWindow.TitleBar.BackgroundColor <> nil) and
            (Rgb(AppWindow.TitleBar.BackgroundColor.Value) = $0A0B0F), 'the title bar takes the room''s colour');
          Check((AppWindow.TitleBar.ButtonForegroundColor <> nil) and
            (Rgb(AppWindow.TitleBar.ButtonForegroundColor.Value) = $FFFFFF), 'and light caption buttons in the dark theme');
          ThemeBox := FindElement<TWinUIComboBox>('ThemeBox');
          PresetBox := FindElement<TWinUIComboBox>('PresetBox');
          Check((ThemeBox.Items.Count = 3) and (ThemeBox.SelectedIndex = 1), 'ThemePicker gets the three themes, ' +
            'Dark selected');
          Check((PresetBox.Items.Count = 21) and (PresetBox.SelectedIndex = Ord(TWinUIStylerPreset.Lagoon)),
            Format('PresetPicker gets the presets and the StyleBook (%d), Lagoon selected', [PresetBox.Items.Count]));
          Check(PresetBox.Items[20].AsString = 'Harbour', 'the StyleBook shows by its Title');
          // The user picks Sapphire
          FChanges := 0;
          PresetBox.SelectedIndex := Ord(TWinUIStylerPreset.Sapphire);
          Check(Styler.Preset = TWinUIStylerPreset.Sapphire, 'picking Sapphire sets Preset');
          Check(ProbeRgb('AccentProbe') = $4F5BF5, Format('the window shows Sapphire at once (%.6x)',
            [ProbeRgb('AccentProbe')]));
          Check(ProbeRgb('WinUIProbe') = $4F5BF5, 'WinUI''s accent brush follows');
          Check(FChanges > 0, 'OnStyleChanged fires');
          // The user picks Light
          ThemeBox.SelectedIndex := Ord(TWinUIStylerTheme.Light);
          Check(Styler.Theme = TWinUIStylerTheme.Light, 'picking Light sets Theme');
          Check(Content.ActualTheme = TWinUIElementTheme.Light, 'the content shows in the light theme');
          Check(ProbeRgb('AccentProbe') = $3B47E0, Format('the light accent of Sapphire shows (%.6x)',
            [ProbeRgb('AccentProbe')]));
          // Corners: the controls on screen follow, a CornerRadius of their own stays
          Check((Corner('CornerButton') = 4) and (Corner('ThemeBox') = 4), 'controls start with WinUI''s corners');
          Styler.CornerStyle := TWinUICornerStyle.Square;
          Check((Corner('CornerButton') = 0) and (Corner('ThemeBox') = 0), Format('Square: Button and ComboBox ' +
            'have square corners (%g, %g)', [Corner('CornerButton'), Corner('ThemeBox')]));
          Check(Corner('OwnCornerButton') = 4, 'a CornerRadius set in XAML stays');
          Styler.CornerStyle := TWinUICornerStyle.Rounded;
          Check((Corner('CornerButton') = 8) and (Corner('ThemeBox') = 8), Format('Rounded: 8 (%g, %g)',
            [Corner('CornerButton'), Corner('ThemeBox')]));
          Styler.CornerStyle := TWinUICornerStyle.Pill;
          Check((Corner('CornerButton') = 16) and (Corner('ThemeBox') = 16), Format('Pill: 16 (%g, %g)',
            [Corner('CornerButton'), Corner('ThemeBox')]));
          Check(Corner('CardProbe') = 16, Format('{ThemeResource StylerCardCornerRadius} follows (%g)',
            [Corner('CardProbe')]));
          Check(Corner('OwnCornerButton') = 4, 'and the CornerRadius set in XAML still stays');
          // A control made now takes the style's corners from WinUI's own style
          Added := RADWinUI.Abi.XamlReader.Load(WinStr('<Button xmlns="http://schemas.microsoft.com/winfx/2006/xaml/' +
            'presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" x:Name="NewButton" Content="New"/>'))
            as IUIElement;
          Panel := TWinUIObject.IntfOf(FindElement<TWinUIFrameworkElement>('CornerButton').Parent, IPanel) as IPanel;
          Panel.Children.Append(Added);
          FNewButton := Added as IControl;
        end;
      2:
        begin
          Check(NewCorner = 16, Format('a Button made afterwards has the Pill corners too (%g)',
            [NewCorner]));
          Styler.CornerStyle := TWinUICornerStyle.Default;
          Check((Corner('CornerButton') = 4) and (Corner('ThemeBox') = 4) and (NewCorner = 4),
            Format('Default: back to 4 (%g, %g, %g)', [Corner('CornerButton'), Corner('ThemeBox'), NewCorner]));
          Check(Corner('CardProbe') = 8, Format('and the card corners to 8 (%g)', [Corner('CardProbe')]));
          // Backdrop: over Mica, Mica Alt or Acrylic the page lets the backdrop show
          Styler.Preset := TWinUIStylerPreset.Lagoon;
          Check(ResourceAlpha('Dark', 'StylerBaseBrush') = $FF, 'without a backdrop the room is solid');
          Styler.Backdrop := TWinUIStylerBackdrop.Acrylic;
          Check(Backdrop = TWinUIBackdrop.Acrylic, 'Backdrop Acrylic gives the window Acrylic');
          Check(ResourceAlpha('Dark', 'StylerBaseBrush') = $99, Format('over it the room''s base is a tint (%.2x)',
            [ResourceAlpha('Dark', 'StylerBaseBrush')]));
          Check(ResourceAlpha('Dark', 'ApplicationPageBackgroundThemeBrush') = $99, 'and so is WinUI''s page background');
          Check(ResourceRgb('Dark', 'StylerBaseBrush') = $0A0B0F, 'in the room''s own colour');
          Styler.Preset := TWinUIStylerPreset.Fluent;
          Check(ResourceAlpha('Dark', 'StylerBaseBrush') = 0, 'Fluent over a backdrop: the page is the backdrop');
          Styler.Backdrop := TWinUIStylerBackdrop.None;
          Check((Backdrop = TWinUIBackdrop.None) and (ResourceAlpha('Dark', 'StylerBaseBrush') = $FF),
            'Backdrop None: solid again');
          Styler.Backdrop := TWinUIStylerBackdrop.Default;
          Check(Backdrop = TWinUIBackdrop.None, 'Default gives the window its own backdrop back');
          FNewButton := nil;
          Styler.Preset := TWinUIStylerPreset.Sapphire;
          // Any colour as the accent
          Styler.UseAccent($E11D48);
          Check(Styler.AccentMode = TWinUIAccentMode.Manual, 'UseAccent makes AccentMode Manual');
          Check(ProbeRgb('AccentProbe') = $E11D48, Format('the manual accent shows (%.6x)', [ProbeRgb('AccentProbe')]));
          Styler.AccentMode := TWinUIAccentMode.Automatic;
          Check(ProbeRgb('AccentProbe') = $3B47E0, 'Automatic goes back to the preset''s accent');
          // The StyleBook
          Styler.Theme := TWinUIStylerTheme.Dark;
          Styler.StyleBook := 'Harbour';
          Styler.Preset := TWinUIStylerPreset.Custom;
          Check(ProbeRgb('AccentProbe') = $38BDF8, Format('Preset Custom uses the StyleBook''s accent (%.6x)',
            [ProbeRgb('AccentProbe')]));
          Check(ResourceRgb('Dark', 'StylerBaseBrush') = $0B1A22, 'and its room');
          Check(ResourceRgb('Dark', 'StylerInfoBrush') = $123456, 'and its overrides');
          Check(ResourceRgb('Light', 'StylerInfoBrush') <> $123456, 'a Dark: override leaves the light theme alone');
          Map := RADWinUI.Abi.Application.Current.Resources.MergedDictionaries.GetAt(MergedCount - 1) as IMap_Object_Object;
          CornerValue := Map.Lookup(PropertyValue.CreateString(WinStr('ControlCornerRadius')));
          Check(CornerValue <> nil, 'CornerSize sets ControlCornerRadius');
          // A StyleBook change shows at once
          FindElement<TWinUIStyleBook>('Harbour').AccentDark := SolidBrush($22C55E);
          Check(ProbeRgb('AccentProbe') = $22C55E, Format('a StyleBook change shows at once (%.6x)',
            [ProbeRgb('AccentProbe')]));
        end;
      3:
        begin
          // Deleted in the designer: the StyleBook leaves the tree, the Styler goes back to Fluent
          FBook := TWinUIObject.IntfOf(FindElement<TWinUIStyleBook>('Harbour'), IUIElement) as IUIElement;
          Panel := TWinUIObject.IntfOf(Self.Content, IPanel) as IPanel;
          Check(Panel.Children.IndexOf(FBook, Index), 'the StyleBook is in the window''s Grid');
          Panel.Children.RemoveAt(Index);
        end;
      4:
        begin
          Check((ProbeRgb('AccentProbe') <> $22C55E) and (ResourceRgb('Dark', 'StylerBaseBrush') <> $0B1A22),
            Format('without its StyleBook Preset Custom shows Fluent (%.6x)', [ProbeRgb('AccentProbe')]));
          Check(Styler.Preset = TWinUIStylerPreset.Custom, 'Preset stays Custom, for an undo');
          PresetBox := FindElement<TWinUIComboBox>('PresetBox');
          Check((PresetBox.Items.Count = 20) and (PresetBox.SelectedIndex = -1),
            Format('the preset picker loses the StyleBook (%d)', [PresetBox.Items.Count]));
          // Undo: the StyleBook is back
          (TWinUIObject.IntfOf(Self.Content, IPanel) as IPanel).Children.Append(FBook);
        end;
      5:
        begin
          Check(ProbeRgb('AccentProbe') = $22C55E, Format('the StyleBook back shows its style again (%.6x)',
            [ProbeRgb('AccentProbe')]));
          Check(ResourceRgb('Dark', 'StylerBaseBrush') = $0B1A22, 'with its room');
          PresetBox := FindElement<TWinUIComboBox>('PresetBox');
          Check((PresetBox.Items.Count = 21) and (PresetBox.SelectedIndex = 20),
            Format('and the preset picker shows it again, selected (%d)', [PresetBox.Items.Count]));
          FBook := nil;
          Check(TWinUIStyler.Palettes[Ord(TWinUIStylerPreset.Coral)].Name = 'Coral', 'Palettes lists the presets');
          Check(Length(TWinUIStyler.Palettes) = Ord(TWinUIStylerPreset.Custom), 'one palette per preset');
          // What the user picked stays for the next start
          Styler.RememberChoice := True;
          Styler.Preset := TWinUIStylerPreset.Emerald;
          Value := -1;
          if RegOpenKeyEx(HKEY_CURRENT_USER, 'Software\StylerTest\Styler', 0, KEY_READ, Key) = ERROR_SUCCESS then
          begin
            Size := SizeOf(Value);
            RegQueryValueEx(Key, 'Preset', nil, @Kind, @Value, @Size);
            RegCloseKey(Key);
          end;
          Check(Value = Ord(TWinUIStylerPreset.Emerald), 'RememberChoice keeps the preset');
          Styler.Theme := TWinUIStylerTheme.Light;
          // A new start: a Styler that remembers takes the kept theme and preset, both
          LoadContent(RememberXaml);
        end;
      6:
        begin
          Check(Styler.Theme = TWinUIStylerTheme.Light, 'RememberChoice restores the theme');
          Check(Styler.Preset = TWinUIStylerPreset.Emerald, 'and the preset with it');
          RegDeleteKey(HKEY_CURRENT_USER, 'Software\StylerTest\Styler');
          RegDeleteKey(HKEY_CURRENT_USER, 'Software\StylerTest');
          // Content without a Styler: WinUI's own look again
          LoadContent(PlainXaml);
        end;
      7:
        begin
          Check(TWinUIStyler.Current = nil, 'without a Styler there is no current one');
          Check(MergedCount = FMergedBefore, 'the base dictionary is back in its place');
          Check(ResourceRgb('Dark', 'ToggleSwitchFillOn') = FToggleBefore,
            'WinUI''s control keys are WinUI''s own again');
          Check(ResourceRgb('Dark', 'StylerAccentBrush') <> $FFFFFFFF, 'the Styler keys stay, in Fluent colours');
          Check(Theme = TWinUIElementTheme.Default, 'the window follows Windows again');
          Check(AppWindow.TitleBar.BackgroundColor = nil, 'the title bar has Windows'' colours again');
          Check(ProbeRgb('WinUIProbe') <> $2BD47A, 'WinUI''s accent brush is its own again');
          Flush(Output);
          Close;
        end;
    end;
  except
    on E: Exception do
      Failed(Self, E);
  end;
end;

begin
  if GetEnvironmentVariable('RADWINUI_TEST_MONITOR') = '' then
    SetEnvironmentVariable('RADWINUI_TEST_MONITOR', 'offscreen');
  TWinUIApp.OnException := TTestWindow.Failed;
  TWinUIApp.Run(TTestWindow);
end.
