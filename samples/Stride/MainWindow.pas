unit MainWindow;

{
  Stride's window: the glass sidebar, the frame of pages and the room behind
  the glass. The sidebar is made of plain buttons: a pill slides behind the
  button of the page in view, Patients opens its sub-items, and the whole bar
  folds to icons with tooltips. The glows drift on the compositor through
  RADWinUI.Motion, so they cost the UI thread nothing.
}

interface

uses
  System.SysUtils,
  System.Classes,
  System.Diagnostics,
  RADWinUI.Forms,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  ClinicData,
  MainWindow.Xaml;

type
  TMainWindow = class(TMainWindowBase)   // TMainWindowBase is generated from MainWindow.xaml
  private
    FSuggestions: TWinUIBindableList<TPatient>;
    FToastTimer: TWinUITimer;
    FCollapsed: Boolean;
    FPage: Integer;
    FStarted: Boolean;
    FLastCheckIn: TVisit;
    FSelectedBrush, FNormalBrush: TWinUISolidColorBrush;
    FAccentTimer: TWinUITimer;
    FThemeOverride: Integer;
    FWidthTimer: TWinUITimer;
    FWidthClock: TStopwatch;
    FWidthFrom, FWidthTo: Double;
    FSearchAfterFold: Boolean;
    procedure WidthTick(Sender: TObject);
    procedure ShowSidebarParts(AValue: Boolean);
    procedure FocusSearch;
    procedure AccentTick(Sender: TObject);
    procedure ThemeFollowed;
    function NavButtons: TArray<TWinUIButton>;
    procedure Select(AIndex: Integer; AAnimate: Boolean);
    procedure MovePill(AAnimate: Boolean);
    procedure ShowPatientsSub(AShow: Boolean);
    procedure SetCollapsed(AValue: Boolean; AAnimate: Boolean = True);
    procedure StartAtmosphere;
    procedure StopAtmosphere;
    procedure ShowCounts;
    procedure ShowToast(const AInitials, ATitle, AText: string);
    procedure ToastTick(Sender: TObject);
    procedure ClinicChanged(Sender: TObject);
    procedure FrameNavigated(Sender: TObject);
  public
    constructor Create; override;
    destructor Destroy; override;
    /// <summary>Shows page AIndex of the sidebar: 0 Overview to 6 Settings.</summary>
    procedure ShowPage(AIndex: Integer); overload;
    procedure ShowPage(AIndex: Integer; const AParameter: TWinUIPageParameter); overload;
    /// <summary>Applies the scene and the glass strength of ClinicTheme to the window and the page in view.</summary>
    procedure ApplyLookNow;
    /// <summary>Applies ThemeMode of ClinicTheme: as Windows, dark or light.</summary>
    procedure ApplyTheme;
    procedure ApplyDesktopGlass;
    procedure ApplyMotion;
    /// <summary>A short message in the corner of the window, such as a patient who checked in.</summary>
    procedure Notify(const AInitials, ATitle, AText: string);
    /// <summary>Marks the Patients sub-item of the filter in view: active, waiting or discharged.</summary>
    procedure MarkSub(const AFilter: string);
  published
    procedure RootLoaded(Sender: TObject; E: TWinUIRoutedEventArgs);
    procedure NavClick(Sender: TObject);
    procedure SubClick(Sender: TObject);
    procedure LogoClick(Sender: TObject);
    procedure CollapseClick(Sender: TObject);
    procedure SearchIconClick(Sender: TObject);
    procedure SearchTextChanged(Sender: TObject; E: TWinUIAutoSuggestBoxTextChangedEventArgs);
    procedure SearchSubmitted(Sender: TObject; E: TWinUIAutoSuggestBoxQuerySubmittedEventArgs);
  end;

var
  StrideWindow: TMainWindow;

implementation

uses
  System.Math,
  System.DateUtils,
  RADWinUI.Interop.Core,
  RADWinUI.Abi,
  RADWinUI.Motion,
  ClinicTheme,
  OverviewPage,
  SchedulePage,
  PatientsPage,
  AuthorizationsPage,
  ExercisesPage,
  BillingPage,
  SettingsPage;

const
  ExpandedWidth = 268;
  CollapsedWidth = 86;
  FoldTime = 280;   // milliseconds for the sidebar to fold or unfold
  PageNames: array[0..6] of string = ('Overview', 'Schedule', 'Patients', 'Authorizations', 'Exercises', 'Billing', 'Settings');

function PageClasses: TArray<TWinUIXamlPageClass>;
begin
  Result := [TOverviewPage, TSchedulePage, TPatientsPage, TAuthorizationsPage, TExercisesPage, TBillingPage, TSettingsPage];
end;

procedure SetTip(AElement: TWinUIObject; const AText: string);
var
  Element: IDependencyObject;
begin
  Element := TWinUIObject.IntfOf(AElement, IDependencyObject) as IDependencyObject;
  if AText = '' then
    ToolTipService.SetToolTip(Element, nil)
  else
    ToolTipService.SetToolTip(Element, PropertyValue.CreateString(WinStr(AText)));
end;

function Colour(A, R, G, B: Byte): TWinUIColor;
begin
  Result.A := A;
  Result.R := R;
  Result.G := G;
  Result.B := B;
end;

procedure ShowIf(AElement: TWinUIUIElement; AVisible: Boolean);
begin
  if AVisible then
    AElement.Visibility := TWinUIVisibility.Visible
  else
    AElement.Visibility := TWinUIVisibility.Collapsed;
end;

{ TMainWindow }

constructor TMainWindow.Create;
begin
  inherited;
  StrideWindow := Self;
  LoadSettings;
  // -dark and -light pick a theme without changing the saved one, for screenshots
  FThemeOverride := -1;
  if FindCmdLineSwitch('dark') then
    FThemeOverride := 1
  else if FindCmdLineSwitch('light') then
    FThemeOverride := 2;
  if Clinic = nil then
    Clinic := TClinic.Create;
  SetTitleBar(DragRegion);
  ReadWindowsAccent;
  FSuggestions := TWinUIBindableList<TPatient>.Create(False);
  SearchBox.ItemsSource := FSuggestions;
  FSelectedBrush := TWinUISolidColorBrush.Create(nil);
  FSelectedBrush.Color := Colour($FF, $FF, $FF, $FF);
  FNormalBrush := TWinUISolidColorBrush.Create(nil);
  // The theme first: it decides the colours ApplyLook gives the brushes
  ApplyTheme;
  ApplyDesktopGlass;
  Root.ActualThemeChanged.Add(
    procedure(Sender: TObject; E: TWinValue)
    begin
      ThemeFollowed;
    end);
  // Windows has no cheap event for an accent change here: a look every two seconds costs nothing
  FAccentTimer := TWinUITimer.Create;
  FAccentTimer.Interval := 2000;
  FAccentTimer.OnTimer := AccentTick;
  FAccentTimer.Enabled := True;
  FWidthTimer := TWinUITimer.Create;
  FWidthTimer.Interval := 10;
  FWidthTimer.OnTimer := WidthTick;
  FToastTimer := TWinUITimer.Create;
  FToastTimer.Interval := 4200;
  FToastTimer.OnTimer := ToastTick;
  TWinUIMotion.Hide(Toast);
  FPage := -1;
  ContentFrame.OnNavigated := FrameNavigated;
  ShowCounts;
  Clinic.Listen(ClinicChanged);
  Clinic.SetLive(LiveDesk and not FindCmdLineSwitch('nolive'));
  ContentFrame.Navigate(TOverviewPage);
end;

destructor TMainWindow.Destroy;
begin
  Clinic.Unlisten(ClinicChanged);
  Clinic.SetLive(False);
  FToastTimer.Free;
  FAccentTimer.Free;
  FWidthTimer.Free;
  StrideWindow := nil;
  inherited;
  // After inherited: the pages and the search box read the lists until the content goes
  FSuggestions.Free;
  FSelectedBrush.Free;
  FNormalBrush.Free;
  FreeAndNil(Clinic);
end;

procedure TMainWindow.RootLoaded(Sender: TObject; E: TWinUIRoutedEventArgs);
var
  Value: string;
begin
  if FStarted then
    Exit;
  FStarted := True;
  ApplyMotion;
  MovePill(False);
  // -page:N opens another page, for screenshots and tests
  if FindCmdLineSwitch('page', Value) then
    ShowPage(EnsureRange(StrToIntDef(Value, 0), 0, High(PageNames)));
  if FindCmdLineSwitch('collapsed') then
    SetCollapsed(True, False);
end;

function TMainWindow.NavButtons: TArray<TWinUIButton>;
begin
  Result := [NavOverview, NavSchedule, NavPatients, NavAuthorizations, NavExercises, NavBilling, NavSettings];
end;

procedure TMainWindow.ShowPage(AIndex: Integer);
begin
  ContentFrame.Navigate(PageClasses[AIndex]);
end;

procedure TMainWindow.ShowPage(AIndex: Integer; const AParameter: TWinUIPageParameter);
begin
  ContentFrame.Navigate(PageClasses[AIndex], AParameter);
end;

// Every navigation, from the sidebar or from a page, moves the pill
procedure TMainWindow.FrameNavigated(Sender: TObject);
var
  Classes: TArray<TWinUIXamlPageClass>;
  I: Integer;
begin
  if ContentFrame.CurrentPage = nil then
    Exit;
  Classes := PageClasses;
  for I := 0 to High(Classes) do
    if ContentFrame.CurrentPage.ClassType = Classes[I] then
    begin
      Select(I, FStarted);
      ApplyLook(ContentFrame.CurrentPage.Resources);
      Exit;
    end;
end;

procedure TMainWindow.Select(AIndex: Integer; AAnimate: Boolean);
var
  Buttons: TArray<TWinUIButton>;
  I: Integer;
begin
  Buttons := NavButtons;
  for I := 0 to High(Buttons) do
    if I = AIndex then
      Buttons[I].Foreground := FSelectedBrush
    else
      Buttons[I].Foreground := FNormalBrush;
  FPage := AIndex;
  ShowPatientsSub((AIndex = 2) and not FCollapsed);
  MovePill(AAnimate);
end;

procedure TMainWindow.MovePill(AAnimate: Boolean);
var
  Buttons: TArray<TWinUIButton>;
  Y: Single;
begin
  if FPage < 0 then
    Exit;
  Buttons := NavButtons;
  NavPanel.UpdateLayout;
  Y := Buttons[FPage].ActualOffset.Y;
  if AAnimate and Motion then
    TWinUIMotion.SlideTo(Pill, 0, Y, 420)
  else
    TWinUIMotion.SlideTo(Pill, 0, Y, 1);
end;

procedure TMainWindow.ShowPatientsSub(AShow: Boolean);
begin
  if AShow = (PatientsSub.Visibility = TWinUIVisibility.Visible) then
    Exit;
  ShowIf(PatientsSub, AShow);
  if AShow then
  begin
    PatientsChevron.Glyph := #$E70E;
    if Motion then
      TWinUIMotion.Enter(PatientsSub, 60, 320, -8);
  end
  else
    PatientsChevron.Glyph := #$E70D;
end;

procedure TMainWindow.NavClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0);
  if Index = FPage then
  begin
    // Patients again: the sub-items open and close
    if Index = 2 then
      ShowPatientsSub(PatientsSub.Visibility <> TWinUIVisibility.Visible);
    MovePill(True);
    Exit;
  end;
  ShowPage(Index);
end;

procedure TMainWindow.SubClick(Sender: TObject);
var
  Filter: string;
begin
  Filter := (Sender as TWinUIFrameworkElement).Tag.AsString;
  if ContentFrame.CurrentPage is TPatientsPage then
    TPatientsPage(ContentFrame.CurrentPage).ShowFilter(Filter)
  else
    ShowPage(2, Filter);
end;

procedure TMainWindow.LogoClick(Sender: TObject);
begin
  if FCollapsed then
    SetCollapsed(False)
  else
    ShowPage(0);
end;

procedure TMainWindow.CollapseClick(Sender: TObject);
begin
  SetCollapsed(not FCollapsed);
end;

procedure TMainWindow.SearchIconClick(Sender: TObject);
begin
  // The search box shows once the bar has unfolded, then it takes the focus
  FSearchAfterFold := True;
  SetCollapsed(False);
  if not FWidthTimer.Enabled then
    FocusSearch;
end;

// Folded, the sidebar shows only the icons: each button gets its name as a tooltip.
// The width eases between the two sizes. Folding, the labels go first so nothing
// wraps while the bar narrows. Unfolding, they come back once the bar is wide again.
procedure TMainWindow.SetCollapsed(AValue: Boolean; AAnimate: Boolean);
begin
  FCollapsed := AValue;
  if AValue then
    FWidthTo := CollapsedWidth
  else
    FWidthTo := ExpandedWidth;
  if not (AAnimate and Motion and FStarted) then
  begin
    FWidthTimer.Enabled := False;
    Sidebar.Width := FWidthTo;
    ShowSidebarParts(AValue);
    Exit;
  end;
  FWidthFrom := Sidebar.Width;
  if IsNan(FWidthFrom) then
    FWidthFrom := Sidebar.ActualWidth;
  if AValue then
    ShowSidebarParts(True);
  FWidthClock := TStopwatch.StartNew;
  FWidthTimer.Enabled := True;
end;

procedure TMainWindow.WidthTick(Sender: TObject);
var
  T, Eased: Double;
begin
  T := FWidthClock.ElapsedMilliseconds / FoldTime;
  if T > 1 then
    T := 1;
  // Ease out (cubic): quick at the start, settling softly at the end
  Eased := 1 - Power(1 - T, 3);
  Sidebar.Width := FWidthFrom + (FWidthTo - FWidthFrom) * Eased;
  if T < 1 then
    Exit;
  FWidthTimer.Enabled := False;
  if not FCollapsed then
  begin
    ShowSidebarParts(False);
    if FSearchAfterFold then
      FocusSearch;
  end;
end;

procedure TMainWindow.FocusSearch;
begin
  FSearchAfterFold := False;
  SearchBox.Focus(TWinUIFocusState.Programmatic);
end;

procedure TMainWindow.ShowSidebarParts(AValue: Boolean);
var
  Buttons: TArray<TWinUIButton>;
  I: Integer;
  Labels: TArray<TWinUIUIElement>;
  Part: TWinUIUIElement;
begin
  Labels := [BrandText, CollapseButton, OverviewLabel, ScheduleLabel, TodayCount, PatientsLabel, PatientsChevron,
    AuthorizationsLabel, AuthBadge, ExercisesLabel, BillingLabel, SettingsLabel, ClinicHeader, ManageHeader,
    SearchBox, CapacityCard, UserText];
  for Part in Labels do
    ShowIf(Part, not AValue);
  ShowIf(SearchIconButton, AValue);
  ShowIf(ExpandButton, AValue);
  ShowIf(AuthDot, AValue and (Clinic.ExpiringCount > 0));
  if AValue then
    ShowPatientsSub(False)
  else
    ShowPatientsSub(FPage = 2);
  Buttons := NavButtons;
  for I := 0 to High(Buttons) do
    if AValue then
      SetTip(Buttons[I], PageNames[I])
    else
      SetTip(Buttons[I], '');
  if AValue then
    SetTip(NavAuthorizations, Format('Authorizations  -  %d expiring', [Clinic.ExpiringCount]));
  if Motion then
    TWinUIMotion.Enter(NavPanel, 0, 260, 0);
  MovePill(False);
end;

procedure TMainWindow.ShowCounts;
var
  Expiring, Booked, Capacity: Integer;
  Day: TDate;
begin
  Expiring := Clinic.ExpiringCount;
  AuthBadgeText.Text := IntToStr(Expiring);
  if Expiring = 0 then
    AuthBadge.Opacity := 0
  else
    AuthBadge.Opacity := 1;
  ShowIf(AuthDot, FCollapsed and (Expiring > 0));
  TodayCount.Text := IntToStr(Clinic.SessionsOn(Date));
  // Booked sessions of the week against what four therapists can treat
  Booked := 0;
  for Day in WorkWeek(Date) do
    Inc(Booked, Clinic.SessionsOn(Day));
  Capacity := Length(Clinic.Therapists) * (5 * 11 + 5);
  CapacityBar.Value := Min(100, 100 * Booked / Capacity);
  CapacityText.Text := Format('%d%% booked, %d sessions', [Round(CapacityBar.Value), Booked]);
end;

procedure TMainWindow.ClinicChanged(Sender: TObject);
var
  Visit: TVisit;
begin
  ShowCounts;
  Visit := Clinic.LastCheckIn;
  if (Visit <> nil) and (Visit <> FLastCheckIn) then
  begin
    FLastCheckIn := Visit;
    ShowToast(Visit.Initials, Visit.PatientName + ' checked in',
      Format('%s %s with %s, %s', [Visit.TimeText, Visit.Kind, Visit.TherapistName.Replace('Dr. ', ''), Visit.Room]));
  end;
end;

procedure TMainWindow.ShowToast(const AInitials, ATitle, AText: string);
begin
  ToastInitials.Text := AInitials;
  ToastTitle.Text := ATitle;
  ToastText.Text := AText;
  TWinUIMotion.Reset(Toast);
  TWinUIMotion.Enter(Toast, 0, 420, 26);
  FToastTimer.Enabled := False;
  FToastTimer.Enabled := True;
end;

procedure TMainWindow.Notify(const AInitials, ATitle, AText: string);
begin
  ShowToast(AInitials, ATitle, AText);
end;

procedure TMainWindow.MarkSub(const AFilter: string);
const
  Tags: array[0..2] of string = ('active', 'waiting', 'discharged');
var
  Dots: TArray<TWinUIEllipse>;
  I: Integer;
begin
  Dots := [SubDot0, SubDot1, SubDot2];
  for I := 0 to High(Dots) do
    if Tags[I] = AFilter then
      Dots[I].Opacity := 1
    else
      Dots[I].Opacity := 0;
end;

procedure TMainWindow.ToastTick(Sender: TObject);
begin
  FToastTimer.Enabled := False;
  TWinUIMotion.Leave(Toast, 260, 16);
end;

{ The room behind the glass }

procedure TMainWindow.StartAtmosphere;
begin
  // Slow and out of step: the eye never catches the loop
  TWinUIMotion.Drift(Orb1, -160, -90, 23000);
  TWinUIMotion.Drift(Orb2, -220, 110, 29000, 1500);
  TWinUIMotion.Drift(Orb3, 180, 120, 31000, 800);
  TWinUIMotion.Drift(Orb4, -120, 80, 19000, 2600);
  TWinUIMotion.Drift(Beam1, 60, 0, 17000);
  TWinUIMotion.Drift(Beam2, 40, 0, 13000, 900);
  TWinUIMotion.Drift(Beam3, -50, 0, 21000, 400);
end;

procedure TMainWindow.StopAtmosphere;
var
  Part: TWinUIObject;
begin
  for Part in TArray<TWinUIObject>.Create(Orb1, Orb2, Orb3, Orb4, Beam1, Beam2, Beam3) do
    TWinUIMotion.Reset(Part);
end;

procedure TMainWindow.ApplyMotion;
begin
  if Motion then
    StartAtmosphere
  else
    StopAtmosphere;
end;

procedure TMainWindow.ApplyLookNow;
begin
  ApplyLook(Root.Resources);
  ApplyLook(Sidebar.Resources);
  if ContentFrame.CurrentPage <> nil then
    ApplyLook(ContentFrame.CurrentPage.Resources);
  if IsLight then
    FNormalBrush.Color := Colour($D9, $1B, $1D, $24)
  else
    FNormalBrush.Color := Colour($C7, $FF, $FF, $FF);
end;

procedure TMainWindow.ApplyTheme;
const
  Themes: array[0..2] of TWinUIElementTheme = (TWinUIElementTheme.Default, TWinUIElementTheme.Dark,
    TWinUIElementTheme.Light);
  TitleThemes: array[0..2] of TWinUITitleBarTheme = (TWinUITitleBarTheme.UseDefaultAppMode, TWinUITitleBarTheme.Dark,
    TWinUITitleBarTheme.Light);
var
  Mode: Integer;
begin
  Mode := ThemeMode;
  if FThemeOverride >= 0 then
    Mode := FThemeOverride;
  Root.RequestedTheme := Themes[Mode];
  AppWindow.TitleBar.PreferredTheme := TitleThemes[Mode];
  ThemeFollowed;
end;

// The theme in effect changed, by the setting or by Windows: every brush follows
procedure TMainWindow.ThemeFollowed;
begin
  IsLight := Root.ActualTheme = TWinUIElementTheme.Light;
  ApplyLookNow;
end;

procedure TMainWindow.AccentTick(Sender: TObject);
begin
  if ReadWindowsAccent and (SceneIndex = 0) then
    ApplyLookNow;
end;

// On: the desktop shows through, blurred. Off: a solid dark room, the glass still blurs the glows.
procedure TMainWindow.ApplyDesktopGlass;
begin
  ShowIf(SolidBase, not DesktopGlass);
end;

{ Search }

procedure TMainWindow.SearchTextChanged(Sender: TObject; E: TWinUIAutoSuggestBoxTextChangedEventArgs);
var
  Text: string;
  I: Integer;
begin
  if E.Reason <> TWinUIAutoSuggestionBoxTextChangeReason.UserInput then
    Exit;
  FSuggestions.Clear;
  Text := LowerCase(Trim(SearchBox.Text));
  if Text = '' then
    Exit;
  for I := 0 to Clinic.Patients.Count - 1 do
    if (FSuggestions.Count < 6) and ((Pos(Text, LowerCase(Clinic.Patients[I].Name)) > 0) or
      (Pos(Text, LowerCase(Clinic.Patients[I].Condition)) > 0)) then
      FSuggestions.Add(Clinic.Patients[I]);
end;

// Enter, the search button or a chosen patient: the Patients page opens with it
procedure TMainWindow.SearchSubmitted(Sender: TObject; E: TWinUIAutoSuggestBoxQuerySubmittedEventArgs);
var
  Text: string;
begin
  Text := Trim(E.QueryText);
  FSuggestions.Clear;
  if Text = '' then
    Exit;
  if Clinic.FindPatient(Text) <> nil then
    Text := 'patient:' + Text
  else
    Text := 'search:' + Text;
  if ContentFrame.CurrentPage is TPatientsPage then
    TPatientsPage(ContentFrame.CurrentPage).ShowFilter(Text)
  else
    ShowPage(2, Text);
end;

end.
