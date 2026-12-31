unit RADWinUI.Designer.StyleDesigner;

{
  The Style Designer, opened by double-clicking a StyleBook in the designer:
  the colours, corners and font of a custom style, with a live picture of the
  light and the dark theme. A style can start from any preset and be saved to
  or read from a .rwstyle file to use it in other projects. Built in code, no
  form file. It edits the StyleBook's XAML attributes, Name=Value, an empty
  value for one that goes.
}

interface

uses
  System.Classes;

/// <summary>The StyleBook attributes the designer edits, in the order it writes them.</summary>
function StyleBookAttributes: TArray<string>;
/// <summary>
///   Shows the designer for AAttributes (Name=Value lines). True, and the new
///   values in AAttributes, when the user pressed OK.
/// </summary>
function EditStyleBook(AAttributes: TStrings): Boolean;
/// <summary>
///   The colour dialog for a brush or colour attribute, behind the Object
///   Inspector's '...' button. Starts from AText when it is #RRGGBB or
///   #AARRGGBB, keeps its alpha. True, and the new value in AText, on OK.
/// </summary>
function PickColour(var AText: string): Boolean;
/// <summary>The picture of the style that the designer shows, for tests: AWidth x AHeight, 32 bit.</summary>
procedure PaintStylePreview(AAttributes: TStrings; ABitmap: TObject; AWidth, AHeight: Integer);

implementation

uses
  Winapi.Windows, System.SysUtils, System.Types, System.Math, System.UITypes, Vcl.Graphics, Vcl.Controls,
  Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Dialogs, System.StrUtils, RADWinUI.StylePalettes, RADWinUI.Designer.Dialogs;

const
  ColourNames: array[TWinUIStyleColour] of string = ('AccentLight', 'AccentDark', 'Bright', 'Deep',
    'OnAccentLight', 'OnAccentDark', 'BaseLight', 'BaseDark', 'GradientFrom', 'GradientTo', 'Glow1', 'Glow2',
    'Glow3');
  ColourCaptions: array[TWinUIStyleColour] of string = ('Accent, light theme', 'Accent, dark theme',
    'Bright tone', 'Deep tone', 'Text on accent, light', 'Text on accent, dark', 'Room, light theme',
    'Room, dark theme', 'Gradient from', 'Gradient to', 'Glow 1', 'Glow 2', 'Glow 3');
  StyleFileFilter = 'RADWinUI style (*.rwstyle)|*.rwstyle|All files (*.*)|*.*';

function StyleBookAttributes: TArray<string>;
var
  Colour: TWinUIStyleColour;
begin
  Result := ['Title'];
  for Colour := Low(TWinUIStyleColour) to High(TWinUIStyleColour) do
  begin
    Result := Result + [ColourNames[Colour]];
    if Colour = TWinUIStyleColour.BaseDark then
      Result := Result + ['TintSurfaces'];
  end;
  Result := Result + ['CornerSize', 'AppFont', 'Overrides'];
end;

/// $RRGGBB from #RRGGBB or #AARRGGBB, -1 for anything else
function ParseColour(const AText: string): Int64;
var
  Text: string;
  Value: Cardinal;
begin
  Result := -1;
  Text := AText.Trim;
  if not Text.StartsWith('#') then
    Exit;
  Text := Text.Substring(1);
  if (Length(Text) <> 6) and (Length(Text) <> 8) then
    Exit;
  if TryStrToUInt('$' + Text, Value) then
    Result := Value and $FFFFFF;
end;

function ColourText(ARgb: Cardinal): string;
begin
  Result := '#' + IntToHex(ARgb and $FFFFFF, 6);
end;

/// $RRGGBB as a VCL TColor ($BBGGRR)
function ToColor(ARgb: Cardinal): TColor;
begin
  Result := TColor(((ARgb and $FF) shl 16) or (ARgb and $FF00) or ((ARgb shr 16) and $FF));
end;

function FromColor(AColor: TColor): Cardinal;
var
  Value: Cardinal;
begin
  Value := Cardinal(ColorToRGB(AColor));
  Result := ((Value and $FF) shl 16) or (Value and $FF00) or ((Value shr 16) and $FF);
end;

function PickColour(var AText: string): Boolean;
var
  Dialog: TColorDialog;
  Rgb: Int64;
  Text, Alpha: string;
begin
  Text := AText.Trim;
  Rgb := ParseColour(Text);
  // A translucent colour stays as translucent
  Alpha := '';
  if (Rgb >= 0) and (Length(Text) = 9) and not SameText(Text.Substring(1, 2), 'FF') then
    Alpha := Text.Substring(1, 2).ToUpper;
  Dialog := TColorDialog.Create(nil);
  try
    Dialog.Options := [cdFullOpen, cdAnyColor];
    if Rgb >= 0 then
      Dialog.Color := ToColor(Rgb);
    Result := Dialog.Execute;
    if Result then
      AText := '#' + Alpha + IntToHex(FromColor(Dialog.Color), 6);
  finally
    Dialog.Free;
  end;
end;

/// The style the attributes describe, as the StyleBook builds it at run time
function PaletteOf(AAttributes: TStrings): TWinUIStylePalette;
var
  Colours: TWinUIStyleColours;
  Colour: TWinUIStyleColour;
begin
  for Colour := Low(TWinUIStyleColour) to High(TWinUIStyleColour) do
    Colours[Colour] := ParseColour(AAttributes.Values[ColourNames[Colour]]);
  Result := CustomPalette(AAttributes.Values['Title'], Colours, not SameText(AAttributes.Values['TintSurfaces'],
    'False'));
end;

/// One theme of the style: the room, a panel with a card, buttons, a switch, a field and the status colours
procedure PaintTheme(ACanvas: TCanvas; const ARect: TRect; const P: TWinUIStylePalette; ALight: Boolean;
  ACorner: Integer; const AFont: string; AScale: Double);

  function S(AValue: Double): Integer;
  begin
    Result := Round(AValue * AScale);
  end;

  function C(ARole: Char): TColor;
  begin
    Result := ToColor(StyleRoleColor(P, ALight, ARole));
  end;

  procedure Fill(const R: TRect; AColor: TColor; ARadius: Integer);
  begin
    ACanvas.Brush.Style := bsSolid;
    ACanvas.Brush.Color := AColor;
    ACanvas.Pen.Color := AColor;
    if ARadius <= 0 then
      ACanvas.FillRect(R)
    else
      ACanvas.RoundRect(R.Left, R.Top, R.Right, R.Bottom, ARadius * 2, ARadius * 2);
  end;

  procedure Text(X, Y: Integer; const AText: string; AColor: TColor; ASize: Integer; ABold: Boolean = False);
  begin
    ACanvas.Brush.Style := bsClear;
    ACanvas.Font.Name := AFont;
    ACanvas.Font.Height := -S(ASize);
    ACanvas.Font.Color := AColor;
    if ABold then
      ACanvas.Font.Style := [fsBold]
    else
      ACanvas.Font.Style := [];
    ACanvas.TextOut(X, Y, AText);
  end;

var
  Panel, Card, R: TRect;
  X, I, Corner: Integer;
  Ink, Muted: TColor;
  Status: Char;
begin
  Corner := S(ACorner);
  Ink := C('N');
  Muted := ToColor(StyleMix(StyleRoleColor(P, ALight, 'N'), StyleRoleColor(P, ALight, 'B'), 0.4));
  Fill(ARect, C('B'), 0);
  // The glows of the room, soft circles in the corner
  for I := 0 to 2 do
  begin
    case I of
      0: ACanvas.Brush.Color := ToColor(StyleMix(StyleRoleColor(P, ALight, '1'), StyleRoleColor(P, ALight, 'B'), 0.75));
      1: ACanvas.Brush.Color := ToColor(StyleMix(StyleRoleColor(P, ALight, '2'), StyleRoleColor(P, ALight, 'B'), 0.8));
    else
      ACanvas.Brush.Color := ToColor(StyleMix(StyleRoleColor(P, ALight, '3'), StyleRoleColor(P, ALight, 'B'), 0.85));
    end;
    ACanvas.Pen.Color := ACanvas.Brush.Color;
    ACanvas.Ellipse(ARect.Right - S(150) + I * S(40), ARect.Top - S(60) + I * S(30), ARect.Right + S(40) + I * S(40),
      ARect.Top + S(110) + I * S(30));
  end;
  Text(ARect.Left + S(16), ARect.Top + S(12), IfThen(ALight, 'Light theme', 'Dark theme'), Muted, 11);
  Text(ARect.Left + S(16), ARect.Top + S(30), P.Name, Ink, 20, True);
  // The gradient bar
  R := Rect(ARect.Left + S(16), ARect.Top + S(64), ARect.Right - S(16), ARect.Top + S(70));
  for X := R.Left to R.Right - 1 do
  begin
    ACanvas.Pen.Color := ToColor(StyleMix(P.GradientFrom, P.GradientTo, (X - R.Left) / Max(1, R.Width - 1)));
    ACanvas.MoveTo(X, R.Top);
    ACanvas.LineTo(X, R.Bottom);
  end;
  // A panel with a card
  Panel := Rect(ARect.Left + S(16), ARect.Top + S(84), ARect.Right - S(16), ARect.Bottom - S(16));
  Fill(Panel, C('P'), Corner + S(4));
  Card := Rect(Panel.Left + S(12), Panel.Top + S(12), Panel.Right - S(12), Panel.Top + S(118));
  Fill(Card, C('C'), Corner);
  Text(Card.Left + S(12), Card.Top + S(10), 'Order #1024', Ink, 14, True);
  Text(Card.Left + S(12), Card.Top + S(32), 'Ready to ship today', Muted, 12);
  // A field inside the card
  R := Rect(Card.Left + S(12), Card.Top + S(56), Card.Right - S(12), Card.Top + S(88));
  Fill(R, C('K'), Corner);
  Text(R.Left + S(10), R.Top + S(8), 'Search', Muted, 12);
  ACanvas.Pen.Color := C('A');
  ACanvas.MoveTo(R.Left + Corner, R.Bottom - 1);
  ACanvas.LineTo(R.Right - Corner, R.Bottom - 1);
  // An accent button, a quiet one and a switch
  R := Rect(Panel.Left + S(12), Card.Bottom + S(14), Panel.Left + S(112), Card.Bottom + S(46));
  Fill(R, C('A'), Corner);
  Text(R.Left + S(22), R.Top + S(8), 'Confirm', C('O'), 12, True);
  R := Rect(R.Right + S(8), R.Top, R.Right + S(96), R.Bottom);
  Fill(R, C('K'), Corner);
  Text(R.Left + S(20), R.Top + S(8), 'Cancel', Ink, 12);
  R := Rect(R.Right + S(14), R.Top + S(6), R.Right + S(58), R.Bottom - S(6));
  Fill(R, C('A'), R.Height div 2);
  ACanvas.Brush.Color := C('O');
  ACanvas.Pen.Color := C('O');
  ACanvas.Ellipse(R.Right - R.Height + S(4), R.Top + S(4), R.Right - S(4), R.Bottom - S(4));
  // The status colours
  X := Panel.Left + S(12);
  for Status in string('gwhc') do
  begin
    R := Rect(X, Card.Bottom + S(60), X + S(14), Card.Bottom + S(74));
    Fill(R, C(Status), R.Height div 2);
    Inc(X, S(22));
  end;
  Text(X + S(4), Card.Bottom + S(58), 'Good, warning, error, info', Muted, 11);
  // Accent text, as links use it
  Text(Panel.Left + S(12), Card.Bottom + S(84), 'View details', C('T'), 12, True);
end;

procedure PaintPreview(ACanvas: TCanvas; const ARect: TRect; AAttributes: TStrings; AScale: Double);
var
  P: TWinUIStylePalette;
  Corner: Integer;
  Size: Double;
  Font: string;
  Half: TRect;
begin
  P := PaletteOf(AAttributes);
  if P.Name = '' then
    P.Name := 'My style';
  Corner := 4;
  if TryStrToFloat(AAttributes.Values['CornerSize'], Size, TFormatSettings.Invariant) and (Size >= 0) then
    Corner := Round(Size);
  Font := AAttributes.Values['AppFont'].Trim;
  if (Font = '') or (Screen.Fonts.IndexOf(Font) < 0) then
    Font := 'Segoe UI';
  Half := ARect;
  Half.Right := ARect.Left + ARect.Width div 2;
  PaintTheme(ACanvas, Half, P, True, Corner, Font, AScale);
  Half := ARect;
  Half.Left := ARect.Left + ARect.Width div 2;
  PaintTheme(ACanvas, Half, P, False, Corner, Font, AScale);
end;

procedure PaintStylePreview(AAttributes: TStrings; ABitmap: TObject; AWidth, AHeight: Integer);
var
  Bitmap: TBitmap;
begin
  Bitmap := ABitmap as TBitmap;
  Bitmap.PixelFormat := pf32bit;
  Bitmap.SetSize(AWidth, AHeight);
  PaintPreview(Bitmap.Canvas, Rect(0, 0, AWidth, AHeight), AAttributes, 1);
end;

type
  TColourRow = record
    Swatch: TPanel;
    Edit: TEdit;
    Clear: TButton;
  end;

  TStyleDesignerForm = class(TForm)
  private
    FValues: TStringList;
    FRows: array[TWinUIStyleColour] of TColourRow;
    FTitle: TEdit;
    FPreset: TComboBox;
    FTint: TCheckBox;
    FCorner: TEdit;
    FFont: TComboBox;
    FOverrides: TMemo;
    FPreview: TPaintBox;
    FUpdating: Boolean;
    FPPI: Integer;
    function S(AValue: Integer): Integer;
    function AddButton(AParent: TWinControl; const ACaption: string; ALeft, ATop, AWidth: Integer;
      AClick: TNotifyEvent): TButton;
    procedure ShowValues;
    procedure Changed(Sender: TObject);
    procedure ColourEdited(Sender: TObject);
    procedure SwatchClick(Sender: TObject);
    procedure ClearClick(Sender: TObject);
    procedure PresetClick(Sender: TObject);
    procedure SaveClick(Sender: TObject);
    procedure OpenClick(Sender: TObject);
    procedure PreviewPaint(Sender: TObject);
  public
    constructor CreateFor(AAttributes: TStrings); reintroduce;
    destructor Destroy; override;
    procedure GetValues(AAttributes: TStrings);
  end;

function EditStyleBook(AAttributes: TStrings): Boolean;
var
  Form: TStyleDesignerForm;
begin
  Form := TStyleDesignerForm.CreateFor(AAttributes);
  try
    ThemeForm(Form);
    Result := Form.ShowModal = mrOk;
    if Result then
      Form.GetValues(AAttributes);
  finally
    Form.Free;
  end;
end;

{ TStyleDesignerForm }

constructor TStyleDesignerForm.CreateFor(AAttributes: TStrings);
var
  Colour: TWinUIStyleColour;
  Name: string;
  Caption: TLabel;
  Y, Column: Integer;
  Palette: TWinUIStylePalette;
  OkButton, CancelButton: TButton;
begin
  inherited CreateNew(Application);
  FValues := TStringList.Create;
  for Name in StyleBookAttributes do
    FValues.Values[Name] := AAttributes.Values[Name];
  Self.Caption := 'Style Designer';
  BorderStyle := bsDialog;
  Position := poMainFormCenter;
  FPPI := DialogPPI;
  PrepareDialog(Self, FPPI);
  ClientWidth := S(1060);
  ClientHeight := S(600);

  Caption := TLabel.Create(Self);
  Caption.Parent := Self;
  Caption.SetBounds(S(12), S(14), S(80), S(16));
  Caption.Caption := '&Title';
  FTitle := TEdit.Create(Self);
  FTitle.Parent := Self;
  FTitle.SetBounds(S(96), S(10), S(200), FTitle.Height);
  FTitle.OnChange := Changed;
  Caption.FocusControl := FTitle;

  Caption := TLabel.Create(Self);
  Caption.Parent := Self;
  Caption.SetBounds(S(12), S(46), S(80), S(16));
  Caption.Caption := '&Start from';
  FPreset := TComboBox.Create(Self);
  FPreset.Parent := Self;
  FPreset.Style := csDropDownList;
  FPreset.SetBounds(S(96), S(42), S(200), FPreset.Height);
  for Palette in StylePalettes do
    FPreset.Items.Add(Palette.Name + ' - ' + Palette.Note);
  FPreset.ItemIndex := 0;
  Caption.FocusControl := FPreset;
  AddButton(Self, '&Use', S(304), S(41), S(80), PresetClick);

  // The colours in two columns: an empty one is derived from the accent
  for Colour := Low(TWinUIStyleColour) to High(TWinUIStyleColour) do
  begin
    Column := Ord(Colour) mod 2;
    Y := S(82) + (Ord(Colour) div 2) * S(46);
    Caption := TLabel.Create(Self);
    Caption.Parent := Self;
    Caption.SetBounds(S(12) + Column * S(200), Y, S(180), S(16));
    Caption.Caption := ColourCaptions[Colour];
    Caption.ShowHint := True;
    Caption.Hint := ColourNames[Colour] + '. Empty: derived from the accent.';
    FRows[Colour].Swatch := TPanel.Create(Self);
    FRows[Colour].Swatch.Parent := Self;
    FRows[Colour].Swatch.SetBounds(S(12) + Column * S(200), Y + S(19), S(24), S(22));
    FRows[Colour].Swatch.ParentBackground := False;
    // The swatch shows the colour itself, whatever the IDE theme
    FRows[Colour].Swatch.StyleElements := [];
    FRows[Colour].Swatch.BevelOuter := bvNone;
    FRows[Colour].Swatch.Cursor := crHandPoint;
    FRows[Colour].Swatch.Tag := Ord(Colour);
    FRows[Colour].Swatch.OnClick := SwatchClick;
    FRows[Colour].Edit := TEdit.Create(Self);
    FRows[Colour].Edit.Parent := Self;
    FRows[Colour].Edit.SetBounds(S(40) + Column * S(200), Y + S(18), S(110), FRows[Colour].Edit.Height);
    FRows[Colour].Edit.Tag := Ord(Colour);
    FRows[Colour].Edit.TextHint := 'auto';
    FRows[Colour].Edit.OnChange := ColourEdited;
    FRows[Colour].Clear := AddButton(Self, 'x', S(154) + Column * S(200), Y + S(18), S(26), ClearClick);
    FRows[Colour].Clear.Tag := Ord(Colour);
    FRows[Colour].Clear.Hint := 'Derive it from the accent';
    FRows[Colour].Clear.ShowHint := True;
  end;

  Y := S(82) + 7 * S(46) + S(6);
  FTint := TCheckBox.Create(Self);
  FTint.Parent := Self;
  FTint.SetBounds(S(12), Y, S(380), S(20));
  FTint.Caption := 'Panels and cards take a little of the accent';
  FTint.OnClick := Changed;

  Caption := TLabel.Create(Self);
  Caption.Parent := Self;
  Caption.SetBounds(S(12), Y + S(32), S(80), S(16));
  Caption.Caption := '&Corners';
  FCorner := TEdit.Create(Self);
  FCorner.Parent := Self;
  FCorner.SetBounds(S(96), Y + S(28), S(60), FCorner.Height);
  FCorner.TextHint := 'Styler';
  FCorner.OnChange := Changed;
  Caption.FocusControl := FCorner;

  Caption := TLabel.Create(Self);
  Caption.Parent := Self;
  Caption.SetBounds(S(170), Y + S(32), S(40), S(16));
  Caption.Caption := '&Font';
  FFont := TComboBox.Create(Self);
  FFont.Parent := Self;
  FFont.SetBounds(S(212), Y + S(28), S(180), FFont.Height);
  FFont.Items.Assign(Screen.Fonts);
  FFont.TextHint := 'Segoe UI Variable';
  FFont.OnChange := Changed;
  Caption.FocusControl := FFont;

  Caption := TLabel.Create(Self);
  Caption.Parent := Self;
  Caption.SetBounds(S(12), Y + S(64), S(380), S(16));
  Caption.Caption := '&Overrides: Key=#AARRGGBB, Dark:Key=... or Light:Key=..., one a line';
  FOverrides := TMemo.Create(Self);
  FOverrides.Parent := Self;
  FOverrides.SetBounds(S(12), Y + S(82), S(380), S(56));
  FOverrides.ScrollBars := ssVertical;
  FOverrides.WordWrap := False;
  FOverrides.OnChange := Changed;
  Caption.FocusControl := FOverrides;

  FPreview := TPaintBox.Create(Self);
  FPreview.Parent := Self;
  FPreview.SetBounds(S(408), S(10), S(640), S(540));
  FPreview.OnPaint := PreviewPaint;

  AddButton(Self, '&Open...', S(408), S(564), S(96), OpenClick);
  AddButton(Self, 'S&ave...', S(512), S(564), S(96), SaveClick);
  OkButton := AddButton(Self, 'OK', S(872), S(564), S(84), nil);
  OkButton.ModalResult := mrOk;
  OkButton.Default := True;
  CancelButton := AddButton(Self, 'Cancel', S(964), S(564), S(84), nil);
  CancelButton.ModalResult := mrCancel;
  CancelButton.Cancel := True;
  FitDialogFrame(Self, FPPI);
  ShowValues;
end;

destructor TStyleDesignerForm.Destroy;
begin
  FValues.Free;
  inherited;
end;

function TStyleDesignerForm.S(AValue: Integer): Integer;
begin
  Result := DialogScale(AValue, FPPI);
end;

function TStyleDesignerForm.AddButton(AParent: TWinControl; const ACaption: string; ALeft, ATop, AWidth: Integer;
  AClick: TNotifyEvent): TButton;
begin
  Result := TButton.Create(Self);
  Result.Parent := AParent;
  Result.SetBounds(ALeft, ATop, AWidth, S(26));
  Result.Caption := ACaption;
  Result.OnClick := AClick;
end;

procedure TStyleDesignerForm.ShowValues;
var
  Colour: TWinUIStyleColour;
  P: TWinUIStylePalette;
  Derived: array[TWinUIStyleColour] of Cardinal;
begin
  FUpdating := True;
  try
    P := PaletteOf(FValues);
    Derived[TWinUIStyleColour.AccentLight] := P.AccentLight;
    Derived[TWinUIStyleColour.AccentDark] := P.AccentDark;
    Derived[TWinUIStyleColour.Bright] := P.Bright;
    Derived[TWinUIStyleColour.Deep] := P.Deep;
    Derived[TWinUIStyleColour.OnAccentLight] := P.OnLight;
    Derived[TWinUIStyleColour.OnAccentDark] := P.OnDark;
    Derived[TWinUIStyleColour.BaseLight] := P.LightBase;
    Derived[TWinUIStyleColour.BaseDark] := P.DarkBase;
    Derived[TWinUIStyleColour.GradientFrom] := P.GradientFrom;
    Derived[TWinUIStyleColour.GradientTo] := P.GradientTo;
    Derived[TWinUIStyleColour.Glow1] := P.Glow1;
    Derived[TWinUIStyleColour.Glow2] := P.Glow2;
    Derived[TWinUIStyleColour.Glow3] := P.Glow3;
    FTitle.Text := FValues.Values['Title'];
    for Colour := Low(TWinUIStyleColour) to High(TWinUIStyleColour) do
    begin
      if FRows[Colour].Edit.Text <> FValues.Values[ColourNames[Colour]] then
        FRows[Colour].Edit.Text := FValues.Values[ColourNames[Colour]];
      FRows[Colour].Swatch.Color := ToColor(Derived[Colour]);
      FRows[Colour].Edit.TextHint := LowerCase(ColourText(Derived[Colour])) + ' (auto)';
    end;
    FTint.Checked := not SameText(FValues.Values['TintSurfaces'], 'False');
    FCorner.Text := FValues.Values['CornerSize'];
    FFont.Text := FValues.Values['AppFont'];
    FOverrides.Text := FValues.Values['Overrides'].Replace(';', sLineBreak);
  finally
    FUpdating := False;
  end;
  FPreview.Invalidate;
end;

procedure TStyleDesignerForm.Changed(Sender: TObject);
var
  Lines: TArray<string>;
  Line, Joined: string;
begin
  if FUpdating then
    Exit;
  FValues.Values['Title'] := Trim(FTitle.Text);
  // True is the default: only False is written
  if FTint.Checked then
    FValues.Values['TintSurfaces'] := ''
  else
    FValues.Values['TintSurfaces'] := 'False';
  FValues.Values['CornerSize'] := Trim(FCorner.Text);
  FValues.Values['AppFont'] := Trim(FFont.Text);
  Joined := '';
  Lines := string(FOverrides.Text).Split([#13, #10], TStringSplitOptions.ExcludeEmpty);
  for Line in Lines do
    if Line.Trim <> '' then
    begin
      if Joined <> '' then
        Joined := Joined + ';';
      Joined := Joined + Line.Trim;
    end;
  FValues.Values['Overrides'] := Joined;
  FPreview.Invalidate;
end;

procedure TStyleDesignerForm.ColourEdited(Sender: TObject);
var
  Colour: TWinUIStyleColour;
  Text: string;
begin
  if FUpdating then
    Exit;
  Colour := TWinUIStyleColour((Sender as TEdit).Tag);
  Text := Trim((Sender as TEdit).Text);
  // A colour is kept once it reads as one: half-typed text waits
  if (Text = '') or (ParseColour(Text) >= 0) then
  begin
    FValues.Values[ColourNames[Colour]] := Text;
    ShowValues;
  end;
end;

procedure TStyleDesignerForm.SwatchClick(Sender: TObject);
var
  Colour: TWinUIStyleColour;
  Dialog: TColorDialog;
begin
  Colour := TWinUIStyleColour((Sender as TPanel).Tag);
  Dialog := TColorDialog.Create(Self);
  try
    Dialog.Options := [cdFullOpen, cdAnyColor];
    Dialog.Color := FRows[Colour].Swatch.Color;
    if Dialog.Execute(Handle) then
    begin
      FValues.Values[ColourNames[Colour]] := ColourText(FromColor(Dialog.Color));
      ShowValues;
    end;
  finally
    Dialog.Free;
  end;
end;

procedure TStyleDesignerForm.ClearClick(Sender: TObject);
begin
  FValues.Values[ColourNames[TWinUIStyleColour((Sender as TButton).Tag)]] := '';
  ShowValues;
end;

procedure TStyleDesignerForm.PresetClick(Sender: TObject);
var
  Palettes: TArray<TWinUIStylePalette>;
  P: TWinUIStylePalette;
begin
  Palettes := StylePalettes;
  if (FPreset.ItemIndex < 0) or (FPreset.ItemIndex > High(Palettes)) then
    Exit;
  P := Palettes[FPreset.ItemIndex];
  FValues.Values['AccentLight'] := ColourText(P.AccentLight);
  FValues.Values['AccentDark'] := ColourText(P.AccentDark);
  FValues.Values['Bright'] := ColourText(P.Bright);
  FValues.Values['Deep'] := ColourText(P.Deep);
  FValues.Values['OnAccentLight'] := ColourText(P.OnLight);
  FValues.Values['OnAccentDark'] := ColourText(P.OnDark);
  if P.HasRoom then
  begin
    FValues.Values['BaseLight'] := ColourText(P.LightBase);
    FValues.Values['BaseDark'] := ColourText(P.DarkBase);
  end
  else
  begin
    FValues.Values['BaseLight'] := '';
    FValues.Values['BaseDark'] := '';
  end;
  FValues.Values['GradientFrom'] := ColourText(P.GradientFrom);
  FValues.Values['GradientTo'] := ColourText(P.GradientTo);
  FValues.Values['Glow1'] := ColourText(P.Glow1);
  FValues.Values['Glow2'] := ColourText(P.Glow2);
  FValues.Values['Glow3'] := ColourText(P.Glow3);
  if P.Tint then
    FValues.Values['TintSurfaces'] := ''
  else
    FValues.Values['TintSurfaces'] := 'False';
  if FValues.Values['Title'] = '' then
    FValues.Values['Title'] := 'My ' + P.Name;
  ShowValues;
end;

procedure TStyleDesignerForm.SaveClick(Sender: TObject);
var
  Dialog: TSaveDialog;
  Lines: TStringList;
  Name: string;
begin
  Dialog := TSaveDialog.Create(Self);
  Lines := TStringList.Create;
  try
    Dialog.Filter := StyleFileFilter;
    Dialog.DefaultExt := 'rwstyle';
    Dialog.FileName := FValues.Values['Title'];
    Dialog.Options := Dialog.Options + [ofOverwritePrompt];
    if not Dialog.Execute(Handle) then
      Exit;
    for Name in StyleBookAttributes do
      if FValues.Values[Name] <> '' then
        Lines.Add(Name + '=' + FValues.Values[Name]);
    Lines.WriteBOM := False;
    Lines.SaveToFile(Dialog.FileName, TEncoding.UTF8);
  finally
    Lines.Free;
    Dialog.Free;
  end;
end;

procedure TStyleDesignerForm.OpenClick(Sender: TObject);
var
  Dialog: TOpenDialog;
  Lines: TStringList;
  Name: string;
begin
  Dialog := TOpenDialog.Create(Self);
  Lines := TStringList.Create;
  try
    Dialog.Filter := StyleFileFilter;
    if not Dialog.Execute(Handle) then
      Exit;
    Lines.LoadFromFile(Dialog.FileName, TEncoding.UTF8);
    for Name in StyleBookAttributes do
      FValues.Values[Name] := Lines.Values[Name];
    ShowValues;
  finally
    Lines.Free;
    Dialog.Free;
  end;
end;

procedure TStyleDesignerForm.PreviewPaint(Sender: TObject);
begin
  PaintPreview(FPreview.Canvas, FPreview.ClientRect, FValues, FPPI / 96);
end;

procedure TStyleDesignerForm.GetValues(AAttributes: TStrings);
var
  Name: string;
begin
  for Name in StyleBookAttributes do
  begin
    // Values[] := '' would delete the line: the caller needs to see the attribute go
    if AAttributes.IndexOfName(Name) >= 0 then
      AAttributes.Delete(AAttributes.IndexOfName(Name));
    AAttributes.Add(Name + '=' + FValues.Values[Name]);
  end;
end;

end.
