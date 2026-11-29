unit ClinicTheme;

{
  Stride's look: the theme (as Windows, dark or light), the accent colour
  (the Windows accent or one of four scenes), the strength of the glass, and
  what the app remembers between starts. Every page keeps its own brushes in
  Page.Resources, so the designer shows it as it runs. ApplyLook recolours
  those brushes in place: whatever uses them changes at once, also the
  controls' own state brushes, such as a toggle switch that is on.
}

interface

uses
  RADWinUI.Xaml;

type
  TScene = record
    Name: string;
    Accent, Light, Deep: Cardinal;
    Glow1, Glow2, Glow3: Cardinal;
  end;

const
  ThemeNames: array[0..2] of string = ('System default', 'Dark', 'Light');

var
  /// <summary>Scene 0 takes its colours from the Windows accent, see ReadWindowsAccent.</summary>
  Scenes: array[0..4] of TScene = (
    (Name: 'Windows accent'; Accent: $0078D4; Light: $60CDFF; Deep: $005A9E; Glow1: $0078D4; Glow2: $4CC2FF; Glow3: $2A3A6E),
    (Name: 'Coral'; Accent: $F0443A; Light: $FF8A78; Deep: $B81E2B; Glow1: $E0342C; Glow2: $F08A3C; Glow3: $2A3A6E),
    (Name: 'Lagoon'; Accent: $14B8A6; Light: $6EE7D8; Deep: $0D7A70; Glow1: $0FA3A0; Glow2: $2D7FF0; Glow3: $1E2A6E),
    (Name: 'Iris'; Accent: $8B5CF6; Light: $C4B5FD; Deep: $5B21B6; Glow1: $7C3AED; Glow2: $E0479E; Glow3: $1E3A8A),
    (Name: 'Amber'; Accent: $F59E0B; Light: $FCD34D; Deep: $B45309; Glow1: $F08A1C; Glow2: $D9481C; Glow3: $3A2A1E));

  /// <summary>The scene in use, an index of Scenes. 0 follows the Windows accent.</summary>
  SceneIndex: Integer;
  /// <summary>0 as Windows, 1 dark, 2 light.</summary>
  ThemeMode: Integer;
  /// <summary>The theme in effect is light. The main window sets it from its actual theme.</summary>
  IsLight: Boolean;
  /// <summary>How opaque the glass tint is, 0.15 (clear) to 0.85 (frosted).</summary>
  GlassLevel: Double = 0.42;
  /// <summary>The desktop shows through the window, blurred.</summary>
  DesktopGlass: Boolean = True;
  /// <summary>The glows drift and the cards enter with motion.</summary>
  Motion: Boolean = True;
  /// <summary>Patients check in while the app runs.</summary>
  LiveDesk: Boolean = True;

procedure LoadSettings;
procedure SaveSettings;
/// <summary>Reads the Windows accent into scene 0. True when it changed since the last call.</summary>
function ReadWindowsAccent: Boolean;
/// <summary>Recolours the brushes of AResources for the theme and the scene, and sets the glass strength.</summary>
procedure ApplyLook(AResources: TWinUIResourceDictionary);

implementation

uses
  Winapi.Windows,
  System.SysUtils,
  System.Math,
  System.Win.Registry,
  RADWinUI.Interop.Core,
  RADWinUI.Abi,
  RADWinUI.Framework;

const
  SettingsKey = 'Software\RADWinUI\Stride';

  // The neutral colour: white on dark glass, near black on light glass
  DarkInk = $FFFFFF;
  LightInk = $1B1D24;

  // Which colour each brush takes, one letter per gradient stop, the alpha of XAML kept:
  //   A accent, L light, D deep, T accent text (light on dark, deep on light), 1-3 the glows,
  //   N neutral ink, W always white, H hot (white on dark, deep on light),
  //   S a schedule slot, B the room behind the glass, F a focused text box,
  //   g good, w warning, i information.
  Roles: array[0..85] of array[0..1] of string = (
    ('Accent', 'A'),
    ('AccentSoft', 'A'),
    ('AccentFaint', 'A'),
    ('AccentLight', 'T'),
    ('AccentGradient', 'LAD'),
    ('BarBrush', 'AD'),
    ('HotBarBrush', 'HA'),
    ('RingBrush', 'LA'),
    ('AccentButtonBackground', 'A'),
    ('AccentButtonBackgroundPointerOver', 'L'),
    ('AccentButtonBackgroundPressed', 'D'),
    ('ToggleSwitchFillOn', 'A'),
    ('ToggleSwitchFillOnPointerOver', 'L'),
    ('ToggleSwitchFillOnPressed', 'D'),
    ('SliderTrackValueFill', 'A'),
    ('SliderTrackValueFillPointerOver', 'L'),
    ('SliderTrackValueFillPressed', 'D'),
    ('SliderThumbBackground', 'A'),
    ('SliderThumbBackgroundPointerOver', 'L'),
    ('ToggleButtonBackgroundChecked', 'A'),
    ('ToggleButtonBackgroundCheckedPointerOver', 'L'),
    ('ToggleButtonBackgroundCheckedPressed', 'D'),
    ('ListViewItemBackgroundSelected', 'A'),
    ('ListViewItemBackgroundSelectedPointerOver', 'A'),
    ('ListViewItemBackgroundSelectedPressed', 'A'),
    ('ListViewItemSelectionIndicatorBrush', 'A'),
    ('Glow1', '111'),
    ('Glow2', '222'),
    ('Glow3', '333'),
    ('BeamBrush', 'WWW'),
    ('GlassRimBrush', 'NNNN'),
    ('Ink0D', 'N'),
    ('Ink14', 'N'),
    ('Ink1A', 'N'),
    ('Ink1F', 'N'),
    ('Ink26', 'N'),
    ('Ink33', 'N'),
    ('Ink73', 'N'),
    ('Ink80', 'N'),
    ('Ink8C', 'N'),
    ('Ink99', 'N'),
    ('InkA6', 'N'),
    ('InkCC', 'N'),
    ('InkE6', 'N'),
    ('InkF2', 'N'),
    ('TextBrush', 'N'),
    ('MutedBrush', 'N'),
    ('FaintBrush', 'N'),
    ('InnerBrush', 'N'),
    ('InnerRimBrush', 'N'),
    ('LineBrush', 'N'),
    ('MutedSoftBrush', 'N'),
    ('ButtonBackground', 'N'),
    ('ButtonBackgroundPointerOver', 'N'),
    ('ButtonBackgroundPressed', 'N'),
    ('ButtonBorderBrush', 'N'),
    ('ButtonBorderBrushPointerOver', 'N'),
    ('ButtonBorderBrushPressed', 'N'),
    ('ButtonForeground', 'N'),
    ('ButtonForegroundPointerOver', 'N'),
    ('ButtonForegroundPressed', 'N'),
    ('ToggleButtonBackground', 'N'),
    ('ToggleButtonBackgroundPointerOver', 'N'),
    ('ToggleButtonBorderBrush', 'N'),
    ('ListViewItemBackgroundPointerOver', 'N'),
    ('TextControlBackground', 'N'),
    ('TextControlBackgroundPointerOver', 'N'),
    ('TextControlBorderBrush', 'N'),
    ('TextControlBorderBrushPointerOver', 'N'),
    ('TextControlBackgroundFocused', 'F'),
    ('AccentButtonForeground', 'W'),
    ('AccentButtonForegroundPointerOver', 'W'),
    ('AccentButtonForegroundPressed', 'W'),
    ('AccentButtonBorderBrush', 'W'),
    ('AccentButtonBorderBrushPointerOver', 'W'),
    ('AccentButtonBorderBrushPressed', 'W'),
    ('ToggleButtonForegroundChecked', 'W'),
    ('SlotBrush', 'S'),
    ('BaseBrush', 'B'),
    ('TintBaseBrush', 'B'),
    ('GoodBrush', 'g'),
    ('GoodSoftBrush', 'g'),
    ('WarnBrush', 'w'),
    ('WarnSoftBrush', 'w'),
    ('InfoBrush', 'i'),
    ('InfoSoftBrush', 'i'));

type
  // Windows.UI.ViewManagement.IUISettings3, for the accent colours of Windows
  IUISettings3 = interface(IInspectable)
    ['{03021BE4-5254-4781-8194-5168F7D06D7B}']
    function GetColorValue(ADesiredColor: Integer; out AValue: Color): HRESULT; stdcall;
  end;

const
  // Windows.UI.ViewManagement.UIColorType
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
var
  Invariant: TFormatSettings;
begin
  Invariant := TFormatSettings.Invariant;
  SceneIndex := EnsureRange(StrToIntDef(ReadValue('Accent', '0'), 0), 0, High(Scenes));
  ThemeMode := EnsureRange(StrToIntDef(ReadValue('Theme', '0'), 0), 0, High(ThemeNames));
  GlassLevel := EnsureRange(StrToFloatDef(ReadValue('Glass', '0.42'), 0.42, Invariant), 0.15, 0.85);
  DesktopGlass := ReadValue('Desktop', '1') = '1';
  Motion := ReadValue('Motion', '1') = '1';
  LiveDesk := ReadValue('Live', '1') = '1';
end;

procedure SaveSettings;
const
  Flags: array[Boolean] of string = ('0', '1');
begin
  WriteValue('Accent', IntToStr(SceneIndex));
  WriteValue('Theme', IntToStr(ThemeMode));
  WriteValue('Glass', FormatFloat('0.00', GlassLevel, TFormatSettings.Invariant));
  WriteValue('Desktop', Flags[DesktopGlass]);
  WriteValue('Motion', Flags[Motion]);
  WriteValue('Live', Flags[LiveDesk]);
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
  Scene: TScene;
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
  Scene := Scenes[0];
  if Succeeded(UISettings.GetColorValue(ColorAccent, Value)) then
    Scene.Accent := Rgb(Value);
  if Succeeded(UISettings.GetColorValue(ColorAccentLight2, Value)) then
    Scene.Light := Rgb(Value);
  if Succeeded(UISettings.GetColorValue(ColorAccentDark1, Value)) then
    Scene.Deep := Rgb(Value);
  if Succeeded(UISettings.GetColorValue(ColorAccentLight1, Value)) then
    Scene.Glow2 := Rgb(Value);
  Scene.Glow1 := Scene.Accent;
  Result := (Scene.Accent <> Scenes[0].Accent) or (Scene.Light <> Scenes[0].Light) or (Scene.Deep <> Scenes[0].Deep);
  Scenes[0] := Scene;
end;

// Three quarters of the colour, for accent text that has to stay readable on pale glass
function Darker(ARgb: Cardinal): Cardinal;
begin
  Result := (((ARgb shr 16) and $FF) * 3 div 4) shl 16 or
    (((ARgb shr 8) and $FF) * 3 div 4) shl 8 or
    ((ARgb and $FF) * 3 div 4);
end;

// The alpha a neutral text brush has in the XAML, or -1 for other brushes
function InkStrength(const AKey: string): Integer;
begin
  if AKey = 'MutedBrush' then
    Result := $A6
  else if AKey = 'FaintBrush' then
    Result := $66
  else if Copy(AKey, 1, 3) = 'Ink' then
    Result := StrToInt('$' + Copy(AKey, 4, 2))
  else
    Result := -1;
end;

function RoleColor(ARole: Char): Cardinal;
var
  Scene: TScene;
begin
  Scene := Scenes[SceneIndex];
  case ARole of
    'L': Result := Scene.Light;
    'D': Result := Scene.Deep;
    'T': if IsLight then Result := Darker(Scene.Deep) else Result := Scene.Light;
    '1': Result := Scene.Glow1;
    '2': Result := Scene.Glow2;
    '3': if IsLight then Result := Scene.Light else Result := Scene.Glow3;
    'N': if IsLight then Result := LightInk else Result := DarkInk;
    'W': Result := $FFFFFF;
    'H': if IsLight then Result := $1B1D24 else Result := $FFFFFF;
    'S': if IsLight then Result := $FFFFFF else Result := $1C1E25;
    'B': if IsLight then Result := $EEF0F5 else Result := $0A0B0F;
    'F': if IsLight then Result := $FFFFFF else Result := $000000;
    'g': if IsLight then Result := $13874F else Result := $4ADE9A;
    'w': if IsLight then Result := $7A4300 else Result := $F5B84A;
    'i': if IsLight then Result := $1A4A9E else Result := $8CC2FF;
  else
    Result := Scene.Accent;
  end;
end;

// The new colour with the alpha the brush was given in XAML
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

// The tint of a glass brush, and the colour it shows where acrylic is off
procedure SetGlass(const AMap: IMap_Object_Object; const AKey: string; ADark, ALight: Cardinal; AOpacity: Double);
var
  Key: IInspectable;
  Acrylic: IAcrylicBrush;
  Fallback: IXamlCompositionBrushBase;
  Tint: Cardinal;
begin
  Key := PropertyValue.CreateString(WinStr(AKey));
  if not AMap.HasKey(Key) then
    Exit;
  if IsLight then
    Tint := ALight
  else
    Tint := ADark;
  try
    if not Supports(AMap.Lookup(Key), IAcrylicBrush, Acrylic) then
      Exit;
    Acrylic.TintColor := Recolour(Acrylic.TintColor, Tint);
    Acrylic.TintOpacity := AOpacity;
    if Supports(Acrylic, IXamlCompositionBrushBase, Fallback) then
      Fallback.FallbackColor := Recolour(Fallback.FallbackColor, Tint);
  except
    on Exception do
      Exit;
  end;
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
  Level: Double;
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
        // Neutral text brushes start from their XAML strength each time, so the theme can be
        // applied any number of times. Faint grey text sits over bright glass in the light theme, so it
        // gets one step more ink there.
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
  // Light glass takes a little more tint, so dark text stays readable over a busy desktop
  Level := GlassLevel;
  if IsLight then
    Level := Min(0.92, Level + 0.12);
  SetGlass(Map, 'GlassBrush', $14161B, $F4F5F8, Level);
  SetGlass(Map, 'GlassStrongBrush', $111318, $F8F9FB, Min(0.94, Level + 0.18));
end;

end.
