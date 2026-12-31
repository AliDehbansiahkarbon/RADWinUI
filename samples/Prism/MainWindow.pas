unit MainWindow;

{
  Prism's window: the sidebar (open or folded to icons), the floating dock that
  can take its place, the top bar with search and the theme menu, and the room
  behind the panels, lit by the gem's glow. A pill slides behind the page in
  view, in the sidebar and in the dock. Picking a gem recolours every brush in
  place, so the whole window changes at once without reloading a page.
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
  PrismData,
  MainWindow.Xaml;

type
  TMainWindow = class(TMainWindowBase)   // TMainWindowBase is generated from MainWindow.xaml
  private
    FSuggestions: TWinUIBindableList<TSuggestion>;
    FPage: Integer;
    FStarted: Boolean;
    FThemeOverride: Integer;
    FOnAccentBrush, FNormalBrush, FRimBrush, FAccentBrush: TWinUISolidColorBrush;
    FSwatchBrushes: array[0..10] of TWinUISolidColorBrush;
    FAccentTimer: TWinUITimer;
    FWidthTimer: TWinUITimer;
    FWidthClock: TStopwatch;
    FWidthFrom, FWidthTo: Double;
    procedure WidthTick(Sender: TObject);
    procedure AccentTick(Sender: TObject);
    procedure ThemeFollowed;
    function NavButtons: TArray<TWinUIButton>;
    function DockButtons: TArray<TWinUIButton>;
    procedure Select(AIndex: Integer; AAnimate: Boolean);
    procedure MovePills(AAnimate: Boolean);
    procedure ShowSidebarParts(AFolded: Boolean);
    procedure SetFolded(AValue: Boolean; AAnimate: Boolean = True);
    procedure ShowNavigationMode;
    procedure ShowThemeMenuState;
    procedure StartAtmosphere;
    procedure FrameNavigated(Sender: TObject);
  public
    constructor Create; override;
    destructor Destroy; override;
    /// <summary>Shows page AIndex: 0 Home to 8 Settings.</summary>
    procedure ShowPage(AIndex: Integer); overload;
    procedure ShowPage(AIndex: Integer; const AParameter: TWinUIPageParameter); overload;
    /// <summary>Applies the gem and the appearance to the window and the page in view.</summary>
    procedure ApplyLookNow;
    /// <summary>Applies ThemeMode: as Windows, dark or light.</summary>
    procedure ApplyTheme;
    /// <summary>Picks gem AIndex for the whole workspace.</summary>
    procedure PickGem(AIndex: Integer);
    /// <summary>Switches between the sidebar (0) and the floating dock (1).</summary>
    procedure PickNavigation(AMode: Integer);
    /// <summary>Recounts the unread conversations and open decisions on the badges.</summary>
    procedure Recount;
  published
    procedure RootLoaded(Sender: TObject; E: TWinUIRoutedEventArgs);
    procedure NavClick(Sender: TObject);
    procedure LogoClick(Sender: TObject);
    procedure FoldClick(Sender: TObject);
    procedure GemClick(Sender: TObject);
    procedure AppearanceClick(Sender: TObject);
    procedure NavigationModeClick(Sender: TObject);
    procedure ModeClick(Sender: TObject);
    procedure NewDealClick(Sender: TObject);
    procedure SearchTextChanged(Sender: TObject; E: TWinUIAutoSuggestBoxTextChangedEventArgs);
    procedure SearchSubmitted(Sender: TObject; E: TWinUIAutoSuggestBoxQuerySubmittedEventArgs);
  end;

var
  PrismWindow: TMainWindow;

const
  PageNames: array[0..8] of string = ('Home', 'Dashboard', 'Conversations', 'Contacts', 'Companies', 'Deals',
    'Calendar', 'Reports', 'Settings');

implementation

uses
  System.Math,
  RADWinUI.Interop.Core,
  RADWinUI.Abi,
  RADWinUI.Motion,
  PrismTheme,
  HomePage,
  DashboardPage,
  ConversationsPage,
  ContactsPage,
  CompaniesPage,
  DealsPage,
  CalendarPage,
  ReportsPage,
  SettingsPage;

const
  OpenWidth = 236;
  FoldedWidth = 70;
  FoldTime = 260;   // milliseconds for the sidebar to fold or open

function PageClasses: TArray<TWinUIXamlPageClass>;
begin
  Result := [THomePage, TDashboardPage, TConversationsPage, TContactsPage, TCompaniesPage, TDealsPage,
    TCalendarPage, TReportsPage, TSettingsPage];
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

procedure ShowIf(AElement: TWinUIUIElement; AVisible: Boolean);
begin
  if AVisible then
    AElement.Visibility := TWinUIVisibility.Visible
  else
    AElement.Visibility := TWinUIVisibility.Collapsed;
end;

procedure SetChecked(AButton: TWinUIToggleButton; AValue: Boolean);
begin
  AButton.IsChecked := PropertyValue.CreateBoolean(AValue) as IReference_Boolean;
end;

function TagOf(Sender: TObject): Integer;
begin
  Result := StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0);
end;

function Brush: TWinUISolidColorBrush;
begin
  Result := TWinUISolidColorBrush.Create(nil);
end;

{ TMainWindow }

constructor TMainWindow.Create;
var
  Value: string;
  I: Integer;
begin
  inherited;
  PrismWindow := Self;
  LoadSettings;
  // Switches for screenshots and tests, none of them saved:
  // -dark, -light, -gem:N, -dock, -sidebar, -folded, -page:N, -nomotion
  FThemeOverride := -1;
  if FindCmdLineSwitch('dark') then
    FThemeOverride := 1
  else if FindCmdLineSwitch('light') then
    FThemeOverride := 2;
  if FindCmdLineSwitch('gem', Value) then
    GemIndex := EnsureRange(StrToIntDef(Value, 0), 0, High(Gems));
  if FindCmdLineSwitch('dock') then
    NavigationMode := 1
  else if FindCmdLineSwitch('sidebar') then
    NavigationMode := 0;
  if FindCmdLineSwitch('folded') then
    SidebarCollapsed := True;
  if FindCmdLineSwitch('nomotion') then
    Motion := False;
  if Sales = nil then
    Sales := TSales.Create;
  SetTitleBar(DragRegion);
  ReadWindowsAccent;
  FSuggestions := TWinUIBindableList<TSuggestion>.Create(True);
  SearchBox.ItemsSource := FSuggestions;
  FOnAccentBrush := Brush;
  FNormalBrush := Brush;
  FRimBrush := Brush;
  FAccentBrush := Brush;
  for I := 0 to High(FSwatchBrushes) do
    FSwatchBrushes[I] := Brush;
  Swatch0.Fill := FSwatchBrushes[0];
  Swatch1.Fill := FSwatchBrushes[1];
  Swatch2.Fill := FSwatchBrushes[2];
  Swatch3.Fill := FSwatchBrushes[3];
  Swatch4.Fill := FSwatchBrushes[4];
  Swatch5.Fill := FSwatchBrushes[5];
  Swatch6.Fill := FSwatchBrushes[6];
  Swatch7.Fill := FSwatchBrushes[7];
  Swatch10.Fill := FSwatchBrushes[10];
  Dot0.Fill := FSwatchBrushes[0];
  Dot1.Fill := FSwatchBrushes[1];
  Dot2.Fill := FSwatchBrushes[2];
  Dot3.Fill := FSwatchBrushes[3];
  Dot4.Fill := FSwatchBrushes[4];
  Dot5.Fill := FSwatchBrushes[5];
  Dot6.Fill := FSwatchBrushes[6];
  Dot7.Fill := FSwatchBrushes[7];
  Dot10.Fill := FSwatchBrushes[10];
  ApplyTheme;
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
  FPage := -1;
  ContentFrame.OnNavigated := FrameNavigated;
  Recount;
  ShowNavigationMode;
  SetFolded(SidebarCollapsed, False);
  ContentFrame.Navigate(THomePage);
end;

destructor TMainWindow.Destroy;
var
  I: Integer;
begin
  FAccentTimer.Free;
  FWidthTimer.Free;
  PrismWindow := nil;
  inherited;
  // After inherited: the pages and the search box read these until the content goes
  FSuggestions.Free;
  FOnAccentBrush.Free;
  FNormalBrush.Free;
  FRimBrush.Free;
  FAccentBrush.Free;
  for I := 0 to High(FSwatchBrushes) do
    FSwatchBrushes[I].Free;
  FreeAndNil(Sales);
end;

procedure TMainWindow.RootLoaded(Sender: TObject; E: TWinUIRoutedEventArgs);
var
  Value: string;
begin
  if FStarted then
    Exit;
  FStarted := True;
  if Motion then
    StartAtmosphere;
  MovePills(False);
  if FindCmdLineSwitch('page', Value) then
    ShowPage(EnsureRange(StrToIntDef(Value, 0), 0, High(PageNames)));
end;

function TMainWindow.NavButtons: TArray<TWinUIButton>;
begin
  Result := [NavHome, NavDashboard, NavConversations, NavContacts, NavCompanies, NavDeals, NavCalendar, NavReports,
    NavSettings];
end;

function TMainWindow.DockButtons: TArray<TWinUIButton>;
begin
  Result := [DockHome, DockDashboard, DockConversations, DockContacts, DockCompanies, DockDeals, DockCalendar,
    DockReports, DockSettings];
end;

procedure TMainWindow.ShowPage(AIndex: Integer);
begin
  if (FPage = AIndex) and (ContentFrame.CurrentPage <> nil) then
    Exit;
  ContentFrame.Navigate(PageClasses[AIndex]);
end;

procedure TMainWindow.ShowPage(AIndex: Integer; const AParameter: TWinUIPageParameter);
begin
  ContentFrame.Navigate(PageClasses[AIndex], AParameter);
end;

// Every navigation, from the sidebar, the dock, search or a page, moves the pills
procedure TMainWindow.FrameNavigated(Sender: TObject);
var
  Classes: TArray<TWinUIXamlPageClass>;
  I: Integer;
begin
  if ContentFrame.CurrentPage = nil then
    Exit;
  ApplyLook(ContentFrame.CurrentPage.Resources);
  Classes := PageClasses;
  for I := 0 to High(Classes) do
    if ContentFrame.CurrentPage.ClassType = Classes[I] then
    begin
      Select(I, FStarted);
      Exit;
    end;
end;

procedure TMainWindow.Select(AIndex: Integer; AAnimate: Boolean);
var
  Buttons: TArray<TWinUIButton>;
  I: Integer;
begin
  FPage := AIndex;
  Buttons := NavButtons;
  for I := 0 to High(Buttons) do
    if I = AIndex then
      Buttons[I].Foreground := FOnAccentBrush
    else
      Buttons[I].Foreground := FNormalBrush;
  Buttons := DockButtons;
  for I := 0 to High(Buttons) do
    if I = AIndex then
      Buttons[I].Foreground := FOnAccentBrush
    else
      Buttons[I].Foreground := FNormalBrush;
  CrumbPage.Text := PageNames[AIndex];
  MovePills(AAnimate);
end;

procedure TMainWindow.MovePills(AAnimate: Boolean);
var
  Nav, Item: TWinUIButton;
  Time: Integer;
begin
  if FPage < 0 then
    Exit;
  if AAnimate and Motion then
    Time := 380
  else
    Time := 1;
  Nav := NavButtons[FPage];
  NavPanel.UpdateLayout;
  TWinUIMotion.SlideTo(Pill, 0, Nav.ActualOffset.Y, Time);
  if NavigationMode = 1 then
  begin
    Item := DockButtons[FPage];
    DockPanel.UpdateLayout;
    DockPill.Width := Item.ActualWidth;
    TWinUIMotion.SlideTo(DockPill, Item.ActualOffset.X, 0, Time);
  end;
end;

procedure TMainWindow.NavClick(Sender: TObject);
begin
  ShowPage(TagOf(Sender));
end;

procedure TMainWindow.LogoClick(Sender: TObject);
begin
  if SidebarCollapsed then
    SetFolded(False)
  else
    ShowPage(0);
end;

procedure TMainWindow.FoldClick(Sender: TObject);
begin
  SetFolded(not SidebarCollapsed);
  SaveSettings;
end;

// Folded, the sidebar shows only the icons, each with its name as a tooltip. The width
// eases between the two sizes. Folding, the labels go first so nothing wraps while the bar
// narrows. Opening, they come back once the bar is wide again.
procedure TMainWindow.SetFolded(AValue: Boolean; AAnimate: Boolean);
begin
  SidebarCollapsed := AValue;
  if AValue then
    FWidthTo := FoldedWidth
  else
    FWidthTo := OpenWidth;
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
  T := Min(1, FWidthClock.ElapsedMilliseconds / FoldTime);
  // Ease out (cubic): quick at the start, settling softly at the end
  Eased := 1 - Power(1 - T, 3);
  Sidebar.Width := FWidthFrom + (FWidthTo - FWidthFrom) * Eased;
  if T < 1 then
    Exit;
  FWidthTimer.Enabled := False;
  if not SidebarCollapsed then
    ShowSidebarParts(False);
end;

procedure TMainWindow.ShowSidebarParts(AFolded: Boolean);
var
  Buttons: TArray<TWinUIButton>;
  Part: TWinUIUIElement;
  I: Integer;
begin
  for Part in TArray<TWinUIUIElement>.Create(WorkspaceButton, FoldButton, HomeLabel, DashboardLabel, ConversationsLabel,
    ContactsLabel, CompaniesLabel, DealsLabel, CalendarLabel, ReportsLabel, SettingsLabel, UserText) do
    ShowIf(Part, not AFolded);
  // The section names give way to a little space, the counts to dots on the icons
  for Part in TArray<TWinUIUIElement>.Create(OverviewHeader, CrmHeader, SystemHeader) do
    Part.Opacity := Ord(not AFolded);
  ShowIf(ConversationsBadge, not AFolded and (Sales.UnreadCount > 0));
  ShowIf(DealsBadge, not AFolded and (Sales.Decisions.Count > 0));
  ShowIf(ConversationsDot, AFolded and (Sales.UnreadCount > 0));
  ShowIf(DealsDot, AFolded and (Sales.Decisions.Count > 0));
  if AFolded then
    BrandRow.HorizontalAlignment := TWinUIHorizontalAlignment.Center
  else
    BrandRow.HorizontalAlignment := TWinUIHorizontalAlignment.Stretch;
  Buttons := NavButtons;
  for I := 0 to High(Buttons) do
    if AFolded then
      SetTip(Buttons[I], PageNames[I])
    else
      SetTip(Buttons[I], '');
  if FStarted and Motion then
    TWinUIMotion.Enter(NavPanel, 0, 240, 0);
  MovePills(False);
end;

procedure TMainWindow.ShowNavigationMode;
begin
  ShowIf(Sidebar, NavigationMode = 0);
  ShowIf(DockBar, NavigationMode = 1);
  if NavigationMode = 1 then
    ContentFrame.Margin := RADWinUI.Framework.Thickness(0, 0, 0, 64)
  else
    ContentFrame.Margin := RADWinUI.Framework.Thickness(0);
  if FStarted and Motion then
  begin
    if NavigationMode = 1 then
      TWinUIMotion.Enter(DockBar, 40, 420, 30)
    else
      TWinUIMotion.Enter(Sidebar, 40, 380, 0);
  end;
  if FStarted then
    MovePills(False);
end;

procedure TMainWindow.Recount;
begin
  ConversationsCount.Text := IntToStr(Sales.UnreadCount);
  DealsCount.Text := IntToStr(Sales.Decisions.Count);
  ShowIf(ConversationsBadge, not SidebarCollapsed and (Sales.UnreadCount > 0));
  ShowIf(ConversationsDot, SidebarCollapsed and (Sales.UnreadCount > 0));
  BellCount.Text := '3';
end;

{ The theme }

procedure TMainWindow.GemClick(Sender: TObject);
begin
  PickGem(TagOf(Sender));
end;

procedure TMainWindow.PickGem(AIndex: Integer);
begin
  GemIndex := EnsureRange(AIndex, 0, High(Gems));
  SaveSettings;
  ApplyLookNow;
  // A soft flash of the new gem's glow
  if Motion then
  begin
    TWinUIMotion.Reveal(Atmosphere, 0, 700);
    TWinUIMotion.Pulse(LogoButton, 1.12);
  end;
end;

procedure TMainWindow.AppearanceClick(Sender: TObject);
begin
  ThemeMode := TagOf(Sender);
  FThemeOverride := -1;
  SaveSettings;
  ApplyTheme;
end;

// The sun and moon button: the other appearance of the one in effect
procedure TMainWindow.ModeClick(Sender: TObject);
begin
  if IsLight then
    ThemeMode := 1
  else
    ThemeMode := 2;
  FThemeOverride := -1;
  SaveSettings;
  ApplyTheme;
end;

procedure TMainWindow.NavigationModeClick(Sender: TObject);
begin
  PickNavigation(TagOf(Sender));
end;

procedure TMainWindow.PickNavigation(AMode: Integer);
begin
  NavigationMode := EnsureRange(AMode, 0, 1);
  SaveSettings;
  ShowNavigationMode;
  ShowThemeMenuState;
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

procedure TMainWindow.ApplyLookNow;
var
  Gem: TGem;
  I: Integer;
  Tiles: TArray<TWinUIButton>;
begin
  Gem := Gems[GemIndex];
  ApplyLook(Root.Resources);
  ApplyLook(Sidebar.Resources);
  ApplyLook(DockBar.Resources);
  if ContentFrame.CurrentPage <> nil then
    ApplyLook(ContentFrame.CurrentPage.Resources);
  if IsLight then
  begin
    FOnAccentBrush.Color := ThemeColour(Gem.OnLight);
    FNormalBrush.Color := ThemeColour($15161B, $C4);
    FRimBrush.Color := ThemeColour($15161B, $14);
  end
  else
  begin
    FOnAccentBrush.Color := ThemeColour(Gem.OnDark);
    FNormalBrush.Color := ThemeColour($FFFFFF, $B3);
    FRimBrush.Color := ThemeColour($FFFFFF, $14);
  end;
  FAccentBrush.Color := ThemeColour(AccentColor);
  for I := 0 to High(FSwatchBrushes) do
    FSwatchBrushes[I].Color := ThemeColour(SwatchColor(I));
  WorkspaceName.Text := Gem.Name;
  CrumbGem.Text := Gem.Name;
  if IsLight then
    ModeGlyph.Glyph := #$E708
  else
    ModeGlyph.Glyph := #$E706;
  // The gem in use carries a ring of its own colour in the theme menu
  Tiles := [Gem0, Gem1, Gem2, Gem3, Gem4, Gem5, Gem6, Gem7, Gem8, Gem9, Gem10];
  for I := 0 to High(Tiles) do
    if I = GemIndex then
      Tiles[I].BorderBrush := FAccentBrush
    else
      Tiles[I].BorderBrush := FRimBrush;
  ShowThemeMenuState;
  if FPage >= 0 then
    Select(FPage, False);
end;

procedure TMainWindow.ShowThemeMenuState;
begin
  SetChecked(ThemeSystem, ThemeMode = 0);
  SetChecked(ThemeDark, ThemeMode = 1);
  SetChecked(ThemeLight, ThemeMode = 2);
  SetChecked(NavModeSidebar, NavigationMode = 0);
  SetChecked(NavModeDock, NavigationMode = 1);
end;

procedure TMainWindow.AccentTick(Sender: TObject);
begin
  if ReadWindowsAccent and (GemIndex = High(Gems)) then
    ApplyLookNow;
end;

{ The room behind the panels }

procedure TMainWindow.StartAtmosphere;
begin
  // Slow and out of step: the eye never catches the loop
  TWinUIMotion.Drift(Orb1, 140, 90, 26000);
  TWinUIMotion.Drift(Orb2, -180, -110, 31000, 1200);
  TWinUIMotion.Drift(Orb3, -120, 70, 22000, 600);
end;

{ Actions }

procedure TMainWindow.NewDealClick(Sender: TObject);
begin
  ShowPage(5, 'new');
end;

{ Search: people, companies and pages }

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
  for I := 0 to High(PageNames) do
    if Pos(Text, LowerCase(PageNames[I])) > 0 then
      FSuggestions.Add(TSuggestion.Create(PageNames[I], 'Page', I));
  for I := 0 to Sales.Contacts.Count - 1 do
    if (FSuggestions.Count < 8) and (Pos(Text, LowerCase(Sales.Contacts[I].Name + ' ' + Sales.Contacts[I].Company)) > 0) then
      FSuggestions.Add(TSuggestion.Create(Sales.Contacts[I].Name, 'Contact at ' + Sales.Contacts[I].Company, 3));
  for I := 0 to Sales.Companies.Count - 1 do
    if (FSuggestions.Count < 8) and (Pos(Text, LowerCase(Sales.Companies[I].Name)) > 0) then
      FSuggestions.Add(TSuggestion.Create(Sales.Companies[I].Name, 'Company', 4));
end;

procedure TMainWindow.SearchSubmitted(Sender: TObject; E: TWinUIAutoSuggestBoxQuerySubmittedEventArgs);
var
  Text, Name: string;
  I: Integer;
begin
  Text := Trim(E.QueryText);
  if Text = '' then
    Exit;
  // The chosen line, or the first match for what was typed
  if (FSuggestions.Count > 0) then
  begin
    I := 0;
    while (I < FSuggestions.Count) and (FSuggestions[I].Text <> Text) do
      Inc(I);
    if I = FSuggestions.Count then
      I := 0;
    Name := FSuggestions[I].Text;
    case FSuggestions[I].Page of
      3, 4: ShowPage(FSuggestions[I].Page, 'search:' + Name);
    else
      ShowPage(FSuggestions[I].Page);
    end;
  end
  else
    ShowPage(3, 'search:' + Text);
  FSuggestions.Clear;
  SearchBox.Text := '';
end;

end.
