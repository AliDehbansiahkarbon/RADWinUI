unit RADWinUI.Styler;

(*
  The look of the whole app without code: two components on the Tool
  Palette's Theming category, one of each per project, best placed in the
  main window.

    <rw:Styler x:Name="AppStyler" Theme="SystemDefault" Preset="Lagoon"
               AccentMode="Manual" AccentColor="#14B8A6"
               ThemePicker="ThemeBox" PresetPicker="StyleBox" RememberChoice="True"/>
    <rw:StyleBook x:Name="AppStyleBook" Title="Harbour" AccentLight="#0F6E8C" .../>

  TWinUIStyler picks the theme (as Windows, dark or light), one of the
  predefined styles or the StyleBook's own (Preset="Custom"), the accent (the
  style's own or any colour), the backdrop, the corners, the density and the
  font. It works by resources: a ResourceDictionary merged into the app's
  resources holds a light and a dark set of WinUI's accent and surface brushes
  (AccentFillColorDefaultBrush, ToggleSwitchFillOn, ApplicationPageBackground-
  ThemeBrush...) and brushes of its own for the app's XAML:

    StylerAccentBrush, StylerAccentBrightBrush, StylerAccentDeepBrush,
    StylerAccentTextBrush, StylerOnAccentBrush, StylerAccentSoftBrush,
    StylerAccentFaintBrush, StylerAccentGradientBrush, StylerGlow1Brush,
    StylerGlow2Brush, StylerGlow3Brush, StylerBaseBrush, StylerPanelBrush,
    StylerCardBrush, StylerFieldBrush, StylerTextBrush, StylerMutedBrush,
    StylerFaintBrush, StylerLineBrush, StylerGoodBrush, StylerWarningBrush,
    StylerErrorBrush, StylerInfoBrush
    and the colours StylerAccentColor, StylerGradientFromColor, StylerGradientToColor,
    and StylerCardCornerRadius, the corners of cards and panels.

  Use them with {ThemeResource StylerCardBrush}: a change of the style builds
  the dictionary again and every window looks its {ThemeResource} up again,
  at design time, after a hot reload and while the app runs.

  Over a Mica, Mica Alt or Acrylic backdrop (the Styler's Backdrop, or the
  window's own when Backdrop is Default) StylerBaseBrush and the page
  background keys are see-through, so the backdrop shows behind the page.
  CornerStyle (or the StyleBook's CornerSize) also changes the corners of the
  controls already on screen.

  ThemePicker and PresetPicker name a ComboBox, ListBox or RadioButtons (a
  ToggleSwitch for the theme: on is dark) that the Styler fills and follows,
  so the end user can choose with no code. RememberChoice keeps that choice
  under HKEY_CURRENT_USER\Software\<exe name>\Styler.

  The styles come from RADWinUI's samples: Fluent (the Windows accent), the
  ten gems of Prism, the four scenes of Stride and the gradients of the Tab
  Bars and Action Buttons samples.
*)

interface

{$SCOPEDENUMS ON}

uses
  System.SysUtils,
  RADWinUI.Interop.Core,
  RADWinUI.Abi,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Forms,
  RADWinUI.CustomControls,
  RADWinUI.StylePalettes;

const
  /// <summary>The Tool Palette category of the Styler and the StyleBook.</summary>
  ThemingCategory = 'Theming';

type
  /// <summary>SystemDefault follows Windows (or the IDE at design time).</summary>
  TWinUIStylerTheme = (SystemDefault, Dark, Light);

  /// <summary>The predefined styles, then Custom: the StyleBook named by TWinUIStyler.StyleBook.</summary>
  TWinUIStylerPreset = (Fluent, Sapphire, Emerald, Rubellite, Topaz, Amethyst, Aquamarine, Peridot, Tourmaline,
    Onyx, Diamond, Coral, Lagoon, Iris, Amber, Violet, Sunset, Mint, Aurora, Ocean, Custom);

  /// <summary>Automatic: the style's accent (Fluent: the Windows accent). Manual: AccentColor.</summary>
  TWinUIAccentMode = (Automatic, Manual);

  /// <summary>Default leaves every window its own Backdrop.</summary>
  TWinUIStylerBackdrop = (Default, None, Mica, MicaAlt, Acrylic);

  /// <summary>The corners of controls and of flyouts, dialogs and menus. Default is WinUI's 4 and 8.</summary>
  TWinUICornerStyle = (Default, Square, Rounded, Pill);

  /// <summary>Compact makes lists, text boxes and buttons smaller, as WinUI's compact sizing does.</summary>
  TWinUIDensity = (Standard, Compact);

  /// <summary>The colours of a style, see RADWinUI.StylePalettes.</summary>
  TWinUIStylePalette = RADWinUI.StylePalettes.TWinUIStylePalette;

  /// <summary>
  ///   A custom style: the colours, corners and font of the app, designed in
  ///   the IDE by double-clicking it. TWinUIStyler uses it when its Preset is
  ///   Custom and its StyleBook names it. No look of its own: put it anywhere
  ///   in the main window. Colours left empty are derived from the accent.
  /// </summary>
  TWinUIStyleBook = class(TWinUICustomControl)
  protected
    class procedure DefineType(AType: TWinUICustomType); override;
    procedure Initialize; override;
    procedure PropertyChanged(AIndex: Integer); override;
  public
    destructor Destroy; override;
    /// <summary>The colours of this book, what is left empty filled in.</summary>
    function Palette: TWinUIStylePalette;
    /// <summary>
    ///   Overrides as Key=#AARRGGBB pairs: AKey is the resource key, ALight and
    ///   ADark the colour per theme (0 when the pair names only the other theme).
    /// </summary>
    function OverrideCount: Integer;
    procedure GetOverride(AIndex: Integer; out AKey: string; out ALight, ADark: Cardinal;
      out AHasLight, AHasDark: Boolean);
  published
    /// <summary>The name of the style in a style picker.</summary>
    property Title: string index 0 read GetText write SetText;
    property AccentLight: TWinUIBrush index 1 read GetBrush write SetBrush;
    property AccentDark: TWinUIBrush index 2 read GetBrush write SetBrush;
    property Bright: TWinUIBrush index 3 read GetBrush write SetBrush;
    property Deep: TWinUIBrush index 4 read GetBrush write SetBrush;
    property OnAccentLight: TWinUIBrush index 5 read GetBrush write SetBrush;
    property OnAccentDark: TWinUIBrush index 6 read GetBrush write SetBrush;
    /// <summary>The room behind panels and cards. Empty: WinUI's own surfaces.</summary>
    property BaseLight: TWinUIBrush index 7 read GetBrush write SetBrush;
    property BaseDark: TWinUIBrush index 8 read GetBrush write SetBrush;
    property TintSurfaces: Boolean index 9 read GetBoolean write SetBoolean;
    property GradientFrom: TWinUIBrush index 10 read GetBrush write SetBrush;
    property GradientTo: TWinUIBrush index 11 read GetBrush write SetBrush;
    property Glow1: TWinUIBrush index 12 read GetBrush write SetBrush;
    property Glow2: TWinUIBrush index 13 read GetBrush write SetBrush;
    property Glow3: TWinUIBrush index 14 read GetBrush write SetBrush;
    /// <summary>The corner radius of controls in DIPs, -1 for the Styler's CornerStyle.</summary>
    property CornerSize: Double index 15 read GetDouble write SetDouble;
    /// <summary>The font of the app, '' for the Styler's AppFont.</summary>
    property AppFont: string index 16 read GetText write SetText;
    /// <summary>
    ///   Any app or WinUI brush by key, as Key=#AARRGGBB pairs split by ';'.
    ///   Light:Key=... or Dark:Key=... sets it for one theme only.
    /// </summary>
    property Overrides: string index 17 read GetText write SetText;
  end;

  /// <summary>
  ///   The theme and style of the whole app, see the unit comment. One per
  ///   project, in the main window. No look of its own.
  /// </summary>
  TWinUIStyler = class(TWinUICustomControl)
  strict private
    FLoaded: Boolean;
    FActive: Boolean;
    FQueued: Boolean;
    FSyncing: Boolean;
    FRestored: Boolean;
    FScopeRoot: TWinUIFrameworkElement;
    FAccentTimer: TWinUITimer;
    FThemePicker: TWinUIObject;
    FPresetPicker: TWinUIObject;
    FThemePickerListener: Integer;
    FPresetPickerListener: Integer;
    // The preset names the Styler wrote into the preset picker, empty when the XAML gave its own items
    FPresetFilled: string;
    function IsFluent: Boolean;
    function SeeThrough: Boolean;
    function CornerRoots: TArray<IDependencyObject>;
    function GetTheme: TWinUIStylerTheme;
    procedure SetTheme(AValue: TWinUIStylerTheme);
    function GetPreset: TWinUIStylerPreset;
    procedure SetPreset(AValue: TWinUIStylerPreset);
    function GetAccentMode: TWinUIAccentMode;
    procedure SetAccentMode(AValue: TWinUIAccentMode);
    function GetBackdrop: TWinUIStylerBackdrop;
    procedure SetBackdrop(AValue: TWinUIStylerBackdrop);
    function GetCornerStyle: TWinUICornerStyle;
    procedure SetCornerStyle(AValue: TWinUICornerStyle);
    function GetDensity: TWinUIDensity;
    procedure SetDensity(AValue: TWinUIDensity);
    procedure Activate;
    procedure Deactivate;
    procedure Rebuild;
    procedure ApplyTheme;
    procedure ApplyBackdrops;
    procedure ApplyTitleBars;
    procedure FindScopeRoot;
    function WindowHosted: Boolean;
    procedure RefreshAll;
    procedure AccentTick(Sender: TObject);
    procedure UpdateAccentTimer;
    procedure UnbindPicker(var APicker: TWinUIObject; var AListener: Integer);
    procedure BindPickers;
    procedure SyncPickers;
    function FillPicker(APicker: TWinUIObject; const ANames: TArray<string>): Boolean;
    function PresetNames: TArray<string>;
    procedure PickerChanged(APicker: TWinUIObject);
    procedure SaveChoice;
    procedure RestoreChoice;
  private
    // The StyleBook and windows shown later call these
    procedure Changed;
    procedure ApplyBackdrop(AWindow: TWinUIWindow);
    procedure ApplyTitleBar(AWindow: TWinUIWindow);
    procedure RefillPresetPicker;
  protected
    class procedure DefineType(AType: TWinUICustomType); override;
    procedure Initialize; override;
    procedure PropertyChanged(AIndex: Integer); override;
  public
    destructor Destroy; override;
    /// <summary>The Styler in charge of the app's look, nil when there is none.</summary>
    class function Current: TWinUIStyler; static;
    /// <summary>The predefined styles, in the order of TWinUIStylerPreset (Custom left out).</summary>
    class function Palettes: TArray<TWinUIStylePalette>; static;
    /// <summary>The name of APreset as pickers show it: 'Sapphire', or the StyleBook's Title for Custom.</summary>
    function PresetName(APreset: TWinUIStylerPreset): string;
    /// <summary>The colours in use: the style's, the StyleBook's or the Windows accent, AccentColor applied.</summary>
    function Palette: TWinUIStylePalette;
    /// <summary>The StyleBook that StyleBook names, nil when there is none.</summary>
    function Book: TWinUIStyleBook;
    /// <summary>True when the content shows in the dark theme right now.</summary>
    function IsDark: Boolean;
    /// <summary>The accent in the theme in effect, $RRGGBB.</summary>
    function AccentRgb: Cardinal;
    /// <summary>Sets AccentColor to ARgb ($RRGGBB) and AccentMode to Manual.</summary>
    procedure UseAccent(ARgb: Cardinal);
  published
    property Theme: TWinUIStylerTheme read GetTheme write SetTheme;
    /// <summary>One of the predefined styles, or Custom for the StyleBook.</summary>
    property Preset: TWinUIStylerPreset read GetPreset write SetPreset;
    property AccentMode: TWinUIAccentMode read GetAccentMode write SetAccentMode;
    /// <summary>The accent when AccentMode is Manual.</summary>
    property AccentColor: TWinUIBrush index 3 read GetBrush write SetBrush;
    /// <summary>A style with a room of its own paints the page, panel and card surfaces in it.</summary>
    property StyledSurfaces: Boolean index 4 read GetBoolean write SetBoolean;
    property Backdrop: TWinUIStylerBackdrop read GetBackdrop write SetBackdrop;
    property CornerStyle: TWinUICornerStyle read GetCornerStyle write SetCornerStyle;
    property Density: TWinUIDensity read GetDensity write SetDensity;
    /// <summary>The font of the whole app, '' for Segoe UI Variable.</summary>
    property AppFont: string index 8 read GetText write SetText;
    /// <summary>The x:Name of the StyleBook that Style Custom uses.</summary>
    property StyleBook: string index 9 read GetText write SetText;
    /// <summary>The x:Name of a ComboBox, ListBox, RadioButtons or ToggleSwitch that picks the theme.</summary>
    property ThemePicker: string index 10 read GetText write SetText;
    /// <summary>The x:Name of a ComboBox, ListBox or RadioButtons that picks the style.</summary>
    property PresetPicker: string index 11 read GetText write SetText;
    /// <summary>Keeps the theme and style the user picked for the next start.</summary>
    property RememberChoice: Boolean index 12 read GetBoolean write SetBoolean;
    /// <summary>
    ///   The windows' title bars take the style's colours at run time: the room
    ///   behind the title and the caption buttons, in the theme in effect.
    /// </summary>
    property StyledTitleBar: Boolean index 13 read GetBoolean write SetBoolean;
    /// <summary>After every change of the look: theme, style, accent and the rest.</summary>
    property OnStyleChanged: TWinUIWinValueEventHandler index 0 read GetHandler write SetHandler;
  end;

implementation

uses
  Winapi.Windows,
  System.Math,
  System.Generics.Collections,
  RADWinUI.Runtime.Application;

const
  PTheme = 0;
  PPreset = 1;
  PAccentMode = 2;
  PAccentColor = 3;
  PStyledSurfaces = 4;
  PBackdrop = 5;
  PCornerStyle = 6;
  PDensity = 7;
  PAppFont = 8;
  PStyleBook = 9;
  PThemePicker = 10;
  PPresetPicker = 11;
  PRememberChoice = 12;
  PStyledTitleBar = 13;

  BTitle = 0;
  BAccentLight = 1;
  BAccentDark = 2;
  BBright = 3;
  BDeep = 4;
  BOnAccentLight = 5;
  BOnAccentDark = 6;
  BBaseLight = 7;
  BBaseDark = 8;
  BTintSurfaces = 9;
  BGradientFrom = 10;
  BGradientTo = 11;
  BGlow1 = 12;
  BGlow2 = 13;
  BGlow3 = 14;
  BCornerSize = 15;
  BAppFont = 16;
  BOverrides = 17;

  ThemeNames: array[TWinUIStylerTheme] of string = ('System default', 'Dark', 'Light');


var
  Stylers: TArray<TWinUIStyler>;
  Books: TArray<TWinUIStyleBook>;
  // The dictionary in the app's MergedDictionaries, nil when no Styler is active
  Dictionary: IResourceDictionary;
  Refreshing: Boolean;

procedure ClearTitleBar(AWindow: TWinUIWindow); forward;

function Hex(ARgb: Cardinal; AAlpha: Byte = $FF): string;
begin
  Result := '#' + IntToHex(AAlpha, 2) + IntToHex(ARgb and $FFFFFF, 6);
end;

function XmlText(const AValue: string): string;
begin
  Result := AValue.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;').Replace('"', '&quot;');
end;

// The colour of a brush property ($RRGGBB), False when it holds no solid colour
function BrushRgb(const ABrush: IInspectable; out ARgb: Cardinal): Boolean;
var
  Solid: ISolidColorBrush;
  Gradient: IGradientBrush;
  Value: RADWinUI.Abi.Color;
begin
  Result := False;
  if Supports(ABrush, ISolidColorBrush, Solid) then
    Value := Solid.Color
  else if Supports(ABrush, IGradientBrush, Gradient) and (Gradient.GradientStops.get_Size > 0) then
    Value := Gradient.GradientStops.GetAt(0).Color
  else
    Exit;
  ARgb := (Cardinal(Value.R) shl 16) or (Cardinal(Value.G) shl 8) or Value.B;
  Result := True;
end;

function ParseRgb(const AText: string; out ARgb: Cardinal; out AAlpha: Byte): Boolean;
var
  Text: string;
  Value: Int64;
begin
  Result := False;
  Text := AText.Trim;
  if Text.StartsWith('#') then
    Text := Text.Substring(1);
  if not (Length(Text) in [6, 8]) or not TryStrToInt64('$' + Text, Value) then
    Exit;
  if Length(Text) = 8 then
  begin
    AAlpha := Byte(Value shr 24);
    ARgb := Cardinal(Value) and $FFFFFF;
  end
  else
  begin
    AAlpha := $FF;
    ARgb := Cardinal(Value);
  end;
  Result := True;
end;

function SystemUsesLightTheme: Boolean;
var
  Key: HKEY;
  Value, Size: DWORD;
begin
  Result := True;
  if RegOpenKeyEx(HKEY_CURRENT_USER, 'Software\Microsoft\Windows\CurrentVersion\Themes\Personalize', 0,
    KEY_READ, Key) <> ERROR_SUCCESS then
    Exit;
  Size := SizeOf(Value);
  if RegQueryValueEx(Key, 'AppsUseLightTheme', nil, nil, @Value, @Size) = ERROR_SUCCESS then
    Result := Value <> 0;
  RegCloseKey(Key);
end;

function ChoiceKey: string;
begin
  Result := 'Software\' + ChangeFileExt(ExtractFileName(ParamStr(0)), '') + '\Styler';
end;

function ReadChoice(const AName: string; out AValue: Integer): Boolean;
var
  Key: HKEY;
  Value, Size, Kind: DWORD;
begin
  Result := False;
  if RegOpenKeyEx(HKEY_CURRENT_USER, PChar(ChoiceKey), 0, KEY_READ, Key) <> ERROR_SUCCESS then
    Exit;
  Size := SizeOf(Value);
  if (RegQueryValueEx(Key, PChar(AName), nil, @Kind, @Value, @Size) = ERROR_SUCCESS) and (Kind = REG_DWORD) then
  begin
    AValue := Integer(Value);
    Result := True;
  end;
  RegCloseKey(Key);
end;

procedure WriteChoice(const AName: string; AValue: Integer);
var
  Key: HKEY;
  Value: DWORD;
begin
  if RegCreateKeyEx(HKEY_CURRENT_USER, PChar(ChoiceKey), 0, nil, 0, KEY_WRITE, nil, Key, nil) <> ERROR_SUCCESS then
    Exit;
  Value := DWORD(AValue);
  RegSetValueEx(Key, PChar(AName), 0, REG_DWORD, @Value, SizeOf(Value));
  RegCloseKey(Key);
end;

type
  // Windows.UI.ViewManagement.IUISettings3, for the accent colours of Windows
  IUISettings3 = interface(IInspectable)
    ['{03021BE4-5254-4781-8194-5168F7D06D7B}']
    function GetColorValue(ADesiredColor: Integer; out AValue: RADWinUI.Abi.Color): HRESULT; stdcall;
  end;

var
  UISettings: IUISettings3;

const
  // Brushes every style sets: key, role, alpha ('' for opaque)
  AccentBrushes: array[0..83] of array[0..2] of string = (
    ('StylerAccentBrush', 'A', ''),
    ('StylerAccentBrightBrush', 'L', ''),
    ('StylerAccentDeepBrush', 'D', ''),
    ('StylerAccentTextBrush', 'T', ''),
    ('StylerOnAccentBrush', 'O', ''),
    ('StylerAccentSoftBrush', 'A', '29'),
    ('StylerAccentFaintBrush', 'A', '14'),
    ('StylerGlow1Brush', '1', ''),
    ('StylerGlow2Brush', '2', ''),
    ('StylerGlow3Brush', '3', ''),
    ('StylerTextBrush', 'N', 'F2'),
    ('StylerMutedBrush', 'N', 'A6'),
    ('StylerFaintBrush', 'N', '6B'),
    ('StylerLineBrush', 'N', '1F'),
    ('StylerGoodBrush', 'g', ''),
    ('StylerWarningBrush', 'w', ''),
    ('StylerErrorBrush', 'h', ''),
    ('StylerInfoBrush', 'c', ''),
    // WinUI's accent brushes
    ('AccentFillColorDefaultBrush', 'A', ''),
    ('AccentFillColorSecondaryBrush', 'A', 'E6'),
    ('AccentFillColorTertiaryBrush', 'A', 'CC'),
    ('AccentFillColorSelectedTextBackgroundBrush', 'A', ''),
    ('AccentTextFillColorPrimaryBrush', 'T', ''),
    ('AccentTextFillColorSecondaryBrush', 'T', ''),
    ('AccentTextFillColorTertiaryBrush', 'T', 'CC'),
    ('TextOnAccentFillColorPrimaryBrush', 'O', ''),
    ('TextOnAccentFillColorSecondaryBrush', 'O', 'B3'),
    ('TextOnAccentFillColorSelectedTextBrush', 'O', ''),
    ('TextControlSelectionHighlightColor', 'A', ''),
    // The controls' own keys: WinUI resolves them inside its own dictionary, so they are set one by one
    ('AccentButtonBackground', 'A', ''),
    ('AccentButtonBackgroundPointerOver', 'L', ''),
    ('AccentButtonBackgroundPressed', 'D', ''),
    ('AccentButtonForeground', 'O', ''),
    ('AccentButtonForegroundPointerOver', 'O', ''),
    ('AccentButtonForegroundPressed', 'O', ''),
    ('AccentButtonBorderBrush', 'A', ''),
    ('AccentButtonBorderBrushPointerOver', 'L', ''),
    ('AccentButtonBorderBrushPressed', 'D', ''),
    ('ToggleSwitchFillOn', 'A', ''),
    ('ToggleSwitchFillOnPointerOver', 'L', ''),
    ('ToggleSwitchFillOnPressed', 'D', ''),
    ('ToggleSwitchStrokeOn', 'A', ''),
    ('ToggleSwitchStrokeOnPointerOver', 'L', ''),
    ('ToggleSwitchStrokeOnPressed', 'D', ''),
    ('ToggleSwitchKnobFillOn', 'O', ''),
    ('ToggleSwitchKnobFillOnPointerOver', 'O', ''),
    ('ToggleSwitchKnobFillOnPressed', 'O', ''),
    ('SliderTrackValueFill', 'A', ''),
    ('SliderTrackValueFillPointerOver', 'L', ''),
    ('SliderTrackValueFillPressed', 'D', ''),
    ('SliderThumbBackground', 'A', ''),
    ('SliderThumbBackgroundPointerOver', 'L', ''),
    ('SliderThumbBackgroundPressed', 'D', ''),
    ('ToggleButtonBackgroundChecked', 'A', ''),
    ('ToggleButtonBackgroundCheckedPointerOver', 'L', ''),
    ('ToggleButtonBackgroundCheckedPressed', 'D', ''),
    ('ToggleButtonForegroundChecked', 'O', ''),
    ('ToggleButtonForegroundCheckedPointerOver', 'O', ''),
    ('ToggleButtonForegroundCheckedPressed', 'O', ''),
    ('ToggleButtonBorderBrushChecked', 'A', ''),
    ('ToggleButtonBorderBrushCheckedPointerOver', 'L', ''),
    ('ListViewItemSelectionIndicatorBrush', 'A', ''),
    ('ListViewItemSelectionIndicatorPointerOverBrush', 'L', ''),
    ('ListViewItemSelectionIndicatorPressedBrush', 'D', ''),
    ('NavigationViewSelectionIndicatorForeground', 'A', ''),
    ('ComboBoxItemPillFillBrush', 'A', ''),
    ('ProgressBarForeground', 'A', ''),
    ('ProgressRingForegroundThemeBrush', 'A', ''),
    ('CheckBoxCheckBackgroundFillChecked', 'A', ''),
    ('CheckBoxCheckBackgroundFillCheckedPointerOver', 'L', ''),
    ('CheckBoxCheckBackgroundFillCheckedPressed', 'D', ''),
    ('CheckBoxCheckBackgroundStrokeChecked', 'A', ''),
    ('CheckBoxCheckBackgroundStrokeCheckedPointerOver', 'L', ''),
    ('CheckBoxCheckBackgroundStrokeCheckedPressed', 'D', ''),
    ('CheckBoxCheckGlyphForegroundChecked', 'O', ''),
    ('CheckBoxCheckGlyphForegroundCheckedPointerOver', 'O', ''),
    ('CheckBoxCheckGlyphForegroundCheckedPressed', 'O', ''),
    ('RadioButtonOuterEllipseCheckedFill', 'A', ''),
    ('RadioButtonOuterEllipseCheckedFillPointerOver', 'L', ''),
    ('RadioButtonOuterEllipseCheckedFillPressed', 'D', ''),
    ('RadioButtonOuterEllipseCheckedStroke', 'A', ''),
    ('HyperlinkButtonForeground', 'T', ''),
    ('HyperlinkButtonForegroundPointerOver', 'T', 'CC'),
    ('HyperlinkButtonForegroundPressed', 'T', '99'));

  // Brushes of the room, set when the style has one and StyledSurfaces is on
  RoomBrushes: array[0..17] of array[0..2] of string = (
    ('StylerBaseBrush', 'B', ''),
    ('StylerPanelBrush', 'P', ''),
    ('StylerCardBrush', 'C', ''),
    ('StylerFieldBrush', 'K', ''),
    ('ApplicationPageBackgroundThemeBrush', 'B', ''),
    ('SolidBackgroundFillColorBaseBrush', 'B', ''),
    ('SolidBackgroundFillColorSecondaryBrush', 'P', ''),
    ('SolidBackgroundFillColorTertiaryBrush', 'C', ''),
    ('LayerFillColorDefaultBrush', 'P', '99'),
    ('CardBackgroundFillColorDefaultBrush', 'C', 'E6'),
    ('CardBackgroundFillColorSecondaryBrush', 'P', 'E6'),
    ('ControlFillColorDefaultBrush', 'K', 'E6'),
    ('ControlFillColorInputActiveBrush', 'C', ''),
    ('NavigationViewDefaultPaneBackground', 'P', ''),
    ('NavigationViewExpandedPaneBackground', 'P', ''),
    ('NavigationViewTopPaneBackground', 'P', ''),
    ('FlyoutPresenterBackground', 'P', ''),
    ('MenuFlyoutPresenterBackground', 'P', ''));

  // Without a room the Styler brushes of the surfaces have WinUI's own colours:
  // SolidBackgroundFillColorBase, LayerFillColorDefault, CardBackgroundFillColorDefault, ControlFillColorDefault
  PlainRoomBrushes: array[0..3] of array[0..2] of string = (
    ('StylerBaseBrush', '#FFF3F3F3', '#FF202020'),
    ('StylerPanelBrush', '#80FFFFFF', '#4C3A3A3A'),
    ('StylerCardBrush', '#B3FFFFFF', '#0DFFFFFF'),
    ('StylerFieldBrush', '#B3FFFFFF', '#0FFFFFFF'));

function SolidXaml(const AKey: string; ARgb: Cardinal; const AAlpha: string): string;
var
  Alpha: Byte;
begin
  Alpha := $FF;
  if AAlpha <> '' then
    Alpha := Byte(StrToInt('$' + AAlpha));
  Result := '<SolidColorBrush x:Key="' + AKey + '" Color="' + Hex(ARgb, Alpha) + '"/>';
end;

type
  TAccentRamp = array[0..6] of Cardinal;
  PAccentRamp = ^TAccentRamp;

var
  // The Windows accent, AccentDark3 .. AccentLight3, 0 until read
  WindowsAccent: TAccentRamp;
  // The Styler keys with Fluent colours, in the app's resources from the start: XAML that
  // uses {ThemeResource StylerCardBrush} loads with or without a Styler
  BaseDictionary: IResourceDictionary;

/// Reads the Windows accent into WindowsAccent, True when it changed
function ReadWindowsAccent: Boolean;
const
  // Windows.UI.ViewManagement.UIColorType: AccentDark3 .. AccentLight3
  Kinds: array[0..6] of Integer = (2, 3, 4, 5, 6, 7, 8);
var
  Instance: Pointer;
  Settings: IInspectable;
  Value: RADWinUI.Abi.Color;
  I: Integer;
  Rgb: Cardinal;
begin
  Result := False;
  if UISettings = nil then
  begin
    if Failed(RoActivateInstance(WinStr('Windows.UI.ViewManagement.UISettings'), Instance)) then
      Exit;
    Pointer(Settings) := Instance; // takes over the reference RoActivateInstance returned
    if not Supports(Settings, IUISettings3, UISettings) then
      Exit;
  end;
  for I := 0 to High(Kinds) do
    if Succeeded(UISettings.GetColorValue(Kinds[I], Value)) then
    begin
      Rgb := (Cardinal(Value.R) shl 16) or (Cardinal(Value.G) shl 8) or Value.B;
      if Rgb <> WindowsAccent[I] then
      begin
        WindowsAccent[I] := Rgb;
        Result := True;
      end;
    end;
end;

/// The Fluent palette on the Windows accent
function FluentPalette: TWinUIStylePalette;
begin
  Result := StylePalettes[0];
  if WindowsAccent[3] = 0 then
    ReadWindowsAccent;
  if WindowsAccent[3] = 0 then
    Exit;
  Result.AccentDark := WindowsAccent[5];
  Result.AccentLight := WindowsAccent[2];
  Result.Bright := WindowsAccent[4];
  Result.Deep := WindowsAccent[1];
  Result.OnDark := $000000;
  Result.OnLight := $FFFFFF;
  Result.GradientFrom := WindowsAccent[5];
  Result.GradientTo := WindowsAccent[2];
  Result.Glow1 := WindowsAccent[3];
  Result.Glow2 := WindowsAccent[5];
  Result.Glow3 := WindowsAccent[1];
end;

type
  // ControlCornerRadius and OverlayCornerRadius
  TStyleCorners = array[0..1] of Double;

const
  WinUICorners: TStyleCorners = (4, 8);

var
  // The corners that the controls on screen have from their styles
  ShownCorners: TStyleCorners = (4, 8);
  // The controls whose CornerRadius the Styler set, by COM identity
  CornerTouched: TDictionary<Pointer, Byte>;
  // The backdrop each window had before the Styler gave it another
  OwnBackdrops: TDictionary<TWinUIWindow, TWinUIBackdrop>;

function SameObject(const A, B: IInspectable): Boolean;
begin
  Result := (A <> nil) and (B <> nil) and (Pointer(A as IUnknown) = Pointer(B as IUnknown));
end;

/// WinUI's styles read ControlCornerRadius and OverlayCornerRadius once, when a
/// control is made: the controls under ARoots that still have the corners of the
/// last style get those of the new one. A CornerRadius set in XAML or code stays.
/// shortcut: a control that a square style made keeps square corners when another style comes, since
/// 0 is also the corner of controls that have none; only controls the Styler itself squared follow.
procedure FollowCorners(const ARoots: TArray<IDependencyObject>; const ACorners: TStyleCorners);
var
  Unset: IInspectable;
  Touched: TDictionary<Pointer, Byte>;
  Root: IDependencyObject;

  procedure Walk(const AObject: IDependencyObject);
  var
    Control: IControl;
    Radius: CornerRadius;
    Identity: Pointer;
    I: Integer;
  begin
    if Supports(AObject, IControl, Control) then
    begin
      Radius := Control.CornerRadius;
      Identity := Pointer(AObject as IUnknown);
      if (Radius.TopLeft = Radius.TopRight) and (Radius.TopLeft = Radius.BottomRight) and
        (Radius.TopLeft = Radius.BottomLeft) and (((CornerTouched <> nil) and CornerTouched.ContainsKey(Identity)) or
        ((Radius.TopLeft > 0) and SameObject(AObject.ReadLocalValue(RADWinUI.Abi.Control.CornerRadiusProperty), Unset))) then
        for I := 0 to High(ShownCorners) do
          if SameValue(Radius.TopLeft, ShownCorners[I]) then
          begin
            Radius.TopLeft := ACorners[I];
            Radius.TopRight := ACorners[I];
            Radius.BottomRight := ACorners[I];
            Radius.BottomLeft := ACorners[I];
            Control.CornerRadius := Radius;
            Touched.AddOrSetValue(Identity, 0);
            Break;
          end;
    end;
    // Parents first: template parts bound to the control's CornerRadius follow it by themselves
    for I := 0 to VisualTreeHelper.GetChildrenCount(AObject) - 1 do
      Walk(VisualTreeHelper.GetChild(AObject, I));
  end;

begin
  if (ACorners[0] = ShownCorners[0]) and (ACorners[1] = ShownCorners[1]) then
    Exit;
  Unset := DependencyProperty.UnsetValue;
  Touched := TDictionary<Pointer, Byte>.Create;
  try
    for Root in ARoots do
      if Root <> nil then
        Walk(Root);
  except
    on Exception do
      // A tree that is being torn down: the next style change finds the controls again
      ;
  end;
  CornerTouched.Free;
  CornerTouched := Touched;
  ShownCorners := ACorners;
end;

function StyleCorners(ACornerStyle: TWinUICornerStyle; ABook: TWinUIStyleBook): TStyleCorners;
const
  Corners: array[TWinUICornerStyle] of TStyleCorners = ((4, 8), (0, 0), (8, 12), (16, 16));
begin
  Result := Corners[ACornerStyle];
  if (ABook <> nil) and (ABook.CornerSize >= 0) then
  begin
    Result[0] := ABook.CornerSize;
    Result[1] := ABook.CornerSize + 4;
  end;
end;

/// The dictionary of a style as XAML. AWinUIKeys: also WinUI's own accent and control keys.
/// ARoom: the style's room for the surfaces. ARamp: the SystemAccentColor ramp, nil to leave Windows' own.
/// ASeeThrough: the page background lets the window's backdrop show.
function StyleXaml(const P: TWinUIStylePalette; AWinUIKeys, ARoom: Boolean; ARamp: PAccentRamp;
  ACornerStyle: TWinUICornerStyle; ABook: TWinUIStyleBook; const AFont: string; ASeeThrough: Boolean = False): string;
const
  ThemeKeys: array[0..2] of string = ('Light', 'Dark', 'Default');
  // The alpha of the room's base colour over a backdrop: the backdrop shows, the style still reads
  SeeThroughAlpha = '99';
  RampKeys: array[0..6] of string = ('SystemAccentColorDark3', 'SystemAccentColorDark2', 'SystemAccentColorDark1',
    'SystemAccentColor', 'SystemAccentColorLight1', 'SystemAccentColorLight2', 'SystemAccentColorLight3');
  // The first entries of AccentBrushes and RoomBrushes are the Styler's own keys
  OwnAccentKeys = 18;
  OwnRoomKeys = 4;
var
  Xaml, Key, ThemeKey, Font, Alpha: string;
  Light: Boolean;
  I, J, Last: Integer;
  Colour: Cardinal;
  Corner: TStyleCorners;
  OverrideKey: string;
  OverrideLight, OverrideDark: Cardinal;
  HasLight, HasDark: Boolean;
  Taken, Done: string;
  Fs: TFormatSettings;

  // A key the StyleBook overrides in this theme is left to the override
  function Own(const AKey: string): Boolean;
  begin
    Result := Pos('|' + AKey + '|', Taken) = 0;
  end;

begin
  Fs := TFormatSettings.Invariant;
  Xaml := '<ResourceDictionary xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" ' +
    'xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml">';
  if ARamp <> nil then
    for I := 0 to High(RampKeys) do
      Xaml := Xaml + '<Color x:Key="' + RampKeys[I] + '">' + Hex(ARamp^[I]) + '</Color>';
  // Corners and font
  Corner := StyleCorners(ACornerStyle, ABook);
  if (ACornerStyle <> TWinUICornerStyle.Default) or ((ABook <> nil) and (ABook.CornerSize >= 0)) then
    Xaml := Xaml +
      '<CornerRadius x:Key="ControlCornerRadius">' + FloatToStr(Corner[0], Fs) + '</CornerRadius>' +
      '<CornerRadius x:Key="OverlayCornerRadius">' + FloatToStr(Corner[1], Fs) + '</CornerRadius>';
  Font := AFont.Trim;
  if (ABook <> nil) and (ABook.AppFont.Trim <> '') then
    Font := ABook.AppFont.Trim;
  if Font <> '' then
    Xaml := Xaml +
      '<FontFamily x:Key="ContentControlThemeFontFamily">' + XmlText(Font) + '</FontFamily>' +
      '<Style TargetType="TextBlock"><Setter Property="FontFamily" Value="' + XmlText(Font) + '"/></Style>' +
      '<Style TargetType="RichTextBlock"><Setter Property="FontFamily" Value="' + XmlText(Font) + '"/></Style>';
  // A light and a dark set of brushes: WinUI picks the one of each element's theme
  Xaml := Xaml + '<ResourceDictionary.ThemeDictionaries>';
  for ThemeKey in ThemeKeys do
  begin
    Light := ThemeKey = 'Light';
    Xaml := Xaml + '<ResourceDictionary x:Key="' + ThemeKey + '">';
    // In the theme sets so that {ThemeResource StylerCardCornerRadius} follows each rebuild
    Xaml := Xaml + '<CornerRadius x:Key="StylerCardCornerRadius">' + FloatToStr(Corner[1], Fs) + '</CornerRadius>';
    Taken := '|';
    if ABook <> nil then
      for J := 0 to ABook.OverrideCount - 1 do
      begin
        ABook.GetOverride(J, OverrideKey, OverrideLight, OverrideDark, HasLight, HasDark);
        if (OverrideKey <> '') and ((Light and HasLight) or (not Light and HasDark)) and Own(OverrideKey) then
          Taken := Taken + OverrideKey + '|';
      end;
    if Own('StylerAccentColor') then
      Xaml := Xaml + '<Color x:Key="StylerAccentColor">' + Hex(StyleRoleColor(P, Light, 'A')) + '</Color>';
    if Own('StylerGradientFromColor') then
      Xaml := Xaml + '<Color x:Key="StylerGradientFromColor">' + Hex(P.GradientFrom) + '</Color>';
    if Own('StylerGradientToColor') then
      Xaml := Xaml + '<Color x:Key="StylerGradientToColor">' + Hex(P.GradientTo) + '</Color>';
    if Own('StylerAccentGradientBrush') then
      Xaml := Xaml +
        '<LinearGradientBrush x:Key="StylerAccentGradientBrush" StartPoint="0,0" EndPoint="1,1">' +
        '<GradientStop Color="' + Hex(P.GradientFrom) + '" Offset="0"/>' +
        '<GradientStop Color="' + Hex(P.GradientTo) + '" Offset="1"/></LinearGradientBrush>';
    Last := High(AccentBrushes);
    if not AWinUIKeys then
      Last := OwnAccentKeys - 1;
    for I := 0 to Last do
    begin
      Key := AccentBrushes[I][2];
      // Faint grey text reads weaker on light surfaces: one step more ink there
      if Light and (AccentBrushes[I][1] = 'N') and (Key <> '') and (StrToInt('$' + Key) >= $60) and
        (StrToInt('$' + Key) <= $B0) then
        Key := IntToHex(StrToInt('$' + Key) + $26, 2);
      if Own(AccentBrushes[I][0]) then
        Xaml := Xaml + SolidXaml(AccentBrushes[I][0], StyleRoleColor(P, Light, AccentBrushes[I][1][1]), Key);
    end;
    if ARoom then
    begin
      Last := High(RoomBrushes);
      if not AWinUIKeys then
        Last := OwnRoomKeys - 1;
      for I := 0 to Last do
        if Own(RoomBrushes[I][0]) then
        begin
          Alpha := RoomBrushes[I][2];
          if ASeeThrough and (RoomBrushes[I][1] = 'B') then
            Alpha := SeeThroughAlpha;
          Xaml := Xaml + SolidXaml(RoomBrushes[I][0], StyleRoleColor(P, Light, RoomBrushes[I][1][1]), Alpha);
        end;
    end
    else
      for I := 0 to High(PlainRoomBrushes) do
        if Own(PlainRoomBrushes[I][0]) then
        begin
          Key := PlainRoomBrushes[I][1 + Ord(not Light)];
          // Fluent over a backdrop: the page is the backdrop itself, as in WinUI's own apps
          if ASeeThrough and (I = 0) then
            Key := '#00' + Copy(Key, 4, 6);
          Xaml := Xaml + '<SolidColorBrush x:Key="' + PlainRoomBrushes[I][0] + '" Color="' + Key + '"/>';
        end;
    Done := '|';
    if ABook <> nil then
      for J := 0 to ABook.OverrideCount - 1 do
      begin
        ABook.GetOverride(J, OverrideKey, OverrideLight, OverrideDark, HasLight, HasDark);
        // A key given twice keeps its first colour
        if (OverrideKey <> '') and ((Light and HasLight) or (not Light and HasDark)) and
          (Pos('|' + OverrideKey + '|', Done) = 0) then
        begin
          Done := Done + OverrideKey + '|';
          if Light then
            Colour := OverrideLight
          else
            Colour := OverrideDark;
          Xaml := Xaml + '<SolidColorBrush x:Key="' + XmlText(OverrideKey) + '" Color="' +
            Hex(Colour and $FFFFFF, Byte(Colour shr 24)) + '"/>';
        end;
      end;
    Xaml := Xaml + '</ResourceDictionary>';
  end;
  Result := Xaml + '</ResourceDictionary.ThemeDictionaries></ResourceDictionary>';
end;

function LoadStyle(const AXaml: string): IResourceDictionary;
begin
  try
    Result := RADWinUI.Abi.XamlReader.Load(WinStr(AXaml)) as IResourceDictionary;
  except
    on E: Exception do
      raise Exception.Create('Styler: the style could not be built: ' + E.Message);
  end;
end;

/// Puts ANew in the app's MergedDictionaries in place of the one there, nil takes it out.
/// False when there is no XAML application.
function InstallDictionary(const ANew: IResourceDictionary): Boolean;
var
  App: IApplication;
  Resources: IResourceDictionary;
  Merged: IVector_ResourceDictionary;
  Index: Cardinal;
begin
  Result := False;
  App := RADWinUI.Abi.Application.Current;
  if App = nil then
    Exit;
  Resources := App.Resources;
  if Resources = nil then
  begin
    Resources := RADWinUI.Abi.ResourceDictionary.New;
    App.Resources := Resources;
  end;
  Merged := Resources.MergedDictionaries;
  if (Dictionary <> nil) and Merged.IndexOf(Dictionary, Index) then
  begin
    if ANew = nil then
      Merged.RemoveAt(Index)
    else
      Merged.SetAt(Index, ANew);
  end
  else if ANew <> nil then
    Merged.Append(ANew);
  Dictionary := ANew;
  Result := True;
end;

/// The Styler keys with Fluent colours, from the moment the app's resources exist
/// The XAML runtime is gone after the app ends: its objects must be released before that
procedure ReleaseResources;
begin
  FreeAndNil(CornerTouched);
  FreeAndNil(OwnBackdrops);
  ShownCorners := WinUICorners;
  Dictionary := nil;
  BaseDictionary := nil;
  UISettings := nil;
end;

procedure InstallBaseDictionary;
begin
  try
    BaseDictionary := LoadStyle(StyleXaml(FluentPalette, False, False, nil, TWinUICornerStyle.Default, nil, ''));
    if TWinUIStyler.Current = nil then
      InstallDictionary(BaseDictionary);
  except
    on Exception do
      // Without them, XAML that uses the Styler keys needs a Styler: nothing else changes
      BaseDictionary := nil;
  end;
end;

{ TWinUIStyleBook }

class procedure TWinUIStyleBook.DefineType(AType: TWinUICustomType);
begin
  inherited;
  AType.NonVisual := True;
  AType.AddProperty('Title', TWinUIPropertyKind.Text, 'My style');
  AType.AddProperty('AccentLight', TWinUIPropertyKind.Brush);
  AType.AddProperty('AccentDark', TWinUIPropertyKind.Brush);
  AType.AddProperty('Bright', TWinUIPropertyKind.Brush);
  AType.AddProperty('Deep', TWinUIPropertyKind.Brush);
  AType.AddProperty('OnAccentLight', TWinUIPropertyKind.Brush);
  AType.AddProperty('OnAccentDark', TWinUIPropertyKind.Brush);
  AType.AddProperty('BaseLight', TWinUIPropertyKind.Brush);
  AType.AddProperty('BaseDark', TWinUIPropertyKind.Brush);
  AType.AddProperty('TintSurfaces', TWinUIPropertyKind.Boolean, 'True');
  AType.AddProperty('GradientFrom', TWinUIPropertyKind.Brush);
  AType.AddProperty('GradientTo', TWinUIPropertyKind.Brush);
  AType.AddProperty('Glow1', TWinUIPropertyKind.Brush);
  AType.AddProperty('Glow2', TWinUIPropertyKind.Brush);
  AType.AddProperty('Glow3', TWinUIPropertyKind.Brush);
  AType.AddProperty('CornerSize', TWinUIPropertyKind.Double, '-1');
  AType.AddProperty('AppFont', TWinUIPropertyKind.Text);
  AType.AddProperty('Overrides', TWinUIPropertyKind.Text);
end;

procedure AddBook(ABook: TWinUIStyleBook);
var
  Book: TWinUIStyleBook;
begin
  for Book in Books do
    if Book = ABook then
      Exit;
  Books := Books + [ABook];
end;

procedure RemoveBook(ABook: TWinUIStyleBook);
var
  I: Integer;
begin
  for I := High(Books) downto 0 do
    if Books[I] = ABook then
      Delete(Books, I, 1);
end;

procedure TWinUIStyleBook.Initialize;
begin
  NonVisual($E771);
  AddBook(Self);
  // Deleted in the designer, the book leaves its window's tree while its object can live on: the
  // Styler goes back to Fluent at once. Undo loads it again and the Styler takes it back.
  Loaded.Add(
    procedure(Sender: TObject; E: TWinUIRoutedEventArgs)
    var
      Styler: TWinUIStyler;
    begin
      AddBook(Self);
      Styler := TWinUIStyler.Current;
      // The picker gets the book's entry before the Styler selects it
      if Styler <> nil then
        Styler.RefillPresetPicker;
      if (Styler <> nil) and (Styler.Book = Self) then
        Styler.Changed;
    end);
  Unloaded.Add(
    procedure(Sender: TObject; E: TWinUIRoutedEventArgs)
    var
      Styler: TWinUIStyler;
      WasUsed: Boolean;
    begin
      Styler := TWinUIStyler.Current;
      WasUsed := (Styler <> nil) and (Styler.Book = Self);
      RemoveBook(Self);
      if Styler <> nil then
        try
          if WasUsed then
            Styler.Changed;
          Styler.RefillPresetPicker;
        except
          on Exception do
            // The app shutting down: nothing left to style
            ;
        end;
    end);
end;

destructor TWinUIStyleBook.Destroy;
begin
  RemoveBook(Self);
  inherited;
  if TWinUIStyler.Current <> nil then
    TWinUIStyler.Current.Changed;
end;

procedure TWinUIStyleBook.PropertyChanged(AIndex: Integer);
var
  Styler: TWinUIStyler;
begin
  Styler := TWinUIStyler.Current;
  if (Styler <> nil) and (Styler.Book = Self) then
    Styler.Changed;
end;

function TWinUIStyleBook.Palette: TWinUIStylePalette;
var
  Colours: TWinUIStyleColours;
  Colour: TWinUIStyleColour;
  Index: Integer;
  Rgb: Cardinal;
begin
  for Colour := Low(TWinUIStyleColour) to High(TWinUIStyleColour) do
  begin
    // The colour properties in order, TintSurfaces between the bases and the gradient
    Index := BAccentLight + Ord(Colour);
    if Colour >= TWinUIStyleColour.GradientFrom then
      Inc(Index);
    if BrushRgb(GetPropValue(Index), Rgb) then
      Colours[Colour] := Rgb
    else
      Colours[Colour] := -1;
  end;
  Result := CustomPalette(Title, Colours, TintSurfaces);
end;

function TWinUIStyleBook.OverrideCount: Integer;
var
  Part: string;
begin
  Result := 0;
  for Part in Overrides.Split([';']) do
    if Part.Contains('=') then
      Inc(Result);
end;

procedure TWinUIStyleBook.GetOverride(AIndex: Integer; out AKey: string; out ALight, ADark: Cardinal;
  out AHasLight, AHasDark: Boolean);
var
  Part, Key, Value: string;
  Rgb: Cardinal;
  Alpha: Byte;
  Index: Integer;
begin
  AKey := '';
  ALight := 0;
  ADark := 0;
  AHasLight := False;
  AHasDark := False;
  Index := -1;
  for Part in Overrides.Split([';']) do
  begin
    if not Part.Contains('=') then
      Continue;
    Inc(Index);
    if Index <> AIndex then
      Continue;
    Key := Part.Substring(0, Part.IndexOf('=')).Trim;
    Value := Part.Substring(Part.IndexOf('=') + 1).Trim;
    if not ParseRgb(Value, Rgb, Alpha) then
      Exit;
    AHasLight := not Key.StartsWith('Dark:', True);
    AHasDark := not Key.StartsWith('Light:', True);
    if Key.Contains(':') then
      Key := Key.Substring(Key.IndexOf(':') + 1).Trim;
    AKey := Key;
    // The alpha travels in the top byte
    ALight := (Cardinal(Alpha) shl 24) or Rgb;
    ADark := ALight;
    Exit;
  end;
end;

{ TWinUIStyler }

class procedure TWinUIStyler.DefineType(AType: TWinUICustomType);
begin
  inherited;
  AType.NonVisual := True;
  AType.AddProperty('Theme', TWinUIPropertyKind.Enum, 'SystemDefault', TypeInfo(TWinUIStylerTheme));
  AType.AddProperty('Preset', TWinUIPropertyKind.Enum, 'Fluent', TypeInfo(TWinUIStylerPreset));
  AType.AddProperty('AccentMode', TWinUIPropertyKind.Enum, 'Automatic', TypeInfo(TWinUIAccentMode));
  AType.AddProperty('AccentColor', TWinUIPropertyKind.Brush);
  AType.AddProperty('StyledSurfaces', TWinUIPropertyKind.Boolean, 'True');
  AType.AddProperty('Backdrop', TWinUIPropertyKind.Enum, 'Default', TypeInfo(TWinUIStylerBackdrop));
  AType.AddProperty('CornerStyle', TWinUIPropertyKind.Enum, 'Default', TypeInfo(TWinUICornerStyle));
  AType.AddProperty('Density', TWinUIPropertyKind.Enum, 'Standard', TypeInfo(TWinUIDensity));
  AType.AddProperty('AppFont', TWinUIPropertyKind.Text);
  AType.AddProperty('StyleBook', TWinUIPropertyKind.Text);
  AType.AddProperty('ThemePicker', TWinUIPropertyKind.Text);
  AType.AddProperty('PresetPicker', TWinUIPropertyKind.Text);
  AType.AddProperty('RememberChoice', TWinUIPropertyKind.Boolean, 'False');
  AType.AddProperty('StyledTitleBar', TWinUIPropertyKind.Boolean, 'True');
  AType.AddEvent('StyleChanged');
  // The Object Inspector lists the window's StyleBooks and the controls that can pick
  AType.SetEditor('StyleBook', 'stylebook');
  AType.SetEditor('ThemePicker', 'picker');
  AType.SetEditor('PresetPicker', 'picker');
end;

procedure TWinUIStyler.Initialize;
begin
  NonVisual($E790);
  FThemePickerListener := -1;
  FPresetPickerListener := -1;
  Loaded.Add(
    procedure(Sender: TObject; E: TWinUIRoutedEventArgs)
    begin
      FLoaded := True;
      FindScopeRoot;
      if not FRestored then
      begin
        FRestored := True;
        RestoreChoice;
      end;
      Activate;
      BindPickers;
    end);
  Unloaded.Add(
    procedure(Sender: TObject; E: TWinUIRoutedEventArgs)
    begin
      FLoaded := False;
      Deactivate;
    end);
  ActualThemeChanged.Add(
    procedure(Sender: TObject; E: TWinValue)
    begin
      if Refreshing or not FActive then
        Exit;
      if Current = Self then
        ApplyTitleBars;
      SyncPickers;
      Fire(0);
    end);
  // Active from the start: the window's XAML finds the dictionary while it loads
  Activate;
end;

destructor TWinUIStyler.Destroy;
begin
  Deactivate;
  FAccentTimer.Free;
  inherited;
end;

class function TWinUIStyler.Current: TWinUIStyler;
begin
  if Stylers = nil then
    Result := nil
  else
    Result := Stylers[High(Stylers)];
end;

class function TWinUIStyler.Palettes: TArray<TWinUIStylePalette>;
begin
  Result := StylePalettes;
end;

function TWinUIStyler.GetTheme: TWinUIStylerTheme;
begin
  Result := TWinUIStylerTheme(EnsureRange(GetInt32(PTheme), 0, Ord(High(TWinUIStylerTheme))));
end;

procedure TWinUIStyler.SetTheme(AValue: TWinUIStylerTheme);
begin
  SetInt32(PTheme, Ord(AValue));
end;

function TWinUIStyler.GetPreset: TWinUIStylerPreset;
begin
  Result := TWinUIStylerPreset(EnsureRange(GetInt32(PPreset), 0, Ord(High(TWinUIStylerPreset))));
end;

procedure TWinUIStyler.SetPreset(AValue: TWinUIStylerPreset);
begin
  SetInt32(PPreset, Ord(AValue));
end;

function TWinUIStyler.GetAccentMode: TWinUIAccentMode;
begin
  Result := TWinUIAccentMode(EnsureRange(GetInt32(PAccentMode), 0, Ord(High(TWinUIAccentMode))));
end;

procedure TWinUIStyler.SetAccentMode(AValue: TWinUIAccentMode);
begin
  SetInt32(PAccentMode, Ord(AValue));
end;

function TWinUIStyler.GetBackdrop: TWinUIStylerBackdrop;
begin
  Result := TWinUIStylerBackdrop(EnsureRange(GetInt32(PBackdrop), 0, Ord(High(TWinUIStylerBackdrop))));
end;

procedure TWinUIStyler.SetBackdrop(AValue: TWinUIStylerBackdrop);
begin
  SetInt32(PBackdrop, Ord(AValue));
end;

function TWinUIStyler.GetCornerStyle: TWinUICornerStyle;
begin
  Result := TWinUICornerStyle(EnsureRange(GetInt32(PCornerStyle), 0, Ord(High(TWinUICornerStyle))));
end;

procedure TWinUIStyler.SetCornerStyle(AValue: TWinUICornerStyle);
begin
  SetInt32(PCornerStyle, Ord(AValue));
end;

function TWinUIStyler.GetDensity: TWinUIDensity;
begin
  Result := TWinUIDensity(EnsureRange(GetInt32(PDensity), 0, Ord(High(TWinUIDensity))));
end;

procedure TWinUIStyler.SetDensity(AValue: TWinUIDensity);
begin
  SetInt32(PDensity, Ord(AValue));
end;

procedure TWinUIStyler.UseAccent(ARgb: Cardinal);
var
  Value: RADWinUI.Abi.Color;
begin
  Value.A := $FF;
  Value.R := (ARgb shr 16) and $FF;
  Value.G := (ARgb shr 8) and $FF;
  Value.B := ARgb and $FF;
  SetPropValue(PAccentColor, SolidColorBrush.New(Value));
  AccentMode := TWinUIAccentMode.Manual;
end;

function TWinUIStyler.Book: TWinUIStyleBook;
var
  Candidate: TWinUIStyleBook;
  Name: string;
  I: Integer;
begin
  Name := StyleBook.Trim;
  // With no name, the one StyleBook of the app
  if Name = '' then
  begin
    if Length(Books) = 1 then
      Exit(Books[0]);
    Exit(nil);
  end;
  // The newest first: a reload's book before the one it replaces, which leaves once unloaded
  for I := High(Books) downto 0 do
  begin
    Candidate := Books[I];
    if SameText(Candidate.Name, Name) then
      Exit(Candidate);
  end;
  Result := nil;
end;

/// Fluent, also for Preset Custom while its StyleBook is missing (deleted in the designer)
function TWinUIStyler.IsFluent: Boolean;
begin
  Result := (Preset = TWinUIStylerPreset.Fluent) or ((Preset = TWinUIStylerPreset.Custom) and (Book = nil));
end;

function TWinUIStyler.PresetName(APreset: TWinUIStylerPreset): string;
var
  StyleBookFound: TWinUIStyleBook;
begin
  if APreset <> TWinUIStylerPreset.Custom then
    Exit(StylePalettes[Ord(APreset)].Name);
  StyleBookFound := Book;
  if (StyleBookFound <> nil) and (StyleBookFound.Title.Trim <> '') then
    Result := StyleBookFound.Title.Trim
  else
    Result := 'Custom';
end;

function TWinUIStyler.Palette: TWinUIStylePalette;
var
  StyleBookFound: TWinUIStyleBook;
  Accent: Cardinal;
begin
  StyleBookFound := nil;
  if Preset = TWinUIStylerPreset.Custom then
    StyleBookFound := Book;
  if StyleBookFound <> nil then
    Result := StyleBookFound.Palette
  else if IsFluent then
    Result := FluentPalette
  else
    Result := StylePalettes[Ord(Preset)];
  if (AccentMode = TWinUIAccentMode.Manual) and BrushRgb(GetPropValue(PAccentColor), Accent) then
  begin
    Result.AccentDark := Accent;
    Result.AccentLight := Accent;
    Result.Bright := StyleMix(Accent, $FFFFFF, 0.35);
    Result.Deep := StyleMix(Accent, $000000, 0.35);
    if StyleLuminance(Accent) > 0.62 then
      Result.OnDark := $111113
    else
      Result.OnDark := $FFFFFF;
    Result.OnLight := Result.OnDark;
    Result.GradientFrom := Accent;
    Result.GradientTo := Result.Deep;
    Result.Glow1 := Accent;
    Result.Glow2 := Result.Bright;
    Result.Glow3 := Result.Deep;
  end;
end;

function TWinUIStyler.IsDark: Boolean;
begin
  case Theme of
    TWinUIStylerTheme.Dark: Result := True;
    TWinUIStylerTheme.Light: Result := False;
  else
    if FLoaded then
      Result := ActualTheme = TWinUIElementTheme.Dark
    else
      Result := not SystemUsesLightTheme;
  end;
end;

function TWinUIStyler.AccentRgb: Cardinal;
begin
  Result := StyleRoleColor(Palette, not IsDark, 'A');
end;

function TWinUIStyler.WindowHosted: Boolean;
begin
  Result := not CustomXamlDesignTime and (OwnerWindow is TWinUIWindow);
end;

// The top of the XAML this Styler is part of: the designer's content, or a
// VCL host's. A window's content when the Styler is in a window.
procedure TWinUIStyler.FindScopeRoot;
var
  Element: TWinUIFrameworkElement;
  Parent: TWinUIDependencyObject;
begin
  Element := Self;
  while True do
  begin
    Parent := Element.Parent;
    if not (Parent is TWinUIFrameworkElement) or (TWinUIFrameworkElement(Parent).Name = 'PreviewHost') then
      Break;
    // The designer shows the project's Styler beside a page that has none: it styles the preview area
    if (TWinUIFrameworkElement(Parent).Name = 'PreviewStyler') and
      (TWinUIFrameworkElement(Parent).Parent is TWinUIFrameworkElement) then
    begin
      FScopeRoot := TWinUIFrameworkElement(TWinUIFrameworkElement(Parent).Parent);
      Exit;
    end;
    Element := TWinUIFrameworkElement(Parent);
  end;
  if Element = Self then
    FScopeRoot := nil
  else
    FScopeRoot := Element;
end;

procedure TWinUIStyler.Activate;
var
  I: Integer;
begin
  // The newest Styler is in charge: a hot reload's, the designer's next load
  for I := High(Stylers) downto 0 do
    if Stylers[I] = Self then
      Delete(Stylers, I, 1);
  Stylers := Stylers + [Self];
  FActive := True;
  Changed;
end;

procedure TWinUIStyler.Deactivate;
const
  NoTheme = TWinUIElementTheme.Default;
var
  I: Integer;
  Window: TWinUIWindow;
  WasCurrent: Boolean;
begin
  if not FActive then
    Exit;
  FActive := False;
  WasCurrent := Current = Self;
  for I := High(Stylers) downto 0 do
    if Stylers[I] = Self then
      Delete(Stylers, I, 1);
  if FAccentTimer <> nil then
    FAccentTimer.Enabled := False;
  if not WasCurrent then
  begin
    // A Styler of its own area hands that area back
    if (FScopeRoot <> nil) and (Current <> nil) and (Current.FScopeRoot <> FScopeRoot) then
      try
        FScopeRoot.RequestedTheme := NoTheme;
      except
        on Exception do
          ;
      end;
    Exit;
  end;
  if Current <> nil then
  begin
    Current.Changed;
    Exit;
  end;
  // The last Styler is gone (deleted in the designer, its window closed): WinUI's own look again.
  // Each step on its own, so one that fails while the app shuts down leaves the others done.
  try
    InstallDictionary(BaseDictionary);
    FollowCorners(CornerRoots, WinUICorners);
  except
    on Exception do
      ;
  end;
  try
    if FScopeRoot <> nil then
      FScopeRoot.RequestedTheme := NoTheme;
  except
    on Exception do
      ;
  end;
  try
    if WindowHosted then
      for Window in TWinUIWindow.Windows do
      begin
        Window.Theme := NoTheme;
        ClearTitleBar(Window);
      end;
    RefreshAll;
  except
    on Exception do
      ;
  end;
end;

procedure TWinUIStyler.Changed;
var
  Queue: IDispatcherQueue;
  Me: TWinUIStyler;
begin
  if not FActive or (Current <> Self) then
    Exit;
  // Once loaded a change shows at once. While the XAML loads, all its attributes are
  // set one by one: one rebuild after them, at the latest when the Styler is loaded.
  if FLoaded then
  begin
    Rebuild;
    Exit;
  end;
  if FQueued then
    Exit;
  FQueued := True;
  Queue := (IntfOf(Self, IDependencyObject) as IDependencyObject).DispatcherQueue;
  Me := Self;
  if (Queue = nil) or not Queue.TryEnqueue(TDispatcherQueueHandler.Create(
    procedure
    var
      Styler: TWinUIStyler;
    begin
      for Styler in Stylers do
        if (Styler = Me) and Me.FQueued then
          Me.Rebuild;
    end)) then
    Rebuild;
end;

procedure TWinUIStyler.Rebuild;
var
  P: TWinUIStylePalette;
  Ramp: TAccentRamp;
  I: Integer;
  StyleBookFound: TWinUIStyleBook;
  NewDictionary, Compact: IResourceDictionary;
begin
  FQueued := False;
  if not FActive or (Current <> Self) then
    Exit;
  P := Palette;
  StyleBookFound := nil;
  if Preset = TWinUIStylerPreset.Custom then
    StyleBookFound := Book;
  // The accent ramp of Windows: Light2 is the accent of the dark theme, Dark1 of the light one
  Ramp[0] := StyleMix(P.AccentLight, $000000, 0.4);
  Ramp[1] := StyleMix(P.AccentLight, $000000, 0.2);
  Ramp[2] := P.AccentLight;
  Ramp[3] := StyleMix(P.AccentDark, P.AccentLight, 0.5);
  Ramp[4] := StyleMix(P.AccentDark, P.AccentLight, 0.25);
  Ramp[5] := P.AccentDark;
  Ramp[6] := StyleMix(P.AccentDark, $FFFFFF, 0.35);
  // Fluent on the Windows accent: Windows' own ramp
  if IsFluent and (AccentMode = TWinUIAccentMode.Automatic) and (WindowsAccent[3] <> 0) then
    for I := 0 to High(Ramp) do
      Ramp[I] := WindowsAccent[I];
  NewDictionary := LoadStyle(StyleXaml(P, True, P.HasRoom and StyledSurfaces, @Ramp, CornerStyle, StyleBookFound,
    AppFont, SeeThrough));
  if Density = TWinUIDensity.Compact then
    try
      Compact := RADWinUI.Abi.ResourceDictionary.New;
      Compact.Source := RADWinUI.Abi.Uri.New(WinStr('ms-appx:///Microsoft.UI.Xaml/DensityStyles/Compact.xaml'));
      NewDictionary.MergedDictionaries.Append(Compact);
    except
      on Exception do
        // Not every install has the compact sizing dictionary: the style still applies
        ;
    end;
  if not InstallDictionary(NewDictionary) then
    Exit;
  FollowCorners(CornerRoots, StyleCorners(CornerStyle, StyleBookFound));
  ApplyTheme;
  ApplyBackdrops;
  ApplyTitleBars;
  RefreshAll;
  UpdateAccentTimer;
  RefillPresetPicker;
  SyncPickers;
  Fire(0);
end;

procedure TWinUIStyler.ApplyTheme;
const
  Themes: array[TWinUIStylerTheme] of TWinUIElementTheme = (TWinUIElementTheme.Default, TWinUIElementTheme.Dark,
    TWinUIElementTheme.Light);
var
  Window: TWinUIWindow;
begin
  if WindowHosted then
    for Window in TWinUIWindow.Windows do
      Window.Theme := Themes[Theme]
  else if FScopeRoot <> nil then
    FScopeRoot.RequestedTheme := Themes[Theme];
end;

// The backdrop the window has of its own, before the Styler gave it another
function OwnBackdrop(AWindow: TWinUIWindow): TWinUIBackdrop;
begin
  if (OwnBackdrops = nil) or not OwnBackdrops.TryGetValue(AWindow, Result) then
    Result := AWindow.Backdrop;
end;

procedure TWinUIStyler.ApplyBackdrop(AWindow: TWinUIWindow);
const
  Backdrops: array[TWinUIStylerBackdrop] of TWinUIBackdrop = (TWinUIBackdrop.Mica, TWinUIBackdrop.None,
    TWinUIBackdrop.Mica, TWinUIBackdrop.MicaAlt, TWinUIBackdrop.Acrylic);
var
  Own: TWinUIBackdrop;
begin
  // An overlay or see-through window keeps its own
  if (AWindow.Backdrop = TWinUIBackdrop.Transparent) or (AWindow.WindowStyle <> TWinUIWindowStyle.Normal) then
    Exit;
  if Backdrop <> TWinUIStylerBackdrop.Default then
  begin
    if OwnBackdrops = nil then
      OwnBackdrops := TDictionary<TWinUIWindow, TWinUIBackdrop>.Create;
    if not OwnBackdrops.ContainsKey(AWindow) then
      OwnBackdrops.Add(AWindow, AWindow.Backdrop);
    AWindow.Backdrop := Backdrops[Backdrop];
  end
  // Default again: the window's own backdrop comes back
  else if (OwnBackdrops <> nil) and OwnBackdrops.TryGetValue(AWindow, Own) then
  begin
    OwnBackdrops.Remove(AWindow);
    AWindow.Backdrop := Own;
  end;
end;

/// True when the window shows a Mica, Mica Alt or Acrylic backdrop, so the page background lets it show
function TWinUIStyler.SeeThrough: Boolean;
var
  Window: TWinUIWindow;
  Shown: TWinUIBackdrop;
begin
  // The designer and VCL forms have no backdrop to show
  Result := False;
  if not WindowHosted then
    Exit;
  Window := TWinUIWindow(OwnerWindow);
  if (Window.WindowStyle <> TWinUIWindowStyle.Normal) or not Window.Transparency then
    Exit;
  case Backdrop of
    TWinUIStylerBackdrop.Default:
      Shown := OwnBackdrop(Window);
    TWinUIStylerBackdrop.None:
      Shown := TWinUIBackdrop.None;
  else
    Shown := TWinUIBackdrop.Mica;
  end;
  Result := Shown in [TWinUIBackdrop.Mica, TWinUIBackdrop.MicaAlt, TWinUIBackdrop.Acrylic];
end;

/// The tops of the XAML whose controls follow the corners of the style
function TWinUIStyler.CornerRoots: TArray<IDependencyObject>;
var
  Window: TWinUIWindow;
begin
  Result := nil;
  if WindowHosted then
  begin
    for Window in TWinUIWindow.Windows do
      if Window.Content <> nil then
        Result := Result + [TWinUIObject.IntfOf(Window.Content, IDependencyObject) as IDependencyObject];
  end
  else if FScopeRoot <> nil then
    Result := [TWinUIObject.IntfOf(FScopeRoot, IDependencyObject) as IDependencyObject];
end;

type
  /// A colour boxed for WinRT, IReference<Color>, as the title bar's colour properties take it
  TStylerColorRef = class(TWinRTDelegate, IInspectable, IReference_Color)
  strict private
    FColor: RADWinUI.Abi.Color;
  protected
    procedure GetIids(out AIidCount: Cardinal; out AIids: PGUID); safecall;
    function GetRuntimeClassName: HSTRING; safecall;
    function GetTrustLevel: TrustLevel; safecall;
    function get_Value: RADWinUI.Abi.Color; safecall;
  public
    constructor Create(AArgb: Cardinal);
  end;

constructor TStylerColorRef.Create(AArgb: Cardinal);
begin
  inherited Create;
  FColor.A := AArgb shr 24;
  FColor.R := (AArgb shr 16) and $FF;
  FColor.G := (AArgb shr 8) and $FF;
  FColor.B := AArgb and $FF;
end;

procedure TStylerColorRef.GetIids(out AIidCount: Cardinal; out AIids: PGUID);
begin
  AIidCount := 0;
  AIids := nil;
end;

function TStylerColorRef.GetRuntimeClassName: HSTRING;
begin
  Result := NewHString('Windows.Foundation.IReference`1<Windows.UI.Color>');
end;

function TStylerColorRef.GetTrustLevel: TrustLevel;
begin
  Result := 0;
end;

function TStylerColorRef.get_Value: RADWinUI.Abi.Color;
begin
  Result := FColor;
end;

function ColorRef(AArgb: Cardinal): IReference_Color;
begin
  Result := TStylerColorRef.Create(AArgb);
end;

/// The title bar in Windows' own colours again
procedure ClearTitleBar(AWindow: TWinUIWindow);
var
  Bar: TWinUIAppWindowTitleBar;
begin
  try
    Bar := AWindow.AppWindow.TitleBar;
    Bar.BackgroundColor := nil;
    Bar.InactiveBackgroundColor := nil;
    Bar.ForegroundColor := nil;
    Bar.InactiveForegroundColor := nil;
    Bar.ButtonBackgroundColor := nil;
    Bar.ButtonInactiveBackgroundColor := nil;
    Bar.ButtonForegroundColor := nil;
    Bar.ButtonInactiveForegroundColor := nil;
    Bar.ButtonHoverBackgroundColor := nil;
    Bar.ButtonHoverForegroundColor := nil;
    Bar.ButtonPressedBackgroundColor := nil;
    Bar.ButtonPressedForegroundColor := nil;
  except
    on Exception do
      ;
  end;
end;

/// The title bar in the style's colours: the room (or WinUI's window colour) behind it, the
/// text and caption glyphs in the theme's text colour, hover and press a step towards it.
/// A window that draws its own title bar keeps it, only its caption buttons follow.
procedure TWinUIStyler.ApplyTitleBar(AWindow: TWinUIWindow);
var
  Bar: TWinUIAppWindowTitleBar;
  P: TWinUIStylePalette;
  Dark, Own: Boolean;
  Room, Text, Faint: Cardinal;
begin
  if not WindowHosted or (AWindow.WindowStyle <> TWinUIWindowStyle.Normal) then
    Exit;
  try
    Bar := AWindow.AppWindow.TitleBar;
    if not StyledTitleBar then
    begin
      ClearTitleBar(AWindow);
      Exit;
    end;
    case Theme of
      TWinUIStylerTheme.Dark: Dark := True;
      TWinUIStylerTheme.Light: Dark := False;
    else
      Dark := not SystemUsesLightTheme;
    end;
    P := Palette;
    // The room, or WinUI's own window colours
    if P.HasRoom and StyledSurfaces and Dark then
      Room := P.DarkBase
    else if P.HasRoom and StyledSurfaces then
      Room := P.LightBase
    else if Dark then
      Room := $202020
    else
      Room := $F3F3F3;
    if Dark then
      Text := $FFFFFF
    else
      Text := $1A1A1A;
    Faint := StyleMix(Room, Text, 0.45);
    Own := AWindow.ExtendsContentIntoTitleBar;
    if not Own then
    begin
      Bar.BackgroundColor := ColorRef($FF000000 or Room);
      Bar.InactiveBackgroundColor := ColorRef($FF000000 or Room);
      Bar.ForegroundColor := ColorRef($FF000000 or Text);
      Bar.InactiveForegroundColor := ColorRef($FF000000 or Faint);
    end;
    // Over content of its own the buttons stay see-through
    if Own then
    begin
      Bar.ButtonBackgroundColor := ColorRef($00000000);
      Bar.ButtonInactiveBackgroundColor := ColorRef($00000000);
    end
    else
    begin
      Bar.ButtonBackgroundColor := ColorRef($FF000000 or Room);
      Bar.ButtonInactiveBackgroundColor := ColorRef($FF000000 or Room);
    end;
    Bar.ButtonForegroundColor := ColorRef($FF000000 or Text);
    Bar.ButtonInactiveForegroundColor := ColorRef($FF000000 or Faint);
    Bar.ButtonHoverBackgroundColor := ColorRef($FF000000 or StyleMix(Room, Text, 0.1));
    Bar.ButtonHoverForegroundColor := ColorRef($FF000000 or Text);
    Bar.ButtonPressedBackgroundColor := ColorRef($FF000000 or StyleMix(Room, Text, 0.18));
    Bar.ButtonPressedForegroundColor := ColorRef($FF000000 or Text);
  except
    on Exception do
      // A window without a title bar of its own, or one closing: nothing to colour
      ;
  end;
end;

procedure TWinUIStyler.ApplyTitleBars;
var
  Window: TWinUIWindow;
begin
  if WindowHosted then
    for Window in TWinUIWindow.Windows do
      ApplyTitleBar(Window);
end;

procedure TWinUIStyler.ApplyBackdrops;
var
  Window: TWinUIWindow;
begin
  if WindowHosted then
    for Window in TWinUIWindow.Windows do
      ApplyBackdrop(Window);
end;

procedure TWinUIStyler.RefreshAll;
var
  Window: TWinUIWindow;
  Kept: TWinUIElementTheme;
begin
  if Refreshing then
    Exit;
  Refreshing := True;
  try
    for Window in TWinUIWindow.Windows do
      Window.RefreshThemeResources;
    // XAML outside a TWinUIWindow, in a VCL form
    if (TWinUIWindow.Windows = nil) and (FScopeRoot <> nil) then
    begin
      Kept := FScopeRoot.RequestedTheme;
      if FScopeRoot.ActualTheme = TWinUIElementTheme.Dark then
        FScopeRoot.RequestedTheme := TWinUIElementTheme.Light
      else
        FScopeRoot.RequestedTheme := TWinUIElementTheme.Dark;
      FScopeRoot.RequestedTheme := Kept;
    end;
  finally
    Refreshing := False;
  end;
end;

procedure TWinUIStyler.UpdateAccentTimer;
var
  Follows: Boolean;
begin
  // Only the Windows accent changes by itself
  Follows := IsFluent and (AccentMode = TWinUIAccentMode.Automatic) and FActive;
  if Follows and (FAccentTimer = nil) then
  begin
    FAccentTimer := TWinUITimer.Create;
    FAccentTimer.Interval := 2000;
    FAccentTimer.OnTimer := AccentTick;
  end;
  if FAccentTimer <> nil then
    FAccentTimer.Enabled := Follows;
end;

procedure TWinUIStyler.AccentTick(Sender: TObject);
begin
  if FActive and (Current = Self) and ReadWindowsAccent then
    Changed;
end;

procedure TWinUIStyler.PropertyChanged(AIndex: Integer);
begin
  case AIndex of
    PTheme:
      begin
        if FActive and (Current = Self) then
        begin
          ApplyTheme;
          SyncPickers;
          Fire(0);
        end;
        SaveChoice;
      end;
    PThemePicker, PPresetPicker:
      BindPickers;
    PRememberChoice:
      SaveChoice;
    PStyledTitleBar:
      if FActive and (Current = Self) then
        ApplyTitleBars;
  else
    begin
      if AIndex = PPreset then
        SaveChoice;
      Changed;
    end;
  end;
end;

{ TWinUIStyler: the pickers }

procedure TWinUIStyler.UnbindPicker(var APicker: TWinUIObject; var AListener: Integer);
begin
  if (APicker <> nil) and (AListener >= 0) then
    if APicker is TWinUISelector then
      TWinUISelector(APicker).SelectionChanged.Remove(AListener)
    else if APicker is TWinUIRadioButtons then
      TWinUIRadioButtons(APicker).SelectionChanged.Remove(AListener)
    else if APicker is TWinUIToggleSwitch then
      TWinUIToggleSwitch(APicker).Toggled.Remove(AListener);
  APicker := nil;
  AListener := -1;
end;

function TWinUIStyler.FillPicker(APicker: TWinUIObject; const ANames: TArray<string>): Boolean;
var
  Items: TWinUIValueList;
  Name: string;
begin
  Result := False;
  if APicker is TWinUIItemsControl then
    Items := TWinUIItemsControl(APicker).Items
  else if APicker is TWinUIRadioButtons then
    Items := TWinUIRadioButtons(APicker).Items
  else
    Exit;
  // Items written in XAML stay: they are the choices in TWinUIStylerTheme or TWinUIStylerPreset order
  if Items.Count > 0 then
    Exit;
  for Name in ANames do
    Items.Add(Name);
  Result := True;
end;

function TWinUIStyler.PresetNames: TArray<string>;
var
  OnePreset: TWinUIStylerPreset;
begin
  Result := nil;
  for OnePreset := Low(TWinUIStylerPreset) to High(TWinUIStylerPreset) do
    if (OnePreset <> TWinUIStylerPreset.Custom) or (Book <> nil) then
      Result := Result + [PresetName(OnePreset)];
end;

procedure TWinUIStyler.RefillPresetPicker;
var
  Names: TArray<string>;
  Items: TWinUIValueList;
  Name: string;
begin
  // A StyleBook that comes or goes adds or takes away the Custom entry of a picker the Styler filled
  if (FPresetFilled = '') or (FPresetPicker = nil) then
    Exit;
  Names := PresetNames;
  if string.Join(#10, Names) = FPresetFilled then
    Exit;
  if FPresetPicker is TWinUIItemsControl then
    Items := TWinUIItemsControl(FPresetPicker).Items
  else if FPresetPicker is TWinUIRadioButtons then
    Items := TWinUIRadioButtons(FPresetPicker).Items
  else
    Exit;
  FSyncing := True;
  try
    Items.Clear;
    for Name in Names do
      Items.Add(Name);
  finally
    FSyncing := False;
  end;
  FPresetFilled := string.Join(#10, Names);
  SyncPickers;
end;

procedure TWinUIStyler.BindPickers;

  function Find(const AName: string): TWinUIObject;
  var
    Found: TWinValue;
  begin
    Result := nil;
    if AName.Trim = '' then
      Exit;
    Found := FindName(AName.Trim);
    if not Found.IsEmpty then
      Result := TWinUIObject.Wrap(Self, Found.Obj, TWinUIFrameworkElement);
  end;

  function Listen(APicker: TWinUIObject): Integer;
  var
    Me: TWinUIStyler;
    Picker: TWinUIObject;
  begin
    Me := Self;
    Picker := APicker;
    if APicker is TWinUISelector then
      Result := TWinUISelector(APicker).SelectionChanged.Add(
        procedure(Sender: TObject; E: TWinUISelectionChangedEventArgs)
        begin
          Me.PickerChanged(Picker);
        end)
    else if APicker is TWinUIRadioButtons then
      Result := TWinUIRadioButtons(APicker).SelectionChanged.Add(
        procedure(Sender: TObject; E: TWinUISelectionChangedEventArgs)
        begin
          Me.PickerChanged(Picker);
        end)
    else if APicker is TWinUIToggleSwitch then
      Result := TWinUIToggleSwitch(APicker).Toggled.Add(
        procedure(Sender: TObject; E: TWinUIRoutedEventArgs)
        begin
          Me.PickerChanged(Picker);
        end)
    else
      Result := -1;
  end;

var
  Names: TArray<string>;
  OneTheme: TWinUIStylerTheme;
begin
  UnbindPicker(FThemePicker, FThemePickerListener);
  UnbindPicker(FPresetPicker, FPresetPickerListener);
  FPresetFilled := '';
  if not FLoaded then
    Exit;
  FThemePicker := Find(ThemePicker);
  if FThemePicker <> nil then
  begin
    Names := nil;
    for OneTheme := Low(TWinUIStylerTheme) to High(TWinUIStylerTheme) do
      Names := Names + [ThemeNames[OneTheme]];
    FillPicker(FThemePicker, Names);
  end;
  FPresetPicker := Find(PresetPicker);
  if FPresetPicker is TWinUIToggleSwitch then
    FPresetPicker := nil;
  if FPresetPicker <> nil then
  begin
    Names := nil;
    Names := PresetNames;
    if FillPicker(FPresetPicker, Names) then
      FPresetFilled := string.Join(#10, Names);
  end;
  SyncPickers;
  if FThemePicker <> nil then
    FThemePickerListener := Listen(FThemePicker);
  if FPresetPicker <> nil then
    FPresetPickerListener := Listen(FPresetPicker);
end;

procedure TWinUIStyler.SyncPickers;

  procedure Select(APicker: TWinUIObject; AIndex: Integer);
  begin
    // An index the picker has no item for leaves nothing selected, WinUI refuses it
    if (APicker is TWinUIItemsControl) and (AIndex >= TWinUIItemsControl(APicker).Items.Count) then
      AIndex := -1
    else if (APicker is TWinUIRadioButtons) and (AIndex >= TWinUIRadioButtons(APicker).Items.Count) then
      AIndex := -1;
    if APicker is TWinUISelector then
    begin
      if TWinUISelector(APicker).SelectedIndex <> AIndex then
        TWinUISelector(APicker).SelectedIndex := AIndex;
    end
    else if APicker is TWinUIRadioButtons then
    begin
      if TWinUIRadioButtons(APicker).SelectedIndex <> AIndex then
        TWinUIRadioButtons(APicker).SelectedIndex := AIndex;
    end;
  end;

begin
  if FSyncing then
    Exit;
  FSyncing := True;
  try
    if FThemePicker is TWinUIToggleSwitch then
    begin
      if TWinUIToggleSwitch(FThemePicker).IsOn <> IsDark then
        TWinUIToggleSwitch(FThemePicker).IsOn := IsDark;
    end
    else if FThemePicker <> nil then
      Select(FThemePicker, Ord(Theme));
    // Custom without its StyleBook has no entry: nothing is selected
    if (FPresetPicker <> nil) and ((Preset <> TWinUIStylerPreset.Custom) or (Book <> nil)) then
      Select(FPresetPicker, Ord(Preset))
    else if FPresetPicker <> nil then
      Select(FPresetPicker, -1);
  finally
    FSyncing := False;
  end;
end;

procedure TWinUIStyler.PickerChanged(APicker: TWinUIObject);
var
  Index: Integer;
begin
  if FSyncing then
    Exit;
  if APicker is TWinUIToggleSwitch then
  begin
    if TWinUIToggleSwitch(APicker).IsOn then
      Theme := TWinUIStylerTheme.Dark
    else
      Theme := TWinUIStylerTheme.Light;
    Exit;
  end;
  if APicker is TWinUISelector then
    Index := TWinUISelector(APicker).SelectedIndex
  else if APicker is TWinUIRadioButtons then
    Index := TWinUIRadioButtons(APicker).SelectedIndex
  else
    Exit;
  if Index < 0 then
    Exit;
  if APicker = FThemePicker then
  begin
    if Index <= Ord(High(TWinUIStylerTheme)) then
      Theme := TWinUIStylerTheme(Index);
  end
  else if APicker = FPresetPicker then
  begin
    if Index <= Ord(High(TWinUIStylerPreset)) then
      Preset := TWinUIStylerPreset(Index);
  end;
end;

{ TWinUIStyler: what the user picked, kept for the next start }

procedure TWinUIStyler.SaveChoice;
begin
  if not FLoaded or not FRestored or not RememberChoice or CustomXamlDesignTime then
    Exit;
  WriteChoice('Theme', Ord(Theme));
  WriteChoice('Preset', Ord(Preset));
end;

procedure TWinUIStyler.RestoreChoice;
var
  ThemeValue, PresetValue: Integer;
  HasTheme, HasPreset: Boolean;
begin
  if not RememberChoice or CustomXamlDesignTime then
    Exit;
  // Both are read first: setting the theme saves the choice, preset included, over the kept one
  HasTheme := ReadChoice('Theme', ThemeValue) and (ThemeValue >= 0) and (ThemeValue <= Ord(High(TWinUIStylerTheme)));
  HasPreset := ReadChoice('Preset', PresetValue) and (PresetValue >= 0) and
    (PresetValue <= Ord(High(TWinUIStylerPreset)));
  if HasTheme then
    Theme := TWinUIStylerTheme(ThemeValue);
  if HasPreset then
    Preset := TWinUIStylerPreset(PresetValue);
end;

// Windows opened later get the theme and the backdrop of the app
procedure StylerWindowShow(AWindow: TWinUIWindow);
const
  Themes: array[TWinUIStylerTheme] of TWinUIElementTheme = (TWinUIElementTheme.Default, TWinUIElementTheme.Dark,
    TWinUIElementTheme.Light);
var
  Styler: TWinUIStyler;
begin
  Styler := TWinUIStyler.Current;
  if (Styler = nil) or CustomXamlDesignTime then
    Exit;
  AWindow.Theme := Themes[Styler.Theme];
  Styler.ApplyBackdrop(AWindow);
  Styler.ApplyTitleBar(AWindow);
end;

initialization
  OnResourcesReady(InstallBaseDictionary);
  OnApplicationShutdown(ReleaseResources);
  TWinUICustomControls.Register(TWinUIStyler, 'Styler', ThemingCategory);
  TWinUICustomControls.Register(TWinUIStyleBook, 'StyleBook', ThemingCategory);
  WindowShowHook := StylerWindowShow;
end.
