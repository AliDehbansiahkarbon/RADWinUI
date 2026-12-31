unit MainWindow;

interface

uses
  System.SysUtils,
  RADWinUI.Forms,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Styler,
  MainWindow.Xaml;

type
  TMainWindow = class(TMainWindowBase)   // TMainWindowBase is generated from MainWindow.xaml
  private
    FReady: Boolean;
    // True while the controls are set from the Styler, so their handlers do not set it back
    FSyncing: Boolean;
    procedure ShowStyle;
  public
    constructor Create; override;
  published
    procedure StyleChanged(Sender: TObject; const E: TWinValue);
    procedure AccentToggled(Sender: TObject; E: TWinUIRoutedEventArgs);
    procedure SwatchClick(Sender: TObject);
    procedure BackdropChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure CornerChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure DensityChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure TitleBarToggled(Sender: TObject; E: TWinUIRoutedEventArgs);
  end;

implementation

const
  // The swatches' colours, in the order of the buttons in MainWindow.xaml
  SwatchColors: array[0..5] of Cardinal = ($E11D48, $C2410C, $D97706, $4D7C0F, $0F766E, $4F46E5);
  ThemeNames: array[TWinUIStylerTheme] of string = ('System theme', 'Dark theme', 'Light theme');

constructor TMainWindow.Create;
begin
  inherited;
  FReady := True;
  ShowStyle;
end;

// Puts the Styler's state into the left column and the status line
procedure TMainWindow.ShowStyle;
var
  Accent: string;
begin
  FSyncing := True;
  try
    AccentSwitch.IsOn := AppStyler.AccentMode = TWinUIAccentMode.Manual;
    BackdropBox.SelectedIndex := Ord(AppStyler.Backdrop);
    CornerBox.SelectedIndex := Ord(AppStyler.CornerStyle);
    // The Atelier StyleBook has a CornerSize of its own, which wins over CornerStyle
    CornerBox.IsEnabled := AppStyler.Preset <> TWinUIStylerPreset.Custom;
    DensityBox.SelectedIndex := Ord(AppStyler.Density);
    TitleBarSwitch.IsOn := AppStyler.StyledTitleBar;
  finally
    FSyncing := False;
  end;
  if AppStyler.AccentMode = TWinUIAccentMode.Manual then
    Accent := Format('accent #%.6x', [AppStyler.AccentRgb])
  else if AppStyler.Preset = TWinUIStylerPreset.Fluent then
    Accent := 'Windows accent'
  else
    Accent := 'the style''s accent';
  StatusText.Text := Format('%s  |  %s  |  %s', [AppStyler.PresetName(AppStyler.Preset),
    ThemeNames[AppStyler.Theme], Accent]);
end;

procedure TMainWindow.StyleChanged(Sender: TObject; const E: TWinValue);
begin
  if FReady then
    ShowStyle;
end;

procedure TMainWindow.AccentToggled(Sender: TObject; E: TWinUIRoutedEventArgs);
begin
  if not FReady or FSyncing then
    Exit;
  if AccentSwitch.IsOn then
    AppStyler.UseAccent(AppStyler.AccentRgb) // keep the colour in use, now as a manual one
  else
    AppStyler.AccentMode := TWinUIAccentMode.Automatic;
end;

procedure TMainWindow.SwatchClick(Sender: TObject);
var
  Swatches: TArray<TObject>;
  I: Integer;
begin
  Swatches := [RoseSwatch, ClaySwatch, HoneySwatch, SageSwatch, TealSwatch, IndigoSwatch];
  for I := 0 to High(Swatches) do
    if Swatches[I] = Sender then
      AppStyler.UseAccent(SwatchColors[I]);
end;

procedure TMainWindow.BackdropChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  if FReady and not FSyncing and (BackdropBox.SelectedIndex >= 0) then
    AppStyler.Backdrop := TWinUIStylerBackdrop(BackdropBox.SelectedIndex);
end;

procedure TMainWindow.CornerChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  if FReady and not FSyncing and (CornerBox.SelectedIndex >= 0) then
    AppStyler.CornerStyle := TWinUICornerStyle(CornerBox.SelectedIndex);
end;

procedure TMainWindow.DensityChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  if FReady and not FSyncing and (DensityBox.SelectedIndex >= 0) then
    AppStyler.Density := TWinUIDensity(DensityBox.SelectedIndex);
end;

procedure TMainWindow.TitleBarToggled(Sender: TObject; E: TWinUIRoutedEventArgs);
begin
  if FReady and not FSyncing then
    AppStyler.StyledTitleBar := TitleBarSwitch.IsOn;
end;

end.
