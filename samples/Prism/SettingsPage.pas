unit SettingsPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Pages,
  PrismData,
  SettingsPage.Xaml;

type
  TSettingsPage = class(TSettingsPageBase)   // generated from SettingsPage.xaml
  private
    FLoading: Boolean;
    procedure ShowSettings;
    procedure ShowGem;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
  published
    procedure GemClick(Sender: TObject);
    procedure ThemeChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure NavigationChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure MotionSwitchToggled(Sender: TObject);
    procedure NoticeToggled(Sender: TObject);
    procedure ProfileChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
    procedure SaveClick(Sender: TObject);
    procedure ResetClick(Sender: TObject);
  end;

implementation

uses
  RADWinUI.Motion,
  PrismTheme,
  MainWindow;

constructor TSettingsPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  MessagesSwitch.IsOn := True;
  DealsSwitch.IsOn := True;
  DigestSwitch.IsOn := False;
end;

procedure TSettingsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
var
  Parts: TArray<TWinUIObject>;
  I: Integer;
begin
  ShowSettings;
  if Motion then
  begin
    Parts := [Header, GemCard, LookCard, NoticeCard, ProfileCard];
    for I := 0 to High(Parts) do
      TWinUIMotion.Enter(Parts[I], 30 + I * 70, 500, 22);
  end;
end;

procedure TSettingsPage.ShowSettings;
begin
  FLoading := True;
  try
    ThemeBox.SelectedIndex := ThemeMode;
    NavigationBox.SelectedIndex := NavigationMode;
    MotionSwitch.IsOn := Motion;
  finally
    FLoading := False;
  end;
  ShowGem;
end;

// The gem in use carries a tick and a ring of the accent colour
procedure TSettingsPage.ShowGem;
var
  Tiles: TArray<TWinUIButton>;
  Marks: TArray<TWinUIFontIcon>;
  I: Integer;
begin
  Tiles := [GemTile0, GemTile1, GemTile2, GemTile3, GemTile4, GemTile5, GemTile6, GemTile7, GemTile8, GemTile9,
    GemTile10];
  Marks := [GemMark0, GemMark1, GemMark2, GemMark3, GemMark4, GemMark5, GemMark6, GemMark7, GemMark8, GemMark9,
    GemMark10];
  for I := 0 to High(Tiles) do
  begin
    if I = GemIndex then
    begin
      Tiles[I].BorderBrush := ThemeBrush(Self, Resources, 'Accent');
      Tiles[I].Background := ThemeBrush(Self, Resources, 'AccentFaint');
      Marks[I].Visibility := TWinUIVisibility.Visible;
    end
    else
    begin
      Tiles[I].BorderBrush := ThemeBrush(Self, Resources, 'RimBrush');
      Tiles[I].Background := ThemeBrush(Self, Resources, 'Ink08');
      Marks[I].Visibility := TWinUIVisibility.Collapsed;
    end;
  end;
  GemHint.Text := Gems[GemIndex].Name + ', ' + LowerCase(Gems[GemIndex].Note);
end;

procedure TSettingsPage.GemClick(Sender: TObject);
begin
  PrismWindow.PickGem(StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0));
  ShowGem;
  if Motion then
    TWinUIMotion.Pulse(Sender as TWinUIFrameworkElement, 1.04);
end;

procedure TSettingsPage.ThemeChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  if FLoading or (ThemeBox.SelectedIndex < 0) then
    Exit;
  ThemeMode := ThemeBox.SelectedIndex;
  SaveSettings;
  PrismWindow.ApplyTheme;
  ShowGem;
end;

procedure TSettingsPage.NavigationChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  if FLoading or (NavigationBox.SelectedIndex < 0) then
    Exit;
  PrismWindow.PickNavigation(NavigationBox.SelectedIndex);
end;

procedure TSettingsPage.MotionSwitchToggled(Sender: TObject);
begin
  if FLoading then
    Exit;
  Motion := MotionSwitch.IsOn;
  SaveSettings;
end;

procedure TSettingsPage.NoticeToggled(Sender: TObject);
begin
  SavedText.Text := '';
end;

procedure TSettingsPage.ProfileChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
begin
  ProfileInitials.Text := InitialsOf(Trim(ProfileName.Text));
  SavedText.Text := '';
end;

procedure TSettingsPage.SaveClick(Sender: TObject);
begin
  SavedText.Text := 'Saved';
  if Motion then
    TWinUIMotion.Enter(SavedText, 0, 300, 6);
end;

// Back to Sapphire, following Windows, with the sidebar
procedure TSettingsPage.ResetClick(Sender: TObject);
begin
  ThemeMode := 0;
  Motion := True;
  SaveSettings;
  PrismWindow.ApplyTheme;
  PrismWindow.PickNavigation(0);
  PrismWindow.PickGem(0);
  ShowSettings;
end;

end.
