unit PrismTheme;

{
  Prism's look: ten gem themes, each with a dark and a light appearance, plus
  one that follows the Windows accent. Every page keeps its own brushes in
  Page.Resources, so the designer shows it as it runs. ApplyLook recolours
  those brushes in place: whatever uses them changes at once, also the
  controls' own state brushes, such as a toggle switch that is on.
}

interface

uses
  RADWinUI.Framework,
  RADWinUI.Xaml;

type
  TGem = record
    Name, Note: string;
    /// <summary>The accent in the dark and in the light appearance (Onyx and Diamond swap black and white).</summary>
    AccentDark, AccentLight: Cardinal;
    /// <summary>A lighter and a deeper tone of the accent, for gradients and hover states.</summary>
    Bright, Deep: Cardinal;
    /// <summary>Text on the accent: white, or near black on a pale accent.</summary>
    OnDark, OnLight: Cardinal;
    /// <summary>The room behind the panels.</summary>
    DarkBase, LightBase: Cardinal;
    /// <summary>The appearance the gem opens with when Appearance is System default.</summary>
    PrefersLight: Boolean;
  end;

const
  ThemeNames: array[0..2] of string = ('System default', 'Dark', 'Light');
  NavigationNames: array[0..1] of string = ('Sidebar', 'Floating dock');

var
  /// <summary>Gem 10 takes its colours from the Windows accent, see ReadWindowsAccent.</summary>
  Gems: array[0..10] of TGem = (
    (Name: 'Sapphire'; Note: 'Deep blue'; AccentDark: $4F5BF5; AccentLight: $3B47E0; Bright: $8F98FF; Deep: $2A33B8;
     OnDark: $FFFFFF; OnLight: $FFFFFF; DarkBase: $080B26; LightBase: $EEF0FA; PrefersLight: False),
    (Name: 'Emerald'; Note: 'Vivid green'; AccentDark: $2BD47A; AccentLight: $14A85A; Bright: $7CF0B0; Deep: $0E7A43;
     OnDark: $04140B; OnLight: $FFFFFF; DarkBase: $05160E; LightBase: $ECF6F0; PrefersLight: False),
    (Name: 'Rubellite'; Note: 'Intense pink'; AccentDark: $F0438C; AccentLight: $D0186B; Bright: $FF8DBE; Deep: $96104C;
     OnDark: $FFFFFF; OnLight: $FFFFFF; DarkBase: $1A0712; LightBase: $FBEEF3; PrefersLight: True),
    (Name: 'Topaz'; Note: 'Imperial orange'; AccentDark: $FF7A2E; AccentLight: $E8590C; Bright: $FFAE73; Deep: $B33F04;
     OnDark: $FFFFFF; OnLight: $FFFFFF; DarkBase: $1A0F07; LightBase: $F6F0E8; PrefersLight: True),
    (Name: 'Amethyst'; Note: 'Violet'; AccentDark: $9A6BFF; AccentLight: $7C4DE8; Bright: $C8B2FF; Deep: $5A2BC2;
     OnDark: $FFFFFF; OnLight: $FFFFFF; DarkBase: $120A26; LightBase: $F2EFFB; PrefersLight: False),
    (Name: 'Aquamarine'; Note: 'Light blue'; AccentDark: $4FCBF5; AccentLight: $0A93C9; Bright: $9BE3FF; Deep: $06709E;
     OnDark: $04161F; OnLight: $FFFFFF; DarkBase: $06202C; LightBase: $EBF5F9; PrefersLight: False),
    (Name: 'Peridot'; Note: 'Lime green'; AccentDark: $C8F135; AccentLight: $86A80C; Bright: $E4FF84; Deep: $6C8A06;
     OnDark: $141A04; OnLight: $FFFFFF; DarkBase: $10140A; LightBase: $F4F7E9; PrefersLight: False),
    (Name: 'Tourmaline'; Note: 'Teal'; AccentDark: $2CC2B4; AccentLight: $15877F; Bright: $7FE6DA; Deep: $0C625C;
     OnDark: $04171A; OnLight: $FFFFFF; DarkBase: $061715; LightBase: $F3EEE4; PrefersLight: True),
    (Name: 'Onyx'; Note: 'Black and ivory'; AccentDark: $F2EDE1; AccentLight: $1C1C1F; Bright: $8A8A90; Deep: $000000;
     OnDark: $141416; OnLight: $F7F3EA; DarkBase: $0B0B0C; LightBase: $F1F0EC; PrefersLight: True),
    (Name: 'Diamond'; Note: 'White and sparkle'; AccentDark: $FFFFFF; AccentLight: $111113; Bright: $9A9CA3; Deep: $000000;
     OnDark: $111113; OnLight: $FFFFFF; DarkBase: $0D0E11; LightBase: $F3F4F6; PrefersLight: True),
    (Name: 'Windows accent'; Note: 'Your accent'; AccentDark: $4CC2FF; AccentLight: $0067C0; Bright: $99EBFF; Deep: $003E92;
     OnDark: $000000; OnLight: $FFFFFF; DarkBase: $0A0F18; LightBase: $EFF2F6; PrefersLight: False));

  /// <summary>The gem in use, an index of Gems. 10 follows the Windows accent.</summary>
  GemIndex: Integer = 0;
  /// <summary>0 as Windows (or as the gem prefers), 1 dark, 2 light.</summary>
  ThemeMode: Integer = 0;
  /// <summary>0 sidebar, 1 floating dock.</summary>
  NavigationMode: Integer = 0;
  /// <summary>The sidebar shows icons only.</summary>
  SidebarCollapsed: Boolean = False;
  /// <summary>The theme in effect is light. The main window sets it from its actual theme.</summary>
  IsLight: Boolean;
  /// <summary>Cards enter with motion and the glows drift.</summary>
  Motion: Boolean = True;

procedure LoadSettings;
procedure SaveSettings;
/// <summary>Reads the Windows accent into the last gem. True when it changed since the last call.</summary>
function ReadWindowsAccent: Boolean;
/// <summary>The accent of the gem in use, for the appearance in effect.</summary>
function AccentColor: Cardinal;
/// <summary>The accent of AIndex for a swatch, as it shows in the appearance in effect.</summary>
function SwatchColor(AIndex: Integer): Cardinal;
/// <summary>Recolours the brushes of AResources for the gem and the appearance.</summary>
procedure ApplyLook(AResources: TWinUIResourceDictionary);
/// <summary>
///   The brush AKey of AResources, wrapped for AOwner. Code that paints with it follows every
///   change of gem and appearance, since ApplyLook recolours that very brush.
/// </summary>
function ThemeBrush(AOwner: TWinUIObject; AResources: TWinUIResourceDictionary; const AKey: string): TWinUIBrush;
/// <summary>A colour of the theme as a WinUI colour, for brushes made in code.</summary>
function ThemeColour(ARgb: Cardinal; AAlpha: Byte = $FF): TWinUIColor;

implementation

uses
  Winapi.Windows,
  System.SysUtils,
  System.Math,
  System.Win.Registry,
  RADWinUI.Interop.Core,
  RADWinUI.Abi;

const
  SettingsKey = 'Software\RADWinUI\Prism';

  // Which colour each brush takes, one letter per gradient stop, the alpha of XAML kept:
  //   A accent, L bright, D deep, T accent text (bright on dark, deep on light), O text on the accent,
  //   B the room, P a panel, C a card, K a field or chip inside a card, N neutral ink, W white,
  //   1 glow (accent), 2 glow (bright), 3 glow (deep or bright in light),
  //   g good, w warm, h hot, c cold.
  Roles: array[0..89] of array[0..1] of string = (
    ('Accent', 'A'),
    ('AccentSoft', 'A'),
    ('AccentFaint', 'A'),
    ('AccentText', 'T'),
    ('OnAccent', 'O'),
    ('AccentGradient', 'LAD'),
    ('FunnelBrush', 'AAA'),
    ('BarBrush', 'LA'),
    ('AreaBrush', 'AA'),
    ('Glow1', '111'),
    ('Glow2', '222'),
    ('Glow3', '333'),
    ('BaseBrush', 'B'),
    ('PanelBrush', 'P'),
    ('CardBrush', 'C'),
    ('FieldBrush', 'K'),
    ('PopupBrush', 'P'),
    ('RimBrush', 'N'),
    ('LineBrush', 'N'),
    ('TextBrush', 'N'),
    ('MutedBrush', 'N'),
    ('FaintBrush', 'N'),
    ('Ink08', 'N'),
    ('Ink0D', 'N'),
    ('Ink14', 'N'),
    ('Ink1F', 'N'),
    ('Ink33', 'N'),
    ('Ink80', 'N'),
    ('InkCC', 'N'),
    ('GoodBrush', 'g'),
    ('GoodSoftBrush', 'g'),
    ('WarmBrush', 'w'),
    ('WarmSoftBrush', 'w'),
    ('HotBrush', 'h'),
    ('HotSoftBrush', 'h'),
    ('ColdBrush', 'c'),
    ('ColdSoftBrush', 'c'),
    ('AccentButtonBackground', 'A'),
    ('AccentButtonBackgroundPointerOver', 'L'),
    ('AccentButtonBackgroundPressed', 'D'),
    ('AccentButtonForeground', 'O'),
    ('AccentButtonForegroundPointerOver', 'O'),
    ('AccentButtonForegroundPressed', 'O'),
    ('ToggleSwitchFillOn', 'A'),
    ('ToggleSwitchFillOnPointerOver', 'L'),
    ('ToggleSwitchFillOnPressed', 'D'),
    ('ToggleSwitchKnobFillOn', 'O'),
    ('ToggleSwitchKnobFillOnPointerOver', 'O'),
    ('ToggleSwitchKnobFillOnPressed', 'O'),
    ('SliderTrackValueFill', 'A'),
    ('SliderTrackValueFillPointerOver', 'L'),
    ('SliderTrackValueFillPressed', 'D'),
    ('SliderThumbBackground', 'A'),
    ('SliderThumbBackgroundPointerOver', 'L'),
    ('ToggleButtonBackgroundChecked', 'A'),
    ('ToggleButtonBackgroundCheckedPointerOver', 'L'),
    ('ToggleButtonBackgroundCheckedPressed', 'D'),
    ('ToggleButtonForegroundChecked', 'O'),
    ('ToggleButtonForegroundCheckedPointerOver', 'O'),
    ('ToggleButtonForegroundCheckedPressed', 'O'),
    ('ToggleButtonBorderBrushChecked', 'A'),
    ('ToggleButtonBorderBrushCheckedPointerOver', 'L'),
    ('ListViewItemBackgroundSelected', 'A'),
    ('ListViewItemBackgroundSelectedPointerOver', 'A'),
    ('ListViewItemBackgroundSelectedPressed', 'A'),
    ('ListViewItemSelectionIndicatorBrush', 'A'),
    ('ProgressBarForeground', 'A'),
    ('CheckBoxCheckBackgroundFillChecked', 'A'),
    ('CheckBoxCheckBackgroundFillCheckedPointerOver', 'L'),
    ('CheckBoxCheckGlyphForegroundChecked', 'O'),
    ('ButtonBackground', 'K'),
    ('ButtonBackgroundPointerOver', 'N'),
    ('ButtonBackgroundPressed', 'N'),
    ('ButtonBorderBrush', 'N'),
    ('ButtonBorderBrushPointerOver', 'N'),
    ('ButtonBorderBrushPressed', 'N'),
    ('ButtonForeground', 'N'),
    ('ButtonForegroundPointerOver', 'N'),
    ('ButtonForegroundPressed', 'N'),
    ('ToggleButtonBackground', 'K'),
    ('ToggleButtonBackgroundPointerOver', 'N'),
    ('ToggleButtonBorderBrush', 'N'),
    ('ToggleButtonForeground', 'N'),
    ('ListViewItemBackgroundPointerOver', 'N'),
    ('TextControlBackground', 'K'),
    ('TextControlBackgroundPointerOver', 'K'),
    ('TextControlBackgroundFocused', 'C'),
    ('TextControlBorderBrush', 'N'),
    ('TextControlBorderBrushPointerOver', 'N'),
    ('TextControlForeground', 'N'));

  DarkInk = $FFFFFF;
  LightInk = $15161B;

type
  // Windows.UI.ViewManagement.IUISettings3, for the accent colours of Windows
  IUISettings3 = interface(IInspectable)
    ['{03021BE4-5254-4781-8194-5168F7D06D7B}']
    function GetColorValue(ADesiredColor: Integer; out AValue: Color): HRESULT; stdcall;
  end;

const
  // Windows.UI.ViewManagement.UIColorType
  ColorAccentDark2 = 3;
  ColorAccentDark1 = 4;
  ColorAccent = 5;
  ColorAccentLight1 = 6;
  ColorAccentLight2 = 7;

var
  UISettings: IUISettings3;

function ReadValue(const AName, ADefault: string): string;
var
  Registry: TRegistry;
begin
  Result := ADefault;
  Registry := TRegistry.Create(KEY_READ);
  try
    Registry.RootKey := HKEY_CURRENT_USER;
    if Registry.OpenKeyReadOnly(SettingsKey) and Registry.ValueExists(AName) then
      Result := Registry.ReadString(AName);
  finally
    Registry.Free;
  end;
end;

procedure WriteValue(const AName, AValue: string);
var
  Registry: TRegistry;
begin
  Registry := TRegistry.Create;
  try
    Registry.RootKey := HKEY_CURRENT_USER;
    if Registry.OpenKey(SettingsKey, True) then
      Registry.WriteString(AName, AValue);
  finally
    Registry.Free;
  end;
end;

procedure LoadSettings;
begin
  GemIndex := EnsureRange(StrToIntDef(ReadValue('Gem', '0'), 0), 0, High(Gems));
  ThemeMode := EnsureRange(StrToIntDef(ReadValue('Theme', '0'), 0), 0, High(ThemeNames));
  NavigationMode := EnsureRange(StrToIntDef(ReadValue('Navigation', '0'), 0), 0, High(NavigationNames));
  SidebarCollapsed := ReadValue('Collapsed', '0') = '1';
  Motion := ReadValue('Motion', '1') = '1';
end;

procedure SaveSettings;
const
  Flags: array[Boolean] of string = ('0', '1');
begin
  WriteValue('Gem', IntToStr(GemIndex));
  WriteValue('Theme', IntToStr(ThemeMode));
  WriteValue('Navigation', IntToStr(NavigationMode));
  WriteValue('Collapsed', Flags[SidebarCollapsed]);
  WriteValue('Motion', Flags[Motion]);
end;

function Rgb(const AColor: Color): Cardinal;
begin
  Result := (Cardinal(AColor.R) shl 16) or (Cardinal(AColor.G) shl 8) or AColor.B;
end;

function ReadWindowsAccent: Boolean;
var
  Instance: Pointer;
  Settings: IInspectable;
  Value: Color;
  Gem: TGem;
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
  Gem := Gems[High(Gems)];
  if Succeeded(UISettings.GetColorValue(ColorAccentLight2, Value)) then
    Gem.AccentDark := Rgb(Value);
  if Succeeded(UISettings.GetColorValue(ColorAccentDark1, Value)) then
    Gem.AccentLight := Rgb(Value);
  if Succeeded(UISettings.GetColorValue(ColorAccentLight1, Value)) then
    Gem.Bright := Rgb(Value);
  if Succeeded(UISettings.GetColorValue(ColorAccentDark2, Value)) then
    Gem.Deep := Rgb(Value);
  Result := (Gem.AccentDark <> Gems[High(Gems)].AccentDark) or (Gem.AccentLight <> Gems[High(Gems)].AccentLight);
  Gems[High(Gems)] := Gem;
end;

// AFrom moved towards ATo by AAmount (0 to 1), per channel
function Mix(AFrom, ATo: Cardinal; AAmount: Double): Cardinal;
var
  Shift: Integer;
  A, B: Integer;
begin
  Result := 0;
  for Shift in [16, 8, 0] do
  begin
    A := (AFrom shr Shift) and $FF;
    B := (ATo shr Shift) and $FF;
    Result := Result or (Cardinal(EnsureRange(Round(A + (B - A) * AAmount), 0, 255)) shl Shift);
  end;
end;

function AccentColor: Cardinal;
begin
  if IsLight then
    Result := Gems[GemIndex].AccentLight
  else
    Result := Gems[GemIndex].AccentDark;
end;

function SwatchColor(AIndex: Integer): Cardinal;
begin
  if IsLight then
    Result := Gems[AIndex].AccentLight
  else
    Result := Gems[AIndex].AccentDark;
end;

function ThemeColour(ARgb: Cardinal; AAlpha: Byte): TWinUIColor;
begin
  Result.A := AAlpha;
  Result.R := (ARgb shr 16) and $FF;
  Result.G := (ARgb shr 8) and $FF;
  Result.B := ARgb and $FF;
end;

// The colours of the gem's room: the panels and cards carry a little of the accent,
// so every gem has its own dark (navy, forest, plum, ...) and its own paper in light.
function RoleColor(ARole: Char): Cardinal;
var
  Gem: TGem;
  Base, Tint: Cardinal;
begin
  Gem := Gems[GemIndex];
  if IsLight then
  begin
    Base := Gem.LightBase;
    Tint := Gem.AccentLight;
  end
  else
  begin
    Base := Gem.DarkBase;
    Tint := Gem.AccentDark;
  end;
  // Onyx and Diamond are neutral: their room takes no tint
  if GemIndex in [8, 9] then
    Tint := Base;
  case ARole of
    'A': Result := AccentColor;
    'L': if IsLight then Result := Mix(Gem.AccentLight, $FFFFFF, 0.2) else Result := Gem.Bright;
    'D': Result := Gem.Deep;
    'T': if IsLight then Result := Gem.AccentLight else Result := Mix(Gem.AccentDark, $FFFFFF, 0.25);
    'O': if IsLight then Result := Gem.OnLight else Result := Gem.OnDark;
    'B': Result := Base;
    'P': if IsLight then Result := Mix($FFFFFF, Base, 0.35) else Result := Mix(Mix(Base, Tint, 0.07), $FFFFFF, 0.03);
    'C': if IsLight then Result := $FFFFFF else Result := Mix(Mix(Base, Tint, 0.12), $FFFFFF, 0.05);
    'K': if IsLight then Result := Mix(Base, Tint, 0.04) else Result := Mix(Mix(Base, Tint, 0.18), $FFFFFF, 0.08);
    'N': if IsLight then Result := LightInk else Result := DarkInk;
    'W': Result := $FFFFFF;
    '1': Result := AccentColor;
    '2': if IsLight then Result := Mix(Gem.AccentLight, $FFFFFF, 0.4) else Result := Gem.Bright;
    '3': if IsLight then Result := Mix(Gem.AccentLight, $FFFFFF, 0.6) else Result := Gem.Deep;
    'g': if IsLight then Result := $13874F else Result := $4ADE9A;
    'w': if IsLight then Result := $B26A00 else Result := $F5B84A;
    'h': if IsLight then Result := $C4243A else Result := $FF6B7D;
    'c': if IsLight then Result := $2563C9 else Result := $7CB2FF;
  else
    Result := AccentColor;
  end;
end;

// The alpha a neutral brush has in the XAML, or -1 for the others. Faint ink gets a
// step more in the light appearance, where grey on white reads weaker than on dark.
function InkStrength(const AKey: string): Integer;
begin
  if AKey = 'MutedBrush' then
    Result := $A6
  else if AKey = 'FaintBrush' then
    Result := $6B
  else if AKey = 'TextBrush' then
    Result := $F2
  else if Copy(AKey, 1, 3) = 'Ink' then
    Result := StrToInt('$' + Copy(AKey, 4, 2))
  else
    Result := -1;
end;

function Recolour(const AOld: Color; ARgb: Cardinal): Color;
begin
  Result.A := AOld.A;
  Result.R := (ARgb shr 16) and $FF;
  Result.G := (ARgb shr 8) and $FF;
  Result.B := ARgb and $FF;
end;

procedure RecolourStops(const AStops: IVector_GradientStop; const ARoles: string);
var
  I: Cardinal;
  Stop: IGradientStop;
begin
  if (AStops = nil) or (AStops.Size = 0) then
    Exit;
  for I := 0 to AStops.Size - 1 do
  begin
    Stop := AStops.GetAt(I);
    Stop.Color := Recolour(Stop.Color, RoleColor(ARoles[Min(Integer(I) + 1, Length(ARoles))]));
  end;
end;

function ThemeBrush(AOwner: TWinUIObject; AResources: TWinUIResourceDictionary; const AKey: string): TWinUIBrush;
var
  Map: IMap_Object_Object;
  Key: IInspectable;
begin
  Result := nil;
  if (AResources = nil) or not Supports(AResources.Intf, IMap_Object_Object, Map) then
    Exit;
  Key := PropertyValue.CreateString(WinStr(AKey));
  if Map.HasKey(Key) then
    Result := TWinUIBrush(TWinUIObject.Wrap(AOwner, Map.Lookup(Key), TWinUIBrush));
end;

procedure ApplyLook(AResources: TWinUIResourceDictionary);
var
  Map: IMap_Object_Object;
  Key, Value: IInspectable;
  Solid: ISolidColorBrush;
  Shade: Color;
  Strength: Integer;
  Gradient: IGradientBrush;
  Radial: IRadialGradientBrush;
  Stops: IVector_GradientStop;
  I: Integer;
begin
  if (AResources = nil) or not Supports(AResources.Intf, IMap_Object_Object, Map) then
    Exit;
  for I := 0 to High(Roles) do
  begin
    Key := PropertyValue.CreateString(WinStr(Roles[I][0]));
    if not Map.HasKey(Key) then
      Continue;
    // A lookup also searches merged and system dictionaries. A key this dictionary does not
    // define can return a shared, sealed system brush that refuses changes, so skip it.
    try
      Value := Map.Lookup(Key);
      if Supports(Value, ISolidColorBrush, Solid) then
      begin
        Shade := Recolour(Solid.Color, RoleColor(Roles[I][1][1]));
        Strength := InkStrength(Roles[I][0]);
        if Strength >= 0 then
        begin
          Shade.A := Strength;
          if IsLight and (Shade.A >= $60) and (Shade.A <= $B0) then
            Shade.A := Shade.A + $26;
        end;
        Solid.Color := Shade;
      end
      else if Supports(Value, IGradientBrush, Gradient) then
        RecolourStops(Gradient.GradientStops, Roles[I][1])
      else if Supports(Value, IRadialGradientBrush, Radial) and Supports(Radial.GradientStops, IVector_GradientStop, Stops) then
        RecolourStops(Stops, Roles[I][1]);
    except
      on Exception do
        Continue;
    end;
  end;
end;

end.
