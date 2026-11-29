unit SettingsPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  ClinicData,
  SettingsPage.Xaml;

type
  TSettingsPage = class(TSettingsPageBase)   // generated from SettingsPage.xaml
  private
    FTeam: TWinUIBindableList<TTherapist>;
    FLoading: Boolean;
    procedure ShowSettings;
    procedure ShowScene;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure SceneClick(Sender: TObject);
    procedure ThemeChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure GlassChanged(Sender: TObject; E: TWinUIRangeBaseValueChangedEventArgs);
    procedure DesktopSwitchToggled(Sender: TObject);
    procedure MotionSwitchToggled(Sender: TObject);
    procedure LiveSwitchToggled(Sender: TObject);
    procedure ResetClick(Sender: TObject);
  end;

implementation

uses
  RADWinUI.Motion,
  ClinicTheme,
  MainWindow;

constructor TSettingsPage.Create;
var
  Therapist: TTherapist;
begin
  inherited;
  ApplyLook(Resources);
  FTeam := TWinUIBindableList<TTherapist>.Create(False);
  for Therapist in Clinic.Therapists do
    FTeam.Add(Therapist);
  TeamList.ItemsSource := FTeam;
  RoomsText.Text := '3 rooms, a gym and a pool';
  InsurersText.Text := Format('%d insurers and self-pay', [High(Insurers)]);
end;

destructor TSettingsPage.Destroy;
begin
  inherited;
  FTeam.Free;
end;

procedure TSettingsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  ShowSettings;
  if Motion then
  begin
    TWinUIMotion.Enter(Header, 30, 460, 20);
    TWinUIMotion.Enter(LookCard, 90, 480, 22);
    TWinUIMotion.Enter(AppCard, 160, 500, 24);
    TWinUIMotion.Enter(ClinicCard, 220, 500, 24);
  end;
end;

procedure TSettingsPage.ShowSettings;
begin
  FLoading := True;
  try
    ThemeBox.SelectedIndex := ThemeMode;
    GlassSlider.Value := Round(GlassLevel * 100);
    GlassValue.Text := Format('%d%%', [Round(GlassLevel * 100)]);
    DesktopSwitch.IsOn := DesktopGlass;
    MotionSwitch.IsOn := Motion;
    LiveSwitch.IsOn := LiveDesk;
  finally
    FLoading := False;
  end;
  ShowScene;
end;

procedure TSettingsPage.ShowScene;
var
  Marks: TArray<TWinUIBorder>;
  I: Integer;
begin
  Marks := [SceneMark0, SceneMark1, SceneMark2, SceneMark3, SceneMark4];
  for I := 0 to High(Marks) do
    if I = SceneIndex then
      Marks[I].Visibility := TWinUIVisibility.Visible
    else
      Marks[I].Visibility := TWinUIVisibility.Collapsed;
end;

procedure TSettingsPage.SceneClick(Sender: TObject);
begin
  SceneIndex := StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0);
  SaveSettings;
  ShowScene;
  StrideWindow.ApplyLookNow;
  if Motion then
    TWinUIMotion.Pulse((Sender as TWinUIFrameworkElement), 1.06);
end;

procedure TSettingsPage.ThemeChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  if FLoading or (ThemeBox.SelectedIndex < 0) then
    Exit;
  ThemeMode := ThemeBox.SelectedIndex;
  SaveSettings;
  StrideWindow.ApplyTheme;
end;

procedure TSettingsPage.GlassChanged(Sender: TObject; E: TWinUIRangeBaseValueChangedEventArgs);
begin
  if FLoading then
    Exit;
  GlassLevel := GlassSlider.Value / 100;
  GlassValue.Text := Format('%d%%', [Round(GlassSlider.Value)]);
  SaveSettings;
  StrideWindow.ApplyLookNow;
end;

procedure TSettingsPage.DesktopSwitchToggled(Sender: TObject);
begin
  if FLoading then
    Exit;
  DesktopGlass := DesktopSwitch.IsOn;
  SaveSettings;
  StrideWindow.ApplyDesktopGlass;
end;

procedure TSettingsPage.MotionSwitchToggled(Sender: TObject);
begin
  if FLoading then
    Exit;
  Motion := MotionSwitch.IsOn;
  SaveSettings;
  StrideWindow.ApplyMotion;
end;

procedure TSettingsPage.LiveSwitchToggled(Sender: TObject);
begin
  if FLoading then
    Exit;
  LiveDesk := LiveSwitch.IsOn;
  SaveSettings;
  Clinic.SetLive(LiveDesk);
end;

procedure TSettingsPage.ResetClick(Sender: TObject);
begin
  SceneIndex := 0;
  ThemeMode := 0;
  GlassLevel := 0.42;
  DesktopGlass := True;
  Motion := True;
  LiveDesk := True;
  SaveSettings;
  ShowSettings;
  StrideWindow.ApplyTheme;
  StrideWindow.ApplyDesktopGlass;
  StrideWindow.ApplyMotion;
  Clinic.SetLive(LiveDesk);
end;

end.
