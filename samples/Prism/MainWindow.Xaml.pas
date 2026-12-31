unit MainWindow.Xaml;

{
  TMainWindowBase: base class of TMainWindow, generated from MainWindow.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change MainWindow.xaml or the published handlers of TMainWindow
  in MainWindow.pas; the build regenerates this unit.

  Fields      one per x:Name element, in XAML order
  Create      window settings, content, fields, event wiring
  Comments    name the XAML line each item comes from
}

interface

uses
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Pages,
  RADWinUI.Forms;

type
  // Published handlers of the descendant are found by name (MethodAddress)
  {$M+}
  TMainWindowBase = class(TWinUIWindow)
  protected
    Root: TWinUIGrid;                     // MainWindow.xaml(13) <Grid>
    BaseFill: TWinUIBorder;               // MainWindow.xaml(335) <Border>
    Atmosphere: TWinUIGrid;               // MainWindow.xaml(338) <Grid>
    Orb1: TWinUIEllipse;                  // MainWindow.xaml(339) <Ellipse>
    Orb2: TWinUIEllipse;                  // MainWindow.xaml(340) <Ellipse>
    Orb3: TWinUIEllipse;                  // MainWindow.xaml(341) <Ellipse>
    Shell: TWinUIGrid;                    // MainWindow.xaml(344) <Grid>
    Sidebar: TWinUIBorder;                // MainWindow.xaml(351) <Border>
    BrandRow: TWinUIGrid;                 // MainWindow.xaml(372) <Grid>
    LogoButton: TWinUIButton;             // MainWindow.xaml(378) <Button>
    WorkspaceButton: TWinUIButton;        // MainWindow.xaml(388) <Button>
    WorkspaceName: TWinUITextBlock;       // MainWindow.xaml(392) <TextBlock>
    Dot0: TWinUIEllipse;                  // MainWindow.xaml(400) <Ellipse>
    Dot1: TWinUIEllipse;                  // MainWindow.xaml(401) <Ellipse>
    Dot2: TWinUIEllipse;                  // MainWindow.xaml(402) <Ellipse>
    Dot3: TWinUIEllipse;                  // MainWindow.xaml(403) <Ellipse>
    Dot4: TWinUIEllipse;                  // MainWindow.xaml(404) <Ellipse>
    Dot5: TWinUIEllipse;                  // MainWindow.xaml(405) <Ellipse>
    Dot6: TWinUIEllipse;                  // MainWindow.xaml(406) <Ellipse>
    Dot7: TWinUIEllipse;                  // MainWindow.xaml(407) <Ellipse>
    Dot10: TWinUIEllipse;                 // MainWindow.xaml(410) <Ellipse>
    FoldButton: TWinUIButton;             // MainWindow.xaml(415) <Button>
    Pill: TWinUIBorder;                   // MainWindow.xaml(424) <Border>
    NavPanel: TWinUIStackPanel;           // MainWindow.xaml(427) <StackPanel>
    OverviewHeader: TWinUITextBlock;      // MainWindow.xaml(428) <TextBlock>
    NavHome: TWinUIButton;                // MainWindow.xaml(429) <Button>
    HomeLabel: TWinUITextBlock;           // MainWindow.xaml(430) <TextBlock>
    NavDashboard: TWinUIButton;           // MainWindow.xaml(432) <Button>
    DashboardLabel: TWinUITextBlock;      // MainWindow.xaml(433) <TextBlock>
    CrmHeader: TWinUITextBlock;           // MainWindow.xaml(435) <TextBlock>
    NavConversations: TWinUIButton;       // MainWindow.xaml(436) <Button>
    ConversationsLabel: TWinUITextBlock;  // MainWindow.xaml(439) <TextBlock>
    ConversationsBadge: TWinUIBorder;     // MainWindow.xaml(440) <Border>
    ConversationsCount: TWinUITextBlock;  // MainWindow.xaml(440) <TextBlock>
    ConversationsDot: TWinUIEllipse;      // MainWindow.xaml(441) <Ellipse>
    NavContacts: TWinUIButton;            // MainWindow.xaml(444) <Button>
    ContactsLabel: TWinUITextBlock;       // MainWindow.xaml(445) <TextBlock>
    NavCompanies: TWinUIButton;           // MainWindow.xaml(447) <Button>
    CompaniesLabel: TWinUITextBlock;      // MainWindow.xaml(448) <TextBlock>
    NavDeals: TWinUIButton;               // MainWindow.xaml(450) <Button>
    DealsLabel: TWinUITextBlock;          // MainWindow.xaml(453) <TextBlock>
    DealsBadge: TWinUIBorder;             // MainWindow.xaml(454) <Border>
    DealsCount: TWinUITextBlock;          // MainWindow.xaml(454) <TextBlock>
    DealsDot: TWinUIEllipse;              // MainWindow.xaml(455) <Ellipse>
    NavCalendar: TWinUIButton;            // MainWindow.xaml(458) <Button>
    CalendarLabel: TWinUITextBlock;       // MainWindow.xaml(459) <TextBlock>
    NavReports: TWinUIButton;             // MainWindow.xaml(461) <Button>
    ReportsLabel: TWinUITextBlock;        // MainWindow.xaml(462) <TextBlock>
    SystemHeader: TWinUITextBlock;        // MainWindow.xaml(464) <TextBlock>
    NavSettings: TWinUIButton;            // MainWindow.xaml(465) <Button>
    SettingsLabel: TWinUITextBlock;       // MainWindow.xaml(466) <TextBlock>
    UserCard: TWinUIBorder;               // MainWindow.xaml(473) <Border>
    UserText: TWinUIStackPanel;           // MainWindow.xaml(482) <StackPanel>
    Main: TWinUIGrid;                     // MainWindow.xaml(492) <Grid>
    TopBar: TWinUIBorder;                 // MainWindow.xaml(498) <Border>
    CrumbGem: TWinUITextBlock;            // MainWindow.xaml(507) <TextBlock>
    CrumbPage: TWinUITextBlock;           // MainWindow.xaml(509) <TextBlock>
    DragRegion: TWinUIBorder;             // MainWindow.xaml(512) <Border>
    SearchBox: TWinUIAutoSuggestBox;      // MainWindow.xaml(513) <AutoSuggestBox>
    NewButton: TWinUIButton;              // MainWindow.xaml(527) <Button>
    ThemeButton: TWinUIButton;            // MainWindow.xaml(532) <Button>
    ThemeFlyout: TWinUIFlyout;            // MainWindow.xaml(538) <Flyout>
    GemGrid: TWinUIGrid;                  // MainWindow.xaml(541) <Grid>
    Gem0: TWinUIButton;                   // MainWindow.xaml(554) <Button>
    Swatch0: TWinUIEllipse;               // MainWindow.xaml(554) <Ellipse>
    Gem1: TWinUIButton;                   // MainWindow.xaml(555) <Button>
    Swatch1: TWinUIEllipse;               // MainWindow.xaml(555) <Ellipse>
    Gem2: TWinUIButton;                   // MainWindow.xaml(556) <Button>
    Swatch2: TWinUIEllipse;               // MainWindow.xaml(556) <Ellipse>
    Gem3: TWinUIButton;                   // MainWindow.xaml(557) <Button>
    Swatch3: TWinUIEllipse;               // MainWindow.xaml(557) <Ellipse>
    Gem4: TWinUIButton;                   // MainWindow.xaml(558) <Button>
    Swatch4: TWinUIEllipse;               // MainWindow.xaml(558) <Ellipse>
    Gem5: TWinUIButton;                   // MainWindow.xaml(559) <Button>
    Swatch5: TWinUIEllipse;               // MainWindow.xaml(559) <Ellipse>
    Gem6: TWinUIButton;                   // MainWindow.xaml(560) <Button>
    Swatch6: TWinUIEllipse;               // MainWindow.xaml(560) <Ellipse>
    Gem7: TWinUIButton;                   // MainWindow.xaml(561) <Button>
    Swatch7: TWinUIEllipse;               // MainWindow.xaml(561) <Ellipse>
    Gem8: TWinUIButton;                   // MainWindow.xaml(562) <Button>
    Gem9: TWinUIButton;                   // MainWindow.xaml(563) <Button>
    Gem10: TWinUIButton;                  // MainWindow.xaml(564) <Button>
    Swatch10: TWinUIEllipse;              // MainWindow.xaml(564) <Ellipse>
    ThemeSystem: TWinUIToggleButton;      // MainWindow.xaml(569) <ToggleButton>
    ThemeDark: TWinUIToggleButton;        // MainWindow.xaml(570) <ToggleButton>
    ThemeLight: TWinUIToggleButton;       // MainWindow.xaml(571) <ToggleButton>
    NavModeSidebar: TWinUIToggleButton;   // MainWindow.xaml(577) <ToggleButton>
    NavModeDock: TWinUIToggleButton;      // MainWindow.xaml(578) <ToggleButton>
    ModeButton: TWinUIButton;             // MainWindow.xaml(585) <Button>
    ModeGlyph: TWinUIFontIcon;            // MainWindow.xaml(586) <FontIcon>
    BellButton: TWinUIButton;             // MainWindow.xaml(588) <Button>
    BellCount: TWinUITextBlock;           // MainWindow.xaml(592) <TextBlock>
    ContentFrame: TWinUIPageFrame;        // MainWindow.xaml(622) <Frame>
    DockBar: TWinUIBorder;                // MainWindow.xaml(625) <Border>
    DockPill: TWinUIBorder;               // MainWindow.xaml(641) <Border>
    DockPanel: TWinUIStackPanel;          // MainWindow.xaml(642) <StackPanel>
    DockHome: TWinUIButton;               // MainWindow.xaml(643) <Button>
    DockDashboard: TWinUIButton;          // MainWindow.xaml(644) <Button>
    DockConversations: TWinUIButton;      // MainWindow.xaml(645) <Button>
    DockContacts: TWinUIButton;           // MainWindow.xaml(646) <Button>
    DockCompanies: TWinUIButton;          // MainWindow.xaml(647) <Button>
    DockDeals: TWinUIButton;              // MainWindow.xaml(648) <Button>
    DockCalendar: TWinUIButton;           // MainWindow.xaml(649) <Button>
    DockReports: TWinUIButton;            // MainWindow.xaml(650) <Button>
    DockSettings: TWinUIButton;           // MainWindow.xaml(651) <Button>
    procedure WireXaml;
    {$IFDEF DEBUG}
    procedure ReloadXaml(const AXaml: string);
    {$ENDIF}
  public
    constructor Create; override;
  end;
  {$M-}

implementation

{$IFDEF DEBUG}
uses
  RADWinUI.HotReload;
{$ENDIF}

const
  // MainWindow.xaml(13): the content element; event attributes became the
  // wiring below, x:DataType and RADWinUI attributes are removed
  ContentXaml =
    '<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" x:Name="Root">' + sLineBreak +
    '    <Grid.Resources>' + sLineBreak +
    '      <ResourceDictionary>' + sLineBreak +
    '        ' + sLineBreak +
    '        <SolidColorBrush x:Key="BaseBrush" Color="#080B26" />' + sLineBreak +
    '        <SolidColorBrush x:Key="PanelBrush" Color="#E6141842" />' + sLineBreak +
    '        <SolidColorBrush x:Key="CardBrush" Color="#D91A1F55" />' + sLineBreak +
    '        <SolidColorBrush x:Key="FieldBrush" Color="#B3232A6A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="PopupBrush" Color="#F7141842" />' + sLineBreak +
    '        <SolidColorBrush x:Key="RimBrush" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="LineBrush" Color="#0FFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextBrush" Color="#F2FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="MutedBrush" Color="#A6FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="FaintBrush" Color="#6BFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink08" Color="#08FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink0D" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink14" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink1F" Color="#1FFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink33" Color="#33FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink80" Color="#80FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InkCC" Color="#CCFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Accent" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentSoft" Color="#334F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentFaint" Color="#1A4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentText" Color="#7B84F8" />' + sLineBreak +
    '        <SolidColorBrush x:Key="OnAccent" Color="#FFFFFF" />' + sLineBreak +
    '        <LinearGradientBrush x:Key="AccentGradient" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '          <GradientStop Color="#8F98FF" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#4F5BF5" Offset="0.55" />' + sLineBreak +
    '          <GradientStop Color="#2A33B8" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        ' + sLineBreak +
    '        <LinearGradientBrush x:Key="FunnelBrush" StartPoint="0,0" EndPoint="1,0">' + sLineBreak +
    '          <GradientStop Color="#8C4F5BF5" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#664F5BF5" Offset="0.55" />' + sLineBreak +
    '          <GradientStop Color="#F24F5BF5" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <LinearGradientBrush x:Key="BarBrush" StartPoint="0,0" EndPoint="1,0">' + sLineBreak +
    '          <GradientStop Color="#8F98FF" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#4F5BF5" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <SolidColorBrush x:Key="GoodBrush" Color="#4ADE9A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="GoodSoftBrush" Color="#244ADE9A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="WarmBrush" Color="#F5B84A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="WarmSoftBrush" Color="#24F5B84A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="HotBrush" Color="#FF6B7D" />' + sLineBreak +
    '        <SolidColorBrush x:Key="HotSoftBrush" Color="#24FF6B7D" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ColdBrush" Color="#7CB2FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ColdSoftBrush" Color="#247CB2FF" />' + sLineBreak +
    '        ' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBackground" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBackgroundPointerOver" Color="#8F98FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBackgroundPressed" Color="#2A33B8" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonForeground" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonForegroundPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonForegroundPressed" Color="#E6FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBorderBrush" Color="Transparent" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBorderBrushPointerOver" Color="Transparent" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBorderBrushPressed" Color="Transparent" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBackground" Color="#B3232A6A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBackgroundPointerOver" Color="#1FFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBackgroundPressed" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBorderBrush" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBorderBrushPointerOver" Color="#26FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBorderBrushPressed" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonForeground" Color="#E6FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonForegroundPointerOver" Color="#FFFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonForegroundPressed" Color="#B3FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackground" Color="#00232A6A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundPointerOver" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBorderBrush" Color="#00FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonForeground" Color="#B3FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundChecked" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPointerOver" Color="#8F98FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPressed" Color="#2A33B8" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonForegroundChecked" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonForegroundCheckedPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonForegroundCheckedPressed" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBorderBrushChecked" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBorderBrushCheckedPointerOver" Color="#8F98FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchFillOn" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchFillOnPointerOver" Color="#8F98FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchFillOnPressed" Color="#2A33B8" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchKnobFillOn" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchKnobFillOnPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchKnobFillOnPressed" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderTrackValueFill" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderTrackValueFillPointerOver" Color="#8F98FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderTrackValueFillPressed" Color="#2A33B8" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderThumbBackground" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderThumbBackgroundPointerOver" Color="#8F98FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundPointerOver" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundSelected" Color="#294F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPointerOver" Color="#334F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPressed" Color="#1F4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemSelectionIndicatorBrush" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ProgressBarForeground" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="CheckBoxCheckBackgroundFillChecked" Color="#4F5BF5" />' + sLineBreak +
    '        <SolidColorBrush x:Key="CheckBoxCheckBackgroundFillCheckedPointerOver" Color="#8F98FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="CheckBoxCheckGlyphForegroundChecked" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBackground" Color="#B3232A6A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBackgroundPointerOver" Color="#CC232A6A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBackgroundFocused" Color="#FF1A1F55" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBorderBrush" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBorderBrushPointerOver" Color="#26FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlForeground" Color="#F2FFFFFF" />' + sLineBreak +
    '        ' + sLineBreak +
    '        <Style x:Key="Card" TargetType="Border">' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource CardBrush}" />' + sLineBreak +
    '          <Setter Property="BorderBrush" Value="{StaticResource RimBrush}" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="18" />' + sLineBreak +
    '          <Setter Property="Padding" Value="20,18" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Field" TargetType="Border">' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource FieldBrush}" />' + sLineBreak +
    '          <Setter Property="BorderBrush" Value="{StaticResource RimBrush}" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '          <Setter Property="Padding" Value="12,10" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="PageTitle" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="30" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Headline" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="24" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="CardTitle" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="15" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Label" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="13" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource MutedBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Caption" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource FaintBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Overline" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="10.5" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="CharacterSpacing" Value="110" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource FaintBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Value" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="28" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Big" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="40" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Avatar" TargetType="Border">' + sLineBreak +
    '          <Setter Property="Width" Value="32" />' + sLineBreak +
    '          <Setter Property="Height" Value="32" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource AccentSoft}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="AvatarText" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource AccentText}" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Pill" TargetType="Border">' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="10" />' + sLineBreak +
    '          <Setter Property="Padding" Value="8,2" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Left" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="PillText" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Chip" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Padding" Value="14,7" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '          <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Primary" TargetType="Button" BasedOn="{StaticResource AccentButtonStyle}">' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '          <Setter Property="Padding" Value="16,9" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Ghost" TargetType="Button">' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '          <Setter Property="Padding" Value="14,8" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Square" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Width" Value="36" />' + sLineBreak +
    '          <Setter Property="Height" Value="36" />' + sLineBreak +
    '          <Setter Property="Padding" Value="0" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="11" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Segment" TargetType="ToggleButton">' + sLineBreak +
    '          <Setter Property="Padding" Value="14,6" />' + sLineBreak +
    '          <Setter Property="MinHeight" Value="30" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="9" />' + sLineBreak +
    '          <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <RadialGradientBrush x:Key="Glow1" Center="0.5,0.5" RadiusX="0.5" RadiusY="0.5">' + sLineBreak +
    '          <GradientStop Color="#664F5BF5" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#1F4F5BF5" Offset="0.55" />' + sLineBreak +
    '          <GradientStop Color="#004F5BF5" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '        <RadialGradientBrush x:Key="Glow2" Center="0.5,0.5" RadiusX="0.5" RadiusY="0.5">' + sLineBreak +
    '          <GradientStop Color="#478F98FF" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#148F98FF" Offset="0.55" />' + sLineBreak +
    '          <GradientStop Color="#008F98FF" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '        <RadialGradientBrush x:Key="Glow3" Center="0.5,0.5" RadiusX="0.5" RadiusY="0.5">' + sLineBreak +
    '          <GradientStop Color="#802A33B8" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#262A33B8" Offset="0.55" />' + sLineBreak +
    '          <GradientStop Color="#002A33B8" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '        ' + sLineBreak +
    '        <LinearGradientBrush x:Key="OrbBrush" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '          <GradientStop Color="#4F5BF5" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#9A6BFF" Offset="0.2" />' + sLineBreak +
    '          <GradientStop Color="#F0438C" Offset="0.4" />' + sLineBreak +
    '          <GradientStop Color="#FF7A2E" Offset="0.55" />' + sLineBreak +
    '          <GradientStop Color="#C8F135" Offset="0.72" />' + sLineBreak +
    '          <GradientStop Color="#2BD47A" Offset="0.86" />' + sLineBreak +
    '          <GradientStop Color="#4FCBF5" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <LinearGradientBrush x:Key="GoldBrush" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '          <GradientStop Color="#F3D9A4" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#C99A5B" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <SolidColorBrush x:Key="NavForeground" Color="#B3FFFFFF" />' + sLineBreak +
    '        <Style x:Key="NavItem" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Height" Value="38" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Stretch" />' + sLineBreak +
    '          <Setter Property="HorizontalContentAlignment" Value="Stretch" />' + sLineBreak +
    '          <Setter Property="VerticalContentAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="Padding" Value="12,0,10,0" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="11" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '          <Setter Property="Background" Value="Transparent" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="NavIcon" TargetType="FontIcon">' + sLineBreak +
    '          <Setter Property="FontSize" Value="15" />' + sLineBreak +
    '          <Setter Property="Width" Value="20" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Left" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="NavText" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="13.5" />' + sLineBreak +
    '          <Setter Property="Margin" Value="32,0,0,0" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="TextTrimming" Value="CharacterEllipsis" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="NavBadge" TargetType="Border">' + sLineBreak +
    '          <Setter Property="MinWidth" Value="18" />' + sLineBreak +
    '          <Setter Property="Height" Value="18" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="9" />' + sLineBreak +
    '          <Setter Property="Padding" Value="5,0" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Right" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource Accent}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="NavSection" TargetType="TextBlock" BasedOn="{StaticResource Overline}">' + sLineBreak +
    '          <Setter Property="Margin" Value="12,12,0,4" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="DockItem" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Height" Value="38" />' + sLineBreak +
    '          <Setter Property="Padding" Value="12,0" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="19" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '          <Setter Property="Background" Value="Transparent" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="GemTile" TargetType="Button">' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Stretch" />' + sLineBreak +
    '          <Setter Property="HorizontalContentAlignment" Value="Left" />' + sLineBreak +
    '          <Setter Property="Padding" Value="10,8" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="GemRow" TargetType="Button">' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Stretch" />' + sLineBreak +
    '          <Setter Property="HorizontalContentAlignment" Value="Left" />' + sLineBreak +
    '          <Setter Property="Padding" Value="10,6" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="9" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '          <Setter Property="Background" Value="Transparent" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Swatch" TargetType="Ellipse">' + sLineBreak +
    '          <Setter Property="Width" Value="18" />' + sLineBreak +
    '          <Setter Property="Height" Value="18" />' + sLineBreak +
    '          <Setter Property="StrokeThickness" Value="2" />' + sLineBreak +
    '          <Setter Property="Stroke" Value="{StaticResource Ink1F}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="GemName" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="13" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="GemNote" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource FaintBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="MenuPresenter" TargetType="FlyoutPresenter">' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource PopupBrush}" />' + sLineBreak +
    '          <Setter Property="BorderBrush" Value="{StaticResource RimBrush}" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '          <Setter Property="Padding" Value="14" />' + sLineBreak +
    '          <Setter Property="MaxWidth" Value="560" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '      </ResourceDictionary>' + sLineBreak +
    '    </Grid.Resources>' + sLineBreak +
    '    ' + sLineBreak +
    '    <Border x:Name="BaseFill" Grid.RowSpan="9" Grid.ColumnSpan="9" Background="{StaticResource BaseBrush}" />' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Grid x:Name="Atmosphere" IsHitTestVisible="False">' + sLineBreak +
    '      <Ellipse x:Name="Orb1" Width="1100" Height="900" HorizontalAlignment="Left" VerticalAlignment="Top" Margin="-460,-420,0,0" Fill="{StaticResource Glow1}" />' + sLineBreak +
    '      <Ellipse x:Name="Orb2" Width="900" Height="760" HorizontalAlignment="Right" VerticalAlignment="Bottom" Margin="0,0,-320,-340" Fill="{StaticResource Glow3}" />' + sLineBreak +
    '      <Ellipse x:Name="Orb3" Width="720" Height="520" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="0,-260,120,0" Fill="{StaticResource Glow2}" />' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid x:Name="Shell" Padding="12,12,12,12" ColumnSpacing="12">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="Sidebar" Width="236" CornerRadius="20" Padding="10,12,10,10" Background="{StaticResource PanelBrush}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1">' + sLineBreak +
    '        <Border.Resources>' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBackground" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBackgroundPointerOver" Color="#0FFFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBackgroundPressed" Color="#08FFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBorderBrush" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBorderBrushPointerOver" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBorderBrushPressed" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonForeground" Color="#B3FFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonForegroundPointerOver" Color="#F2FFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonForegroundPressed" Color="#99FFFFFF" />' + sLineBreak +
    '        </Border.Resources>' + sLineBreak +
    '        <Grid RowSpacing="6">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="*" />' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <Grid x:Name="BrandRow" Height="48" ColumnSpacing="8">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Button x:Name="LogoButton" Padding="0" CornerRadius="12" AutomationProperties.Name="Prism" ToolTipService.ToolTip="Prism">' + sLineBreak +
    '              <Border Width="38" Height="38" CornerRadius="12" Background="{StaticResource Accent}">' + sLineBreak +
    '                <Grid Width="22" Height="20">' + sLineBreak +
    '                  <Polygon Points="5,1 17,1 22,7 11,19 0,7" Fill="{StaticResource OnAccent}" />' + sLineBreak +
    '                  <Polygon Points="5,1 8,7 11,1" Fill="{StaticResource Accent}" Opacity="0.25" />' + sLineBreak +
    '                  <Polygon Points="11,1 14,7 17,1" Fill="{StaticResource Accent}" Opacity="0.25" />' + sLineBreak +
    '                  <Polygon Points="0,7 22,7 11,19" Fill="{StaticResource Accent}" Opacity="0.18" />' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '            <Button x:Name="WorkspaceButton" Grid.Column="1" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="6,2" CornerRadius="10" AutomationProperties.Name="Workspace theme"' +
    '>' + sLineBreak +
    '              <StackPanel>' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                  <TextBlock x:Name="WorkspaceName" Text="Sapphire" FontSize="14" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <FontIcon Glyph="" FontSize="9" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <TextBlock Text="Pro plan" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <Button.Flyout>' + sLineBreak +
    '                <Flyout Placement="BottomEdgeAlignedLeft" FlyoutPresenterStyle="{StaticResource MenuPresenter}">' + sLineBreak +
    '                  <StackPanel Width="236" Spacing="1">' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="0" x:Name="_rw1"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot0" Width="10" Height="10" Fill="#4F5BF5" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Sapphire" FontWeight="SemiBold" /><Run Text=" - Deep blue" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPanel>' +
    '</Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="1" x:Name="_rw2"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot1" Width="10" Height="10" Fill="#2BD47A" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Emerald" FontWeight="SemiBold" /><Run Text=" - Vivid green" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPanel' +
    '></Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="2" x:Name="_rw3"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot2" Width="10" Height="10" Fill="#F0438C" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Rubellite" FontWeight="SemiBold" /><Run Text=" - Intense pink" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPa' +
    'nel></Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="3" x:Name="_rw4"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot3" Width="10" Height="10" Fill="#FF7A2E" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Topaz" FontWeight="SemiBold" /><Run Text=" - Imperial orange" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPan' +
    'el></Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="4" x:Name="_rw5"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot4" Width="10" Height="10" Fill="#9A6BFF" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Amethyst" FontWeight="SemiBold" /><Run Text=" - Violet" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPanel></B' +
    'utton>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="5" x:Name="_rw6"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot5" Width="10" Height="10" Fill="#4FCBF5" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Aquamarine" FontWeight="SemiBold" /><Run Text=" - Light blue" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPan' +
    'el></Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="6" x:Name="_rw7"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot6" Width="10" Height="10" Fill="#C8F135" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Peridot" FontWeight="SemiBold" /><Run Text=" - Lime green" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPanel>' +
    '</Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="7" x:Name="_rw8"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot7" Width="10" Height="10" Fill="#2CC2B4" /><Text' +
    'Block FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Tourmaline" FontWeight="SemiBold" /><Run Text=" - Teal" Foreground="{StaticResource FaintBrush}" /></TextBlock></StackPanel></B' +
    'utton>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="8" x:Name="_rw9"><StackPanel Orientation="Horizontal" Spacing="10"><Grid Width="10" Height="10"><Ellipse Fill="#F2EDE1" /><Rectangle Wi' +
    'dth="5" HorizontalAlignment="Left" Fill="#1C1C1F" /></Grid><TextBlock FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Onyx" FontWeight="SemiBold" /><Run Text=" - Black and ivory" Fo' +
    'reground="{StaticResource FaintBrush}" /></TextBlock></StackPanel></Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="9" x:Name="_rw10"><StackPanel Orientation="Horizontal" Spacing="10"><Grid Width="10" Height="10"><Ellipse Fill="#FFFFFF" Stroke="#40000' +
    '000" StrokeThickness="1" /></Grid><TextBlock FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Diamond" FontWeight="SemiBold" /><Run Text=" - White and sparkle" Foreground="{StaticRes' +
    'ource FaintBrush}" /></TextBlock></StackPanel></Button>' + sLineBreak +
    '                    <Button Style="{StaticResource GemRow}" Tag="10" x:Name="_rw11"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Dot10" Width="10" Height="10" Fill="#0078D4" /><T' +
    'extBlock FontSize="12.5" Foreground="{StaticResource TextBrush}"><Run Text="Windows accent" FontWeight="SemiBold" /><Run Text=" - Your accent" Foreground="{StaticResource FaintBrush}" /></TextBlock></' +
    'StackPanel></Button>' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </Flyout>' + sLineBreak +
    '              </Button.Flyout>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '            <Button x:Name="FoldButton" Grid.Column="2" Width="30" Height="30" Padding="0" CornerRadius="9" AutomationProperties.Name="Fold the sidebar" ToolTipService.ToolTip="Fold the sidebar">' + sLineBreak +
    '              <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Hidden" HorizontalScrollMode="Disabled">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <Border x:Name="Pill" Height="38" VerticalAlignment="Top" CornerRadius="11" Background="{StaticResource Accent}">' + sLineBreak +
    '                <Border.Shadow><ThemeShadow /></Border.Shadow>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <StackPanel x:Name="NavPanel" Spacing="2">' + sLineBreak +
    '                <TextBlock x:Name="OverviewHeader" Text="OVERVIEW" Style="{StaticResource NavSection}" />' + sLineBreak +
    '                <Button x:Name="NavHome" Style="{StaticResource NavItem}" Tag="0" AutomationProperties.Name="Home">' + sLineBreak +
    '                  <Grid><FontIcon Glyph="" Style="{StaticResource NavIcon}" /><TextBlock x:Name="HomeLabel" Text="Home" Style="{StaticResource NavText}" /></Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavDashboard" Style="{StaticResource NavItem}" Tag="1" AutomationProperties.Name="Dashboard">' + sLineBreak +
    '                  <Grid><FontIcon Glyph="" Style="{StaticResource NavIcon}" /><TextBlock x:Name="DashboardLabel" Text="Dashboard" Style="{StaticResource NavText}" /></Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <TextBlock x:Name="CrmHeader" Text="CRM" Style="{StaticResource NavSection}" />' + sLineBreak +
    '                <Button x:Name="NavConversations" Style="{StaticResource NavItem}" Tag="2" AutomationProperties.Name="Conversations">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="ConversationsLabel" Text="Conversations" Style="{StaticResource NavText}" />' + sLineBreak +
    '                    <Border x:Name="ConversationsBadge" Style="{StaticResource NavBadge}"><TextBlock x:Name="ConversationsCount" Text="5" FontSize="10.5" FontWeight="SemiBold" Foreground="{StaticResou' +
    'rce OnAccent}" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '                    <Ellipse x:Name="ConversationsDot" Width="7" Height="7" Fill="{StaticResource Accent}" HorizontalAlignment="Left" VerticalAlignment="Top" Margin="14,-2,0,0" Visibility="Collapsed" ' +
    '/>' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavContacts" Style="{StaticResource NavItem}" Tag="3" AutomationProperties.Name="Contacts">' + sLineBreak +
    '                  <Grid><FontIcon Glyph="" Style="{StaticResource NavIcon}" /><TextBlock x:Name="ContactsLabel" Text="Contacts" Style="{StaticResource NavText}" /></Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavCompanies" Style="{StaticResource NavItem}" Tag="4" AutomationProperties.Name="Companies">' + sLineBreak +
    '                  <Grid><FontIcon Glyph="" Style="{StaticResource NavIcon}" /><TextBlock x:Name="CompaniesLabel" Text="Companies" Style="{StaticResource NavText}" /></Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavDeals" Style="{StaticResource NavItem}" Tag="5" AutomationProperties.Name="Deals">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="DealsLabel" Text="Deals" Style="{StaticResource NavText}" />' + sLineBreak +
    '                    <Border x:Name="DealsBadge" Style="{StaticResource NavBadge}"><TextBlock x:Name="DealsCount" Text="4" FontSize="10.5" FontWeight="SemiBold" Foreground="{StaticResource OnAccent}" H' +
    'orizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '                    <Ellipse x:Name="DealsDot" Width="7" Height="7" Fill="{StaticResource Accent}" HorizontalAlignment="Left" VerticalAlignment="Top" Margin="14,-2,0,0" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavCalendar" Style="{StaticResource NavItem}" Tag="6" AutomationProperties.Name="Calendar">' + sLineBreak +
    '                  <Grid><FontIcon Glyph="" Style="{StaticResource NavIcon}" /><TextBlock x:Name="CalendarLabel" Text="Calendar" Style="{StaticResource NavText}" /></Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavReports" Style="{StaticResource NavItem}" Tag="7" AutomationProperties.Name="Reports">' + sLineBreak +
    '                  <Grid><FontIcon Glyph="" Style="{StaticResource NavIcon}" /><TextBlock x:Name="ReportsLabel" Text="Reports" Style="{StaticResource NavText}" /></Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <TextBlock x:Name="SystemHeader" Text="SYSTEM" Style="{StaticResource NavSection}" />' + sLineBreak +
    '                <Button x:Name="NavSettings" Style="{StaticResource NavItem}" Tag="8" AutomationProperties.Name="Settings">' + sLineBreak +
    '                  <Grid><FontIcon Glyph="" Style="{StaticResource NavIcon}" /><TextBlock x:Name="SettingsLabel" Text="Settings" Style="{StaticResource NavText}" /></Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </ScrollViewer>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <Border x:Name="UserCard" Grid.Row="2" CornerRadius="14" Padding="8" Background="{StaticResource Ink08}">' + sLineBreak +
    '            <Grid ColumnSpacing="10">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border Width="34" Height="34" CornerRadius="17" Background="{StaticResource GoldBrush}">' + sLineBreak +
    '                <TextBlock Text="ND" FontSize="11" FontWeight="SemiBold" Foreground="#3A2A12" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <StackPanel x:Name="UserText" Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Nora Duarte" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="Head of sales" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Grid x:Name="Main" Grid.Column="1" RowSpacing="12">' + sLineBreak +
    '        <Grid.RowDefinitions>' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="*" />' + sLineBreak +
    '        </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '        <Border x:Name="TopBar" Height="60" CornerRadius="18" Padding="16,0,10,0" Background="{StaticResource PanelBrush}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1">' + sLineBreak +
    '          <Grid ColumnSpacing="10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="8" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock x:Name="CrumbGem" Text="Sapphire" FontSize="13" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <FontIcon Glyph="" FontSize="9" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="CrumbPage" Text="Home" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            ' + sLineBreak +
    '            <Border x:Name="DragRegion" Grid.Column="1" Background="Transparent" />' + sLineBreak +
    '            <AutoSuggestBox x:Name="SearchBox" Grid.Column="1" MaxWidth="460" HorizontalAlignment="Stretch" VerticalAlignment="Center" Margin="24,0" PlaceholderText="Search contacts, companies, pages.' +
    '.." QueryIcon="Find" CornerRadius="12" AutomationProperties.Name="Search contacts, companies and pages">' + sLineBreak +
    '              <AutoSuggestBox.ItemTemplate>' + sLineBreak +
    '                <DataTemplate>' + sLineBreak +
    '                  <StackPanel Padding="0,4">' + sLineBreak +
    '                    <TextBlock Text="{Binding Text}" FontWeight="SemiBold" />' + sLineBreak +
    '                    <TextBlock Text="{Binding Kind}" FontSize="12" Opacity="0.6" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </DataTemplate>' + sLineBreak +
    '              </AutoSuggestBox.ItemTemplate>' + sLineBreak +
    '            </AutoSuggestBox>' + sLineBreak +
    '            <StackPanel Grid.Column="2" Orientation="Horizontal" Spacing="8" VerticalAlignment="Center">' + sLineBreak +
    '              <Button x:Name="NewButton" Style="{StaticResource Square}" Background="{StaticResource Accent}" AutomationProperties.Name="New deal" ToolTipService.ToolTip="New deal">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="14" Foreground="{StaticResource OnAccent}" />' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              ' + sLineBreak +
    '              <Button x:Name="ThemeButton" Style="{StaticResource Square}" AutomationProperties.Name="Workspace theme" ToolTipService.ToolTip="Workspace theme">' + sLineBreak +
    '                <Grid Width="20" Height="20">' + sLineBreak +
    '                  <Ellipse Fill="{StaticResource OrbBrush}" />' + sLineBreak +
    '                  <Ellipse Width="8" Height="8" Fill="{StaticResource CardBrush}" />' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <Button.Flyout>' + sLineBreak +
    '                  <Flyout x:Name="ThemeFlyout" Placement="BottomEdgeAlignedRight" FlyoutPresenterStyle="{StaticResource MenuPresenter}">' + sLineBreak +
    '                    <StackPanel Width="400" Spacing="8">' + sLineBreak +
    '                      <TextBlock Text="WORKSPACE THEME" Style="{StaticResource Overline}" />' + sLineBreak +
    '                      <Grid x:Name="GemGrid" ColumnSpacing="8" RowSpacing="8">' + sLineBreak +
    '                        <Grid.ColumnDefinitions>' + sLineBreak +
    '                          <ColumnDefinition Width="*" />' + sLineBreak +
    '                          <ColumnDefinition Width="*" />' + sLineBreak +
    '                        </Grid.ColumnDefinitions>' + sLineBreak +
    '                        <Grid.RowDefinitions>' + sLineBreak +
    '                          <RowDefinition Height="Auto" />' + sLineBreak +
    '                          <RowDefinition Height="Auto" />' + sLineBreak +
    '                          <RowDefinition Height="Auto" />' + sLineBreak +
    '                          <RowDefinition Height="Auto" />' + sLineBreak +
    '                          <RowDefinition Height="Auto" />' + sLineBreak +
    '                          <RowDefinition Height="Auto" />' + sLineBreak +
    '                        </Grid.RowDefinitions>' + sLineBreak +
    '                        <Button x:Name="Gem0" Style="{StaticResource GemTile}" Tag="0" Grid.Row="0" Grid.Column="0"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch0" Style="{' +
    'StaticResource Swatch}" Fill="#4F5BF5" /><StackPanel><TextBlock Text="Sapphire" Style="{StaticResource GemName}" /><TextBlock Text="Deep blue" Style="{StaticResource GemNote}" /></StackPanel></StackPa' +
    'nel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem1" Style="{StaticResource GemTile}" Tag="1" Grid.Row="0" Grid.Column="1"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch1" Style="{' +
    'StaticResource Swatch}" Fill="#2BD47A" /><StackPanel><TextBlock Text="Emerald" Style="{StaticResource GemName}" /><TextBlock Text="Vivid green" Style="{StaticResource GemNote}" /></StackPanel></StackP' +
    'anel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem2" Style="{StaticResource GemTile}" Tag="2" Grid.Row="1" Grid.Column="0"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch2" Style="{' +
    'StaticResource Swatch}" Fill="#F0438C" /><StackPanel><TextBlock Text="Rubellite" Style="{StaticResource GemName}" /><TextBlock Text="Intense pink" Style="{StaticResource GemNote}" /></StackPanel></Sta' +
    'ckPanel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem3" Style="{StaticResource GemTile}" Tag="3" Grid.Row="1" Grid.Column="1"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch3" Style="{' +
    'StaticResource Swatch}" Fill="#FF7A2E" /><StackPanel><TextBlock Text="Topaz" Style="{StaticResource GemName}" /><TextBlock Text="Imperial orange" Style="{StaticResource GemNote}" /></StackPanel></Stac' +
    'kPanel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem4" Style="{StaticResource GemTile}" Tag="4" Grid.Row="2" Grid.Column="0"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch4" Style="{' +
    'StaticResource Swatch}" Fill="#9A6BFF" /><StackPanel><TextBlock Text="Amethyst" Style="{StaticResource GemName}" /><TextBlock Text="Violet" Style="{StaticResource GemNote}" /></StackPanel></StackPanel' +
    '></Button>' + sLineBreak +
    '                        <Button x:Name="Gem5" Style="{StaticResource GemTile}" Tag="5" Grid.Row="2" Grid.Column="1"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch5" Style="{' +
    'StaticResource Swatch}" Fill="#4FCBF5" /><StackPanel><TextBlock Text="Aquamarine" Style="{StaticResource GemName}" /><TextBlock Text="Light blue" Style="{StaticResource GemNote}" /></StackPanel></Stac' +
    'kPanel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem6" Style="{StaticResource GemTile}" Tag="6" Grid.Row="3" Grid.Column="0"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch6" Style="{' +
    'StaticResource Swatch}" Fill="#C8F135" /><StackPanel><TextBlock Text="Peridot" Style="{StaticResource GemName}" /><TextBlock Text="Lime green" Style="{StaticResource GemNote}" /></StackPanel></StackPa' +
    'nel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem7" Style="{StaticResource GemTile}" Tag="7" Grid.Row="3" Grid.Column="1"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:Name="Swatch7" Style="{' +
    'StaticResource Swatch}" Fill="#2CC2B4" /><StackPanel><TextBlock Text="Tourmaline" Style="{StaticResource GemName}" /><TextBlock Text="Teal" Style="{StaticResource GemNote}" /></StackPanel></StackPanel' +
    '></Button>' + sLineBreak +
    '                        <Button x:Name="Gem8" Style="{StaticResource GemTile}" Tag="8" Grid.Row="4" Grid.Column="0"><StackPanel Orientation="Horizontal" Spacing="10"><Grid Width="18" Height="18"><Elli' +
    'pse Fill="#F2EDE1" /><Rectangle Width="9" HorizontalAlignment="Left" Fill="#1C1C1F" /><Ellipse Stroke="{StaticResource Ink1F}" StrokeThickness="2" /></Grid><StackPanel><TextBlock Text="Onyx" Style="{S' +
    'taticResource GemName}" /><TextBlock Text="Black and ivory" Style="{StaticResource GemNote}" /></StackPanel></StackPanel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem9" Style="{StaticResource GemTile}" Tag="9" Grid.Row="4" Grid.Column="1"><StackPanel Orientation="Horizontal" Spacing="10"><Grid Width="18" Height="18"><Elli' +
    'pse Fill="#FFFFFF" /><Polygon Points="9,3 12,9 9,15 6,9" Fill="#C8CCD6" /><Ellipse Stroke="{StaticResource Ink1F}" StrokeThickness="2" /></Grid><StackPanel><TextBlock Text="Diamond" Style="{StaticReso' +
    'urce GemName}" /><TextBlock Text="White and sparkle" Style="{StaticResource GemNote}" /></StackPanel></StackPanel></Button>' + sLineBreak +
    '                        <Button x:Name="Gem10" Style="{StaticResource GemTile}" Tag="10" Grid.Row="5" Grid.Column="0" Grid.ColumnSpan="2"><StackPanel Orientation="Horizontal" Spacing="10"><Ellipse x:N' +
    'ame="Swatch10" Style="{StaticResource Swatch}" Fill="#0078D4" /><StackPanel><TextBlock Text="Windows accent" Style="{StaticResource GemName}" /><TextBlock Text="Follows the accent colour of Windows" S' +
    'tyle="{StaticResource GemNote}" /></StackPanel></StackPanel></Button>' + sLineBreak +
    '                      </Grid>' + sLineBreak +
    '                      <TextBlock Text="APPEARANCE" Style="{StaticResource Overline}" Margin="0,6,0,0" />' + sLineBreak +
    '                      <Border Background="{StaticResource FieldBrush}" CornerRadius="11" Padding="3" HorizontalAlignment="Left">' + sLineBreak +
    '                        <StackPanel Orientation="Horizontal" Spacing="2">' + sLineBreak +
    '                          <ToggleButton x:Name="ThemeSystem" Content="System default" Style="{StaticResource Segment}" Tag="0" />' + sLineBreak +
    '                          <ToggleButton x:Name="ThemeDark" Content="Dark" Style="{StaticResource Segment}" Tag="1" />' + sLineBreak +
    '                          <ToggleButton x:Name="ThemeLight" Content="Light" Style="{StaticResource Segment}" Tag="2" />' + sLineBreak +
    '                        </StackPanel>' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                      <TextBlock Text="NAVIGATION" Style="{StaticResource Overline}" Margin="0,6,0,0" />' + sLineBreak +
    '                      <Border Background="{StaticResource FieldBrush}" CornerRadius="11" Padding="3" HorizontalAlignment="Left">' + sLineBreak +
    '                        <StackPanel Orientation="Horizontal" Spacing="2">' + sLineBreak +
    '                          <ToggleButton x:Name="NavModeSidebar" Content="Sidebar" Style="{StaticResource Segment}" Tag="0" />' + sLineBreak +
    '                          <ToggleButton x:Name="NavModeDock" Content="Floating dock" Style="{StaticResource Segment}" Tag="1" />' + sLineBreak +
    '                        </StackPanel>' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                  </Flyout>' + sLineBreak +
    '                </Button.Flyout>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="ModeButton" Style="{StaticResource Square}" AutomationProperties.Name="Dark or light" ToolTipService.ToolTip="Dark or light">' + sLineBreak +
    '                <FontIcon x:Name="ModeGlyph" Glyph="" FontSize="15" />' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="BellButton" Style="{StaticResource Square}" AutomationProperties.Name="Notifications" ToolTipService.ToolTip="Notifications">' + sLineBreak +
    '                <Grid>' + sLineBreak +
    '                  <FontIcon Glyph="" FontSize="15" />' + sLineBreak +
    '                  <Border Width="15" Height="15" CornerRadius="8" Background="{StaticResource Accent}" Margin="0,-10,-12,0" HorizontalAlignment="Right" VerticalAlignment="Top">' + sLineBreak +
    '                    <TextBlock x:Name="BellCount" Text="3" FontSize="9" FontWeight="SemiBold" Foreground="{StaticResource OnAccent}" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <Button.Flyout>' + sLineBreak +
    '                  <Flyout Placement="BottomEdgeAlignedRight" FlyoutPresenterStyle="{StaticResource MenuPresenter}">' + sLineBreak +
    '                    <StackPanel Width="320" Spacing="12">' + sLineBreak +
    '                      <TextBlock Text="Notifications" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '                      <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                        <Border Width="32" Height="32" CornerRadius="10" Background="{StaticResource HotSoftBrush}"><FontIcon Glyph="" FontSize="13" Foreground="{StaticResource HotBrush}" /></Border>' + sLineBreak +
    '                        <StackPanel><TextBlock Text="Palmera''s proposal expired" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" /><TextBlock Text="2 days ago - $48k" FontS' +
    'ize="11" Foreground="{StaticResource FaintBrush}" /></StackPanel>' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                      <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                        <Border Width="32" Height="32" CornerRadius="10" Background="{StaticResource GoodSoftBrush}"><FontIcon Glyph="" FontSize="13" Foreground="{StaticResource GoodBrush}" /></Borde' +
    'r>' + sLineBreak +
    '                        <StackPanel><TextBlock Text="Kestrel Media signed" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" /><TextBlock Text="Two-year renewal - $64k" FontS' +
    'ize="11" Foreground="{StaticResource FaintBrush}" /></StackPanel>' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                      <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                        <Border Width="32" Height="32" CornerRadius="10" Background="{StaticResource AccentSoft}"><FontIcon Glyph="" FontSize="13" Foreground="{StaticResource AccentText}" /></Border>' + sLineBreak +
    '                        <StackPanel><TextBlock Text="Mariana Reyes replied" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" /><TextBlock Text="Can you send the revised prop' +
    'osal today?" FontSize="11" Foreground="{StaticResource FaintBrush}" /></StackPanel>' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                  </Flyout>' + sLineBreak +
    '                </Button.Flyout>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Border Width="36" Height="36" CornerRadius="18" Background="{StaticResource GoldBrush}" Margin="2,0,0,0">' + sLineBreak +
    '                <TextBlock Text="ND" FontSize="11" FontWeight="SemiBold" Foreground="#3A2A12" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '' + sLineBreak +
    '        <Frame x:Name="ContentFrame" Grid.Row="1" />' + sLineBreak +
    '' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="DockBar" Grid.Row="1" HorizontalAlignment="Center" VerticalAlignment="Bottom" Margin="0,0,0,10" CornerRadius="26" Padding="6" Background="{StaticResource PopupBrush}" BorderBru' +
    'sh="{StaticResource RimBrush}" BorderThickness="1" Visibility="Collapsed">' + sLineBreak +
    '          <Border.Shadow><ThemeShadow /></Border.Shadow>' + sLineBreak +
    '          <Border.Resources>' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonBackground" Color="Transparent" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonBackgroundPointerOver" Color="#0FFFFFFF" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonBackgroundPressed" Color="#08FFFFFF" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonBorderBrush" Color="Transparent" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonBorderBrushPointerOver" Color="Transparent" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonBorderBrushPressed" Color="Transparent" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonForeground" Color="#B3FFFFFF" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonForegroundPointerOver" Color="#F2FFFFFF" />' + sLineBreak +
    '            <SolidColorBrush x:Key="ButtonForegroundPressed" Color="#99FFFFFF" />' + sLineBreak +
    '          </Border.Resources>' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <Border x:Name="DockPill" Height="38" HorizontalAlignment="Left" CornerRadius="19" Background="{StaticResource Accent}" />' + sLineBreak +
    '            <StackPanel x:Name="DockPanel" Orientation="Horizontal" Spacing="2">' + sLineBreak +
    '              <Button x:Name="DockHome" Style="{StaticResource DockItem}" Tag="0"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Home" FontSize="' +
    '12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockDashboard" Style="{StaticResource DockItem}" Tag="1"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Dashboard" ' +
    'FontSize="12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockConversations" Style="{StaticResource DockItem}" Tag="2"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Convers' +
    'ations" FontSize="12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockContacts" Style="{StaticResource DockItem}" Tag="3"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Contacts" Fo' +
    'ntSize="12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockCompanies" Style="{StaticResource DockItem}" Tag="4"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Companies" ' +
    'FontSize="12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockDeals" Style="{StaticResource DockItem}" Tag="5"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Deals" FontSize' +
    '="12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockCalendar" Style="{StaticResource DockItem}" Tag="6"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Calendar" Fo' +
    'ntSize="12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockReports" Style="{StaticResource DockItem}" Tag="7"><StackPanel Orientation="Horizontal" Spacing="7"><FontIcon Glyph="" FontSize="13" /><TextBlock Text="Reports" Font' +
    'Size="12.5" /></StackPanel></Button>' + sLineBreak +
    '              <Button x:Name="DockSettings" Style="{StaticResource DockItem}" Tag="8" AutomationProperties.Name="Settings" ToolTipService.ToolTip="Settings"><FontIcon Glyph="" FontSize="13" /></Butto' +
    'n>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '  </Grid>' + sLineBreak;
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Root:TWinUIGrid;F:BaseFill:TWinUIBorder;F:Atmosphere:TWinUIGrid;F:Orb1:TWinUIEllipse;F:Orb2:TWinUIEllipse;F:Orb3:TWinUIEllipse;F:Shell:TWinUIGrid;F:Sidebar:TWinUIBorder;F:BrandRow:TWinUIGrid;F:LogoB' +
    'utton:TWinUIButton;F:WorkspaceButton:TWinUIButton;F:WorkspaceName:TWinUITextBlock;F:Dot0:TWinUIEllipse;F:Dot1:TWinUIEllipse;F:Dot2:TWinUIEllipse;F:Dot3:TWinUIEllipse;F:Dot4:TWinUIEllipse;F:Dot5:TWinUI' +
    'Ellipse;F:Dot6:TWinUIEllipse;F:Dot7:TWinUIEllipse;F:Dot10:TWinUIEllipse;F:FoldButton:TWinUIButton;F:Pill:TWinUIBorder;F:NavPanel:TWinUIStackPanel;F:OverviewHeader:TWinUITextBlock;F:NavHome:TWinUIButto' +
    'n;F:HomeLabel:TWinUITextBlock;F:NavDashboard:TWinUIButton;F:DashboardLabel:TWinUITextBlock;F:CrmHeader:TWinUITextBlock;F:NavConversations:TWinUIButton;F:ConversationsLabel:TWinUITextBlock;F:Conversati' +
    'onsBadge:TWinUIBorder;F:ConversationsCount:TWinUITextBlock;F:ConversationsDot:TWinUIEllipse;F:NavContacts:TWinUIButton;F:ContactsLabel:TWinUITextBlock;F:NavCompanies:TWinUIButton;F:CompaniesLabel:TWin' +
    'UITextBlock;F:NavDeals:TWinUIButton;F:DealsLabel:TWinUITextBlock;F:DealsBadge:TWinUIBorder;F:DealsCount:TWinUITextBlock;F:DealsDot:TWinUIEllipse;F:NavCalendar:TWinUIButton;F:CalendarLabel:TWinUITextBl' +
    'ock;F:NavReports:TWinUIButton;F:ReportsLabel:TWinUITextBlock;F:SystemHeader:TWinUITextBlock;F:NavSettings:TWinUIButton;F:SettingsLabel:TWinUITextBlock;F:UserCard:TWinUIBorder;F:UserText:TWinUIStackPan' +
    'el;F:Main:TWinUIGrid;F:TopBar:TWinUIBorder;F:CrumbGem:TWinUITextBlock;F:CrumbPage:TWinUITextBlock;F:DragRegion:TWinUIBorder;F:SearchBox:TWinUIAutoSuggestBox;F:NewButton:TWinUIButton;F:ThemeButton:TWin' +
    'UIButton;F:ThemeFlyout:TWinUIFlyout;F:GemGrid:TWinUIGrid;F:Gem0:TWinUIButton;F:Swatch0:TWinUIEllipse;F:Gem1:TWinUIButton;F:Swatch1:TWinUIEllipse;F:Gem2:TWinUIButton;F:Swatch2:TWinUIEllipse;F:Gem3:TWin' +
    'UIButton;F:Swatch3:TWinUIEllipse;F:Gem4:TWinUIButton;F:Swatch4:TWinUIEllipse;F:Gem5:TWinUIButton;F:Swatch5:TWinUIEllipse;F:Gem6:TWinUIButton;F:Swatch6:TWinUIEllipse;F:Gem7:TWinUIButton;F:Swatch7:TWinU' +
    'IEllipse;F:Gem8:TWinUIButton;F:Gem9:TWinUIButton;F:Gem10:TWinUIButton;F:Swatch10:TWinUIEllipse;F:ThemeSystem:TWinUIToggleButton;F:ThemeDark:TWinUIToggleButton;F:ThemeLight:TWinUIToggleButton;F:NavMode' +
    'Sidebar:TWinUIToggleButton;F:NavModeDock:TWinUIToggleButton;F:ModeButton:TWinUIButton;F:ModeGlyph:TWinUIFontIcon;F:BellButton:TWinUIButton;F:BellCount:TWinUITextBlock;F:ContentFrame:TWinUIPageFrame;F:' +
    'DockBar:TWinUIBorder;F:DockPill:TWinUIBorder;F:DockPanel:TWinUIStackPanel;F:DockHome:TWinUIButton;F:DockDashboard:TWinUIButton;F:DockConversations:TWinUIButton;F:DockContacts:TWinUIButton;F:DockCompan' +
    'ies:TWinUIButton;F:DockDeals:TWinUIButton;F:DockCalendar:TWinUIButton;F:DockReports:TWinUIButton;F:DockSettings:TWinUIButton;E:DockCalendar.Click=NavClick;E:DockCompanies.Click=NavClick;E:DockContacts' +
    '.Click=NavClick;E:DockConversations.Click=NavClick;E:DockDashboard.Click=NavClick;E:DockDeals.Click=NavClick;E:DockHome.Click=NavClick;E:DockReports.Click=NavClick;E:DockSettings.Click=NavClick;E:Fold' +
    'Button.Click=FoldClick;E:Gem0.Click=GemClick;E:Gem1.Click=GemClick;E:Gem10.Click=GemClick;E:Gem2.Click=GemClick;E:Gem3.Click=GemClick;E:Gem4.Click=GemClick;E:Gem5.Click=GemClick;E:Gem6.Click=GemClick;' +
    'E:Gem7.Click=GemClick;E:Gem8.Click=GemClick;E:Gem9.Click=GemClick;E:LogoButton.Click=LogoClick;E:ModeButton.Click=ModeClick;E:NavCalendar.Click=NavClick;E:NavCompanies.Click=NavClick;E:NavContacts.Cli' +
    'ck=NavClick;E:NavConversations.Click=NavClick;E:NavDashboard.Click=NavClick;E:NavDeals.Click=NavClick;E:NavHome.Click=NavClick;E:NavModeDock.Click=NavigationModeClick;E:NavModeSidebar.Click=Navigation' +
    'ModeClick;E:NavReports.Click=NavClick;E:NavSettings.Click=NavClick;E:NewButton.Click=NewDealClick;E:Root.Loaded=RootLoaded;E:SearchBox.QuerySubmitted=SearchSubmitted;E:SearchBox.TextChanged=SearchText' +
    'Changed;E:ThemeDark.Click=AppearanceClick;E:ThemeLight.Click=AppearanceClick;E:ThemeSystem.Click=AppearanceClick;E:_rw1.Click=GemClick;E:_rw10.Click=GemClick;E:_rw11.Click=GemClick;E:_rw2.Click=GemCli' +
    'ck;E:_rw3.Click=GemClick;E:_rw4.Click=GemClick;E:_rw5.Click=GemClick;E:_rw6.Click=GemClick;E:_rw7.Click=GemClick;E:_rw8.Click=GemClick;E:_rw9.Click=GemClick';
  {$ENDIF}

constructor TMainWindowBase.Create;
begin
  inherited;
  // MainWindow.xaml(1): <Window> attributes
  Title := 'Prism';
  Width := 1480;
  Height := 940;
  MinWidth := 1120;
  MinHeight := 720;
  ExtendsContentIntoTitleBar := True;
  Center;
  LoadContent(ContentXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'MainWindow.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TMainWindowBase.WireXaml;
begin
  // x:Name elements
  Root := FindElement<TWinUIGrid>('Root');
  BaseFill := FindElement<TWinUIBorder>('BaseFill');
  Atmosphere := FindElement<TWinUIGrid>('Atmosphere');
  Orb1 := FindElement<TWinUIEllipse>('Orb1');
  Orb2 := FindElement<TWinUIEllipse>('Orb2');
  Orb3 := FindElement<TWinUIEllipse>('Orb3');
  Shell := FindElement<TWinUIGrid>('Shell');
  Sidebar := FindElement<TWinUIBorder>('Sidebar');
  BrandRow := FindElement<TWinUIGrid>('BrandRow');
  LogoButton := FindElement<TWinUIButton>('LogoButton');
  WorkspaceButton := FindElement<TWinUIButton>('WorkspaceButton');
  WorkspaceName := FindElement<TWinUITextBlock>('WorkspaceName');
  Dot0 := FindElement<TWinUIEllipse>('Dot0');
  Dot1 := FindElement<TWinUIEllipse>('Dot1');
  Dot2 := FindElement<TWinUIEllipse>('Dot2');
  Dot3 := FindElement<TWinUIEllipse>('Dot3');
  Dot4 := FindElement<TWinUIEllipse>('Dot4');
  Dot5 := FindElement<TWinUIEllipse>('Dot5');
  Dot6 := FindElement<TWinUIEllipse>('Dot6');
  Dot7 := FindElement<TWinUIEllipse>('Dot7');
  Dot10 := FindElement<TWinUIEllipse>('Dot10');
  FoldButton := FindElement<TWinUIButton>('FoldButton');
  Pill := FindElement<TWinUIBorder>('Pill');
  NavPanel := FindElement<TWinUIStackPanel>('NavPanel');
  OverviewHeader := FindElement<TWinUITextBlock>('OverviewHeader');
  NavHome := FindElement<TWinUIButton>('NavHome');
  HomeLabel := FindElement<TWinUITextBlock>('HomeLabel');
  NavDashboard := FindElement<TWinUIButton>('NavDashboard');
  DashboardLabel := FindElement<TWinUITextBlock>('DashboardLabel');
  CrmHeader := FindElement<TWinUITextBlock>('CrmHeader');
  NavConversations := FindElement<TWinUIButton>('NavConversations');
  ConversationsLabel := FindElement<TWinUITextBlock>('ConversationsLabel');
  ConversationsBadge := FindElement<TWinUIBorder>('ConversationsBadge');
  ConversationsCount := FindElement<TWinUITextBlock>('ConversationsCount');
  ConversationsDot := FindElement<TWinUIEllipse>('ConversationsDot');
  NavContacts := FindElement<TWinUIButton>('NavContacts');
  ContactsLabel := FindElement<TWinUITextBlock>('ContactsLabel');
  NavCompanies := FindElement<TWinUIButton>('NavCompanies');
  CompaniesLabel := FindElement<TWinUITextBlock>('CompaniesLabel');
  NavDeals := FindElement<TWinUIButton>('NavDeals');
  DealsLabel := FindElement<TWinUITextBlock>('DealsLabel');
  DealsBadge := FindElement<TWinUIBorder>('DealsBadge');
  DealsCount := FindElement<TWinUITextBlock>('DealsCount');
  DealsDot := FindElement<TWinUIEllipse>('DealsDot');
  NavCalendar := FindElement<TWinUIButton>('NavCalendar');
  CalendarLabel := FindElement<TWinUITextBlock>('CalendarLabel');
  NavReports := FindElement<TWinUIButton>('NavReports');
  ReportsLabel := FindElement<TWinUITextBlock>('ReportsLabel');
  SystemHeader := FindElement<TWinUITextBlock>('SystemHeader');
  NavSettings := FindElement<TWinUIButton>('NavSettings');
  SettingsLabel := FindElement<TWinUITextBlock>('SettingsLabel');
  UserCard := FindElement<TWinUIBorder>('UserCard');
  UserText := FindElement<TWinUIStackPanel>('UserText');
  Main := FindElement<TWinUIGrid>('Main');
  TopBar := FindElement<TWinUIBorder>('TopBar');
  CrumbGem := FindElement<TWinUITextBlock>('CrumbGem');
  CrumbPage := FindElement<TWinUITextBlock>('CrumbPage');
  DragRegion := FindElement<TWinUIBorder>('DragRegion');
  SearchBox := FindElement<TWinUIAutoSuggestBox>('SearchBox');
  NewButton := FindElement<TWinUIButton>('NewButton');
  ThemeButton := FindElement<TWinUIButton>('ThemeButton');
  ThemeFlyout := FindElement<TWinUIFlyout>('ThemeFlyout');
  GemGrid := FindElement<TWinUIGrid>('GemGrid');
  Gem0 := FindElement<TWinUIButton>('Gem0');
  Swatch0 := FindElement<TWinUIEllipse>('Swatch0');
  Gem1 := FindElement<TWinUIButton>('Gem1');
  Swatch1 := FindElement<TWinUIEllipse>('Swatch1');
  Gem2 := FindElement<TWinUIButton>('Gem2');
  Swatch2 := FindElement<TWinUIEllipse>('Swatch2');
  Gem3 := FindElement<TWinUIButton>('Gem3');
  Swatch3 := FindElement<TWinUIEllipse>('Swatch3');
  Gem4 := FindElement<TWinUIButton>('Gem4');
  Swatch4 := FindElement<TWinUIEllipse>('Swatch4');
  Gem5 := FindElement<TWinUIButton>('Gem5');
  Swatch5 := FindElement<TWinUIEllipse>('Swatch5');
  Gem6 := FindElement<TWinUIButton>('Gem6');
  Swatch6 := FindElement<TWinUIEllipse>('Swatch6');
  Gem7 := FindElement<TWinUIButton>('Gem7');
  Swatch7 := FindElement<TWinUIEllipse>('Swatch7');
  Gem8 := FindElement<TWinUIButton>('Gem8');
  Gem9 := FindElement<TWinUIButton>('Gem9');
  Gem10 := FindElement<TWinUIButton>('Gem10');
  Swatch10 := FindElement<TWinUIEllipse>('Swatch10');
  ThemeSystem := FindElement<TWinUIToggleButton>('ThemeSystem');
  ThemeDark := FindElement<TWinUIToggleButton>('ThemeDark');
  ThemeLight := FindElement<TWinUIToggleButton>('ThemeLight');
  NavModeSidebar := FindElement<TWinUIToggleButton>('NavModeSidebar');
  NavModeDock := FindElement<TWinUIToggleButton>('NavModeDock');
  ModeButton := FindElement<TWinUIButton>('ModeButton');
  ModeGlyph := FindElement<TWinUIFontIcon>('ModeGlyph');
  BellButton := FindElement<TWinUIButton>('BellButton');
  BellCount := FindElement<TWinUITextBlock>('BellCount');
  ContentFrame := FindElement<TWinUIPageFrame>('ContentFrame');
  DockBar := FindElement<TWinUIBorder>('DockBar');
  DockPill := FindElement<TWinUIBorder>('DockPill');
  DockPanel := FindElement<TWinUIStackPanel>('DockPanel');
  DockHome := FindElement<TWinUIButton>('DockHome');
  DockDashboard := FindElement<TWinUIButton>('DockDashboard');
  DockConversations := FindElement<TWinUIButton>('DockConversations');
  DockContacts := FindElement<TWinUIButton>('DockContacts');
  DockCompanies := FindElement<TWinUIButton>('DockCompanies');
  DockDeals := FindElement<TWinUIButton>('DockDeals');
  DockCalendar := FindElement<TWinUIButton>('DockCalendar');
  DockReports := FindElement<TWinUIButton>('DockReports');
  DockSettings := FindElement<TWinUIButton>('DockSettings');
  // Event wiring
  // MainWindow.xaml(13): Loaded="RootLoaded"
  Root.OnLoaded := TWinUIRoutedEventHandler(PublishedMethod('RootLoaded'));
  // MainWindow.xaml(378): Click="LogoClick"
  LogoButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('LogoClick'));
  // MainWindow.xaml(400): Click="GemClick"
  FindElement<TWinUIButton>('_rw1').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(401): Click="GemClick"
  FindElement<TWinUIButton>('_rw2').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(402): Click="GemClick"
  FindElement<TWinUIButton>('_rw3').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(403): Click="GemClick"
  FindElement<TWinUIButton>('_rw4').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(404): Click="GemClick"
  FindElement<TWinUIButton>('_rw5').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(405): Click="GemClick"
  FindElement<TWinUIButton>('_rw6').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(406): Click="GemClick"
  FindElement<TWinUIButton>('_rw7').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(407): Click="GemClick"
  FindElement<TWinUIButton>('_rw8').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(408): Click="GemClick"
  FindElement<TWinUIButton>('_rw9').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(409): Click="GemClick"
  FindElement<TWinUIButton>('_rw10').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(410): Click="GemClick"
  FindElement<TWinUIButton>('_rw11').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(415): Click="FoldClick"
  FoldButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FoldClick'));
  // MainWindow.xaml(429): Click="NavClick"
  NavHome.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(432): Click="NavClick"
  NavDashboard.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(436): Click="NavClick"
  NavConversations.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(444): Click="NavClick"
  NavContacts.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(447): Click="NavClick"
  NavCompanies.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(450): Click="NavClick"
  NavDeals.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(458): Click="NavClick"
  NavCalendar.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(461): Click="NavClick"
  NavReports.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(465): Click="NavClick"
  NavSettings.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(513): QuerySubmitted="SearchSubmitted"
  SearchBox.OnQuerySubmitted := TWinUIAutoSuggestBoxQuerySubmittedEventHandler(PublishedMethod('SearchSubmitted'));
  // MainWindow.xaml(513): TextChanged="SearchTextChanged"
  SearchBox.OnTextChanged := TWinUIAutoSuggestBoxTextChangedEventHandler(PublishedMethod('SearchTextChanged'));
  // MainWindow.xaml(527): Click="NewDealClick"
  NewButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NewDealClick'));
  // MainWindow.xaml(554): Click="GemClick"
  Gem0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(555): Click="GemClick"
  Gem1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(556): Click="GemClick"
  Gem2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(557): Click="GemClick"
  Gem3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(558): Click="GemClick"
  Gem4.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(559): Click="GemClick"
  Gem5.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(560): Click="GemClick"
  Gem6.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(561): Click="GemClick"
  Gem7.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(562): Click="GemClick"
  Gem8.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(563): Click="GemClick"
  Gem9.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(564): Click="GemClick"
  Gem10.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // MainWindow.xaml(569): Click="AppearanceClick"
  ThemeSystem.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AppearanceClick'));
  // MainWindow.xaml(570): Click="AppearanceClick"
  ThemeDark.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AppearanceClick'));
  // MainWindow.xaml(571): Click="AppearanceClick"
  ThemeLight.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AppearanceClick'));
  // MainWindow.xaml(577): Click="NavigationModeClick"
  NavModeSidebar.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavigationModeClick'));
  // MainWindow.xaml(578): Click="NavigationModeClick"
  NavModeDock.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavigationModeClick'));
  // MainWindow.xaml(585): Click="ModeClick"
  ModeButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ModeClick'));
  // MainWindow.xaml(643): Click="NavClick"
  DockHome.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(644): Click="NavClick"
  DockDashboard.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(645): Click="NavClick"
  DockConversations.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(646): Click="NavClick"
  DockContacts.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(647): Click="NavClick"
  DockCompanies.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(648): Click="NavClick"
  DockDeals.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(649): Click="NavClick"
  DockCalendar.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(650): Click="NavClick"
  DockReports.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(651): Click="NavClick"
  DockSettings.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
end;

{$IFDEF DEBUG}
// Hot reload: MainWindow.xaml edited in the IDE while the app runs
procedure TMainWindowBase.ReloadXaml(const AXaml: string);
begin
  LoadContent(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
