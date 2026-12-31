unit RADWinUI.StylePalettes;

(*
  The colours of RADWinUI's styles, with no XAML or WinRT: the presets of
  TWinUIStyler (Fluent, the Prism gems, the Stride scenes and the gradients of
  the samples), the colours derived from a few chosen ones, and the role
  colours a style gives its brushes. RADWinUI.Styler builds its resources from
  them, and the IDE's Style Designer shows them.
*)

interface

type
  /// <summary>The colours of a style. A colour is $RRGGBB.</summary>
  TWinUIStylePalette = record
    Name: string;
    Note: string;
    /// <summary>The accent in the dark and in the light theme.</summary>
    AccentDark, AccentLight: Cardinal;
    /// <summary>A lighter and a deeper tone of the accent, for hover, pressed and gradients.</summary>
    Bright, Deep: Cardinal;
    /// <summary>Text on the accent in the dark and in the light theme.</summary>
    OnDark, OnLight: Cardinal;
    /// <summary>True: the style has a room of its own, DarkBase and LightBase, behind panels and cards.</summary>
    HasRoom: Boolean;
    DarkBase, LightBase: Cardinal;
    /// <summary>The panels and cards of the room take a little of the accent.</summary>
    Tint: Boolean;
    /// <summary>The two ends of StylerAccentGradientBrush.</summary>
    GradientFrom, GradientTo: Cardinal;
    /// <summary>Three glow colours for backgrounds (StylerGlow1Brush...), as in the dark theme.</summary>
    Glow1, Glow2, Glow3: Cardinal;
  end;

  /// <summary>The colours a StyleBook can set, in the order of its properties.</summary>
  TWinUIStyleColour = (AccentLight, AccentDark, Bright, Deep, OnAccentLight, OnAccentDark, BaseLight, BaseDark,
    GradientFrom, GradientTo, Glow1, Glow2, Glow3);

  /// <summary>Chosen colours, $RRGGBB, -1 for one left to derive.</summary>
  TWinUIStyleColours = array[TWinUIStyleColour] of Int64;

/// <summary>The built-in styles, in the order of TWinUIStylerPreset without Custom.</summary>
function StylePalettes: TArray<TWinUIStylePalette>;
/// <summary>A style from chosen colours: those left out derived from the accent, as a StyleBook does.</summary>
function CustomPalette(const ATitle: string; const AColours: TWinUIStyleColours;
  ATintSurfaces: Boolean): TWinUIStylePalette;
/// <summary>AFrom moved towards ATo by AAmount (0 to 1), per channel.</summary>
function StyleMix(AFrom, ATo: Cardinal; AAmount: Double): Cardinal;
/// <summary>Perceived brightness of $RRGGBB, 0 to 1.</summary>
function StyleLuminance(ARgb: Cardinal): Double;
/// <summary>
///   The colour of a role in the light or the dark theme: A accent, L bright,
///   D deep, T accent text, O text on the accent, B the room, P a panel, C a
///   card, K a field inside a card, N neutral ink, 1-3 the glows, g good,
///   w warning, h error, c information.
/// </summary>
function StyleRoleColor(const APalette: TWinUIStylePalette; ALight: Boolean; ARole: Char): Cardinal;

implementation

uses
  System.Math;

const
  DarkInk = $FFFFFF;
  LightInk = $15161B;

function Gem(const AName, ANote: string; AAccentDark, AAccentLight, ABright, ADeep, AOnDark, AOnLight, ADarkBase,
  ALightBase: Cardinal; ATint: Boolean): TWinUIStylePalette;
begin
  Result.Name := AName;
  Result.Note := ANote;
  Result.AccentDark := AAccentDark;
  Result.AccentLight := AAccentLight;
  Result.Bright := ABright;
  Result.Deep := ADeep;
  Result.OnDark := AOnDark;
  Result.OnLight := AOnLight;
  Result.HasRoom := True;
  Result.DarkBase := ADarkBase;
  Result.LightBase := ALightBase;
  Result.Tint := ATint;
  Result.GradientFrom := ABright;
  Result.GradientTo := ADeep;
  Result.Glow1 := AAccentDark;
  Result.Glow2 := ABright;
  Result.Glow3 := ADeep;
end;

function Scene(const AName, ANote: string; AAccent, ALight, ADeep, AGlow1, AGlow2, AGlow3: Cardinal): TWinUIStylePalette;
begin
  Result.Name := AName;
  Result.Note := ANote;
  Result.AccentDark := AAccent;
  Result.AccentLight := AAccent;
  Result.Bright := ALight;
  Result.Deep := ADeep;
  Result.OnDark := $FFFFFF;
  Result.OnLight := $FFFFFF;
  Result.HasRoom := True;
  Result.DarkBase := $0A0B0F;
  Result.LightBase := $EEF0F5;
  Result.Tint := False;
  Result.GradientFrom := AAccent;
  Result.GradientTo := AGlow2;
  Result.Glow1 := AGlow1;
  Result.Glow2 := AGlow2;
  Result.Glow3 := AGlow3;
end;

// AFrom moved towards ATo by AAmount (0 to 1), per channel
function StyleMix(AFrom, ATo: Cardinal; AAmount: Double): Cardinal;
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

function StyleLuminance(ARgb: Cardinal): Double;
begin
  Result := (0.299 * ((ARgb shr 16) and $FF) + 0.587 * ((ARgb shr 8) and $FF) + 0.114 * (ARgb and $FF)) / 255;
end;

function Gradient(const AName, ANote: string; AFrom, ATo: Cardinal): TWinUIStylePalette;
begin
  Result.Name := AName;
  Result.Note := ANote;
  Result.AccentDark := AFrom;
  Result.AccentLight := AFrom;
  Result.Bright := StyleMix(AFrom, $FFFFFF, 0.35);
  Result.Deep := StyleMix(AFrom, $000000, 0.3);
  Result.OnDark := $FFFFFF;
  Result.OnLight := $FFFFFF;
  Result.HasRoom := False;
  Result.DarkBase := $202020;
  Result.LightBase := $F3F3F3;
  Result.Tint := False;
  Result.GradientFrom := AFrom;
  Result.GradientTo := ATo;
  Result.Glow1 := AFrom;
  Result.Glow2 := ATo;
  Result.Glow3 := Result.Deep;
end;

var
  BuiltIn: TArray<TWinUIStylePalette>;

procedure MakePalettes;
begin
  if BuiltIn <> nil then
    Exit;
  BuiltIn := [
    // Fluent takes the Windows accent when it is read, see TWinUIStyler.Palette
    Gradient('Fluent', 'The Windows accent', $4CC2FF, $0067C0),
    // Prism's gems
    Gem('Sapphire', 'Deep blue', $4F5BF5, $3B47E0, $8F98FF, $2A33B8, $FFFFFF, $FFFFFF, $080B26, $EEF0FA, True),
    Gem('Emerald', 'Vivid green', $2BD47A, $14A85A, $7CF0B0, $0E7A43, $04140B, $FFFFFF, $05160E, $ECF6F0, True),
    Gem('Rubellite', 'Intense pink', $F0438C, $D0186B, $FF8DBE, $96104C, $FFFFFF, $FFFFFF, $1A0712, $FBEEF3, True),
    Gem('Topaz', 'Imperial orange', $FF7A2E, $E8590C, $FFAE73, $B33F04, $FFFFFF, $FFFFFF, $1A0F07, $F6F0E8, True),
    Gem('Amethyst', 'Violet', $9A6BFF, $7C4DE8, $C8B2FF, $5A2BC2, $FFFFFF, $FFFFFF, $120A26, $F2EFFB, True),
    Gem('Aquamarine', 'Light blue', $4FCBF5, $0A93C9, $9BE3FF, $06709E, $04161F, $FFFFFF, $06202C, $EBF5F9, True),
    Gem('Peridot', 'Lime green', $C8F135, $86A80C, $E4FF84, $6C8A06, $141A04, $FFFFFF, $10140A, $F4F7E9, True),
    Gem('Tourmaline', 'Teal', $2CC2B4, $15877F, $7FE6DA, $0C625C, $04171A, $FFFFFF, $061715, $F3EEE4, True),
    Gem('Onyx', 'Black and ivory', $F2EDE1, $1C1C1F, $8A8A90, $000000, $141416, $F7F3EA, $0B0B0C, $F1F0EC, False),
    Gem('Diamond', 'White and sparkle', $FFFFFF, $111113, $9A9CA3, $000000, $111113, $FFFFFF, $0D0E11, $F3F4F6, False),
    // Stride's scenes
    Scene('Coral', 'Warm red', $F0443A, $FF8A78, $B81E2B, $E0342C, $F08A3C, $2A3A6E),
    Scene('Lagoon', 'Sea green', $14B8A6, $6EE7D8, $0D7A70, $0FA3A0, $2D7FF0, $1E2A6E),
    Scene('Iris', 'Purple', $8B5CF6, $C4B5FD, $5B21B6, $7C3AED, $E0479E, $1E3A8A),
    Scene('Amber', 'Golden', $F59E0B, $FCD34D, $B45309, $F08A1C, $D9481C, $3A2A1E),
    // The gradients of the Tab Bars and Action Buttons samples
    Gradient('Violet', 'Violet to sky', $6C55FF, $3CC8FF),
    Gradient('Sunset', 'Rose to gold', $FF5F6D, $FFC371),
    Gradient('Mint', 'Green to lime', $11B98E, $7CF29A),
    Gradient('Aurora', 'Purple to pink', $A23CF5, $FF6CAB),
    Gradient('Ocean', 'Blue to cyan', $2B5CFF, $1FB8E8)];
end;

function StylePalettes: TArray<TWinUIStylePalette>;
begin
  MakePalettes;
  Result := Copy(BuiltIn);
end;

function CustomPalette(const ATitle: string; const AColours: TWinUIStyleColours;
  ATintSurfaces: Boolean): TWinUIStylePalette;

  function Get(AColour: TWinUIStyleColour; ADefault: Cardinal): Cardinal;
  begin
    if AColours[AColour] < 0 then
      Result := ADefault
    else
      Result := Cardinal(AColours[AColour]) and $FFFFFF;
  end;

  function OnColor(ARgb: Cardinal): Cardinal;
  begin
    if StyleLuminance(ARgb) > 0.62 then
      Result := $111113
    else
      Result := $FFFFFF;
  end;

begin
  Result.Name := ATitle;
  Result.Note := 'Custom';
  Result.AccentLight := Get(TWinUIStyleColour.AccentLight, $0067C0);
  Result.AccentDark := Get(TWinUIStyleColour.AccentDark, StyleMix(Result.AccentLight, $FFFFFF, 0.35));
  Result.Bright := Get(TWinUIStyleColour.Bright, StyleMix(Result.AccentDark, $FFFFFF, 0.3));
  Result.Deep := Get(TWinUIStyleColour.Deep, StyleMix(Result.AccentLight, $000000, 0.3));
  Result.OnLight := Get(TWinUIStyleColour.OnAccentLight, OnColor(Result.AccentLight));
  Result.OnDark := Get(TWinUIStyleColour.OnAccentDark, OnColor(Result.AccentDark));
  Result.HasRoom := (AColours[TWinUIStyleColour.BaseLight] >= 0) or (AColours[TWinUIStyleColour.BaseDark] >= 0);
  Result.LightBase := Get(TWinUIStyleColour.BaseLight, $F3F3F3);
  Result.DarkBase := Get(TWinUIStyleColour.BaseDark, $202020);
  Result.Tint := ATintSurfaces;
  Result.GradientFrom := Get(TWinUIStyleColour.GradientFrom, Result.Bright);
  Result.GradientTo := Get(TWinUIStyleColour.GradientTo, Result.Deep);
  Result.Glow1 := Get(TWinUIStyleColour.Glow1, Result.AccentDark);
  Result.Glow2 := Get(TWinUIStyleColour.Glow2, Result.Bright);
  Result.Glow3 := Get(TWinUIStyleColour.Glow3, Result.Deep);
end;

{ The role colours, one letter each, as Prism and Stride name them:
    A accent, L bright, D deep, T accent text, O text on the accent,
    B the room, P a panel, C a card, K a field inside a card, N neutral ink,
    1-3 the glows, g good, w warning, h error, c information. }

function StyleRoleColor(const APalette: TWinUIStylePalette; ALight: Boolean; ARole: Char): Cardinal;
var
  Base, Tint: Cardinal;
begin
  if ALight then
  begin
    Base := APalette.LightBase;
    Tint := APalette.AccentLight;
  end
  else
  begin
    Base := APalette.DarkBase;
    Tint := APalette.AccentDark;
  end;
  if not APalette.Tint then
    Tint := Base;
  case ARole of
    'A': if ALight then Result := APalette.AccentLight else Result := APalette.AccentDark;
    'L': if ALight then Result := StyleMix(APalette.AccentLight, $FFFFFF, 0.2) else Result := APalette.Bright;
    'D': Result := APalette.Deep;
    'T': if ALight then
           Result := APalette.AccentLight
         else
           Result := StyleMix(APalette.AccentDark, $FFFFFF, 0.25);
    'O': if ALight then Result := APalette.OnLight else Result := APalette.OnDark;
    'B': Result := Base;
    'P': if ALight then Result := StyleMix($FFFFFF, Base, 0.35) else Result := StyleMix(StyleMix(Base, Tint, 0.07), $FFFFFF, 0.03);
    'C': if ALight then Result := $FFFFFF else Result := StyleMix(StyleMix(Base, Tint, 0.12), $FFFFFF, 0.05);
    'K': if ALight then Result := StyleMix(Base, Tint, 0.04) else Result := StyleMix(StyleMix(Base, Tint, 0.18), $FFFFFF, 0.08);
    'N': if ALight then Result := LightInk else Result := DarkInk;
    '1': if ALight then Result := StyleMix(APalette.Glow1, $FFFFFF, 0.2) else Result := APalette.Glow1;
    '2': if ALight then Result := StyleMix(APalette.Glow2, $FFFFFF, 0.4) else Result := APalette.Glow2;
    '3': if ALight then Result := StyleMix(APalette.Glow3, $FFFFFF, 0.6) else Result := APalette.Glow3;
    'g': if ALight then Result := $13874F else Result := $4ADE9A;
    'w': if ALight then Result := $9A5B00 else Result := $F5B84A;
    'h': if ALight then Result := $C4243A else Result := $FF6B7D;
    'c': if ALight then Result := $2563C9 else Result := $7CB2FF;
  else
    Result := APalette.AccentDark;
  end;
end;

end.
