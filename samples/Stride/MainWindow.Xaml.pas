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
    Root: TWinUIGrid;                      // MainWindow.xaml(13) <Grid>
    SolidBase: TWinUIRectangle;            // MainWindow.xaml(274) <Rectangle>
    TintBase: TWinUIRectangle;             // MainWindow.xaml(275) <Rectangle>
    Atmosphere: TWinUIGrid;                // MainWindow.xaml(276) <Grid>
    Orb3: TWinUIEllipse;                   // MainWindow.xaml(277) <Ellipse>
    Orb1: TWinUIEllipse;                   // MainWindow.xaml(278) <Ellipse>
    Orb2: TWinUIEllipse;                   // MainWindow.xaml(279) <Ellipse>
    Orb4: TWinUIEllipse;                   // MainWindow.xaml(280) <Ellipse>
    Beam1: TWinUIRectangle;                // MainWindow.xaml(281) <Rectangle>
    Beam2: TWinUIRectangle;                // MainWindow.xaml(284) <Rectangle>
    Beam3: TWinUIRectangle;                // MainWindow.xaml(287) <Rectangle>
    Sidebar: TWinUIBorder;                 // MainWindow.xaml(299) <Border>
    BrandRow: TWinUIGrid;                  // MainWindow.xaml(322) <Grid>
    LogoButton: TWinUIButton;              // MainWindow.xaml(324) <Button>
    BrandText: TWinUIStackPanel;           // MainWindow.xaml(329) <StackPanel>
    CollapseButton: TWinUIButton;          // MainWindow.xaml(334) <Button>
    CollapseGlyph: TWinUIFontIcon;         // MainWindow.xaml(336) <FontIcon>
    SearchBox: TWinUIAutoSuggestBox;       // MainWindow.xaml(342) <AutoSuggestBox>
    SearchIconButton: TWinUIButton;        // MainWindow.xaml(353) <Button>
    NavArea: TWinUIGrid;                   // MainWindow.xaml(361) <Grid>
    Pill: TWinUIBorder;                    // MainWindow.xaml(362) <Border>
    NavPanel: TWinUIStackPanel;            // MainWindow.xaml(364) <StackPanel>
    ClinicHeader: TWinUITextBlock;         // MainWindow.xaml(365) <TextBlock>
    NavOverview: TWinUIButton;             // MainWindow.xaml(366) <Button>
    OverviewLabel: TWinUITextBlock;        // MainWindow.xaml(369) <TextBlock>
    NavSchedule: TWinUIButton;             // MainWindow.xaml(372) <Button>
    ScheduleLabel: TWinUITextBlock;        // MainWindow.xaml(375) <TextBlock>
    TodayCount: TWinUITextBlock;           // MainWindow.xaml(376) <TextBlock>
    NavPatients: TWinUIButton;             // MainWindow.xaml(379) <Button>
    PatientsLabel: TWinUITextBlock;        // MainWindow.xaml(382) <TextBlock>
    PatientsChevron: TWinUIFontIcon;       // MainWindow.xaml(383) <FontIcon>
    PatientsSub: TWinUIGrid;               // MainWindow.xaml(386) <Grid>
    SubActive: TWinUIButton;               // MainWindow.xaml(389) <Button>
    SubDot0: TWinUIEllipse;                // MainWindow.xaml(391) <Ellipse>
    SubWaiting: TWinUIButton;              // MainWindow.xaml(395) <Button>
    SubDot1: TWinUIEllipse;                // MainWindow.xaml(397) <Ellipse>
    SubDischarged: TWinUIButton;           // MainWindow.xaml(401) <Button>
    SubDot2: TWinUIEllipse;                // MainWindow.xaml(403) <Ellipse>
    NavAuthorizations: TWinUIButton;       // MainWindow.xaml(409) <Button>
    AuthDot: TWinUIBorder;                 // MainWindow.xaml(412) <Border>
    AuthorizationsLabel: TWinUITextBlock;  // MainWindow.xaml(414) <TextBlock>
    AuthBadge: TWinUIBorder;               // MainWindow.xaml(415) <Border>
    AuthBadgeText: TWinUITextBlock;        // MainWindow.xaml(417) <TextBlock>
    NavExercises: TWinUIButton;            // MainWindow.xaml(421) <Button>
    ExercisesLabel: TWinUITextBlock;       // MainWindow.xaml(424) <TextBlock>
    ManageHeader: TWinUITextBlock;         // MainWindow.xaml(427) <TextBlock>
    NavBilling: TWinUIButton;              // MainWindow.xaml(428) <Button>
    BillingLabel: TWinUITextBlock;         // MainWindow.xaml(431) <TextBlock>
    NavSettings: TWinUIButton;             // MainWindow.xaml(434) <Button>
    SettingsLabel: TWinUITextBlock;        // MainWindow.xaml(437) <TextBlock>
    ExpandButton: TWinUIButton;            // MainWindow.xaml(445) <Button>
    CapacityCard: TWinUIBorder;            // MainWindow.xaml(451) <Border>
    CapacityText: TWinUITextBlock;         // MainWindow.xaml(458) <TextBlock>
    CapacityBar: TWinUIProgressBar;        // MainWindow.xaml(459) <ProgressBar>
    UserCard: TWinUIBorder;                // MainWindow.xaml(464) <Border>
    UserText: TWinUIStackPanel;            // MainWindow.xaml(473) <StackPanel>
    DragRegion: TWinUIGrid;                // MainWindow.xaml(488) <Grid>
    WindowCaption: TWinUITextBlock;        // MainWindow.xaml(489) <TextBlock>
    ContentFrame: TWinUIPageFrame;         // MainWindow.xaml(492) <Frame>
    Toast: TWinUIBorder;                   // MainWindow.xaml(495) <Border>
    ToastInitials: TWinUITextBlock;        // MainWindow.xaml(503) <TextBlock>
    ToastTitle: TWinUITextBlock;           // MainWindow.xaml(506) <TextBlock>
    ToastText: TWinUITextBlock;            // MainWindow.xaml(507) <TextBlock>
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
    '        <AcrylicBrush x:Key="GlassBrush" TintColor="#14161B" TintOpacity="0.42" TintLuminosityOpacity="0.38" FallbackColor="#E6181A20" />' + sLineBreak +
    '        <AcrylicBrush x:Key="GlassStrongBrush" TintColor="#111318" TintOpacity="0.6" TintLuminosityOpacity="0.5" FallbackColor="#F2131519" />' + sLineBreak +
    '        <LinearGradientBrush x:Key="GlassRimBrush" StartPoint="0,0" EndPoint="0.35,1">' + sLineBreak +
    '          <GradientStop Color="#52FFFFFF" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#17FFFFFF" Offset="0.35" />' + sLineBreak +
    '          <GradientStop Color="#08FFFFFF" Offset="0.7" />' + sLineBreak +
    '          <GradientStop Color="#1FFFFFFF" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <SolidColorBrush x:Key="InnerBrush" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InnerRimBrush" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="LineBrush" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextBrush" Color="#F2FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="MutedBrush" Color="#A6FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="FaintBrush" Color="#66FFFFFF" />' + sLineBreak +
    '        ' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink0D" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink14" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink1A" Color="#1AFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink1F" Color="#1FFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink26" Color="#26FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink33" Color="#33FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink73" Color="#73FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink80" Color="#80FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink8C" Color="#8CFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Ink99" Color="#99FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InkA6" Color="#A6FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InkCC" Color="#CCFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InkE6" Color="#E6FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InkF2" Color="#F2FFFFFF" />' + sLineBreak +
    '        ' + sLineBreak +
    '        <SolidColorBrush x:Key="SlotBrush" Color="#E61C1E25" />' + sLineBreak +
    '        <SolidColorBrush x:Key="Accent" Color="#F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentSoft" Color="#38F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentFaint" Color="#1CF0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentLight" Color="#FF8A78" />' + sLineBreak +
    '        <LinearGradientBrush x:Key="AccentGradient" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '          <GradientStop Color="#FF8A78" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#F0443A" Offset="0.5" />' + sLineBreak +
    '          <GradientStop Color="#B81E2B" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <LinearGradientBrush x:Key="BarBrush" StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '          <GradientStop Color="#F0443A" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#B3B81E2B" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <LinearGradientBrush x:Key="HotBarBrush" StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '          <GradientStop Color="#FFFFFFFF" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#F0443A" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <LinearGradientBrush x:Key="RingBrush" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '          <GradientStop Color="#FF8A78" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#F0443A" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <SolidColorBrush x:Key="GoodBrush" Color="#4ADE9A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="GoodSoftBrush" Color="#244ADE9A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="WarnBrush" Color="#F5B84A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="WarnSoftBrush" Color="#24F5B84A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InfoBrush" Color="#8CC2FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="InfoSoftBrush" Color="#248CC2FF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="MutedSoftBrush" Color="#14FFFFFF" />' + sLineBreak +
    '        ' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBackground" Color="#F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBackgroundPointerOver" Color="#FF8A78" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBackgroundPressed" Color="#B81E2B" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonForeground" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonForegroundPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonForegroundPressed" Color="#E6FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBorderBrush" Color="#33FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBorderBrushPointerOver" Color="#4DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="AccentButtonBorderBrushPressed" Color="#1AFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBackground" Color="#0FFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBackgroundPointerOver" Color="#1CFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBackgroundPressed" Color="#0AFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBorderBrush" Color="#1AFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBorderBrushPointerOver" Color="#29FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ButtonBorderBrushPressed" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchFillOn" Color="#F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchFillOnPointerOver" Color="#FF8A78" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleSwitchFillOnPressed" Color="#B81E2B" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderTrackValueFill" Color="#F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderTrackValueFillPointerOver" Color="#FF8A78" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderTrackValueFillPressed" Color="#B81E2B" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderThumbBackground" Color="#F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="SliderThumbBackgroundPointerOver" Color="#FF8A78" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackground" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundPointerOver" Color="#1AFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundChecked" Color="#F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPointerOver" Color="#FF8A78" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPressed" Color="#B81E2B" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonForegroundChecked" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonForegroundCheckedPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBorderBrush" Color="#14FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ToggleButtonBorderBrushChecked" Color="#33FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundSelected" Color="#2EF0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPointerOver" Color="#3DF0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPressed" Color="#24F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemSelectionIndicatorBrush" Color="#F0443A" />' + sLineBreak +
    '        <SolidColorBrush x:Key="ListViewItemBackgroundPointerOver" Color="#0FFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBackground" Color="#0DFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBackgroundPointerOver" Color="#17FFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBackgroundFocused" Color="#59000000" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBorderBrush" Color="#1AFFFFFF" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TextControlBorderBrushPointerOver" Color="#2EFFFFFF" />' + sLineBreak +
    '        <Style x:Key="Glass" TargetType="Border">' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource GlassBrush}" />' + sLineBreak +
    '          <Setter Property="BorderBrush" Value="{StaticResource GlassRimBrush}" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="22" />' + sLineBreak +
    '          <Setter Property="Padding" Value="22,20" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Inner" TargetType="Border">' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource InnerBrush}" />' + sLineBreak +
    '          <Setter Property="BorderBrush" Value="{StaticResource InnerRimBrush}" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="14" />' + sLineBreak +
    '          <Setter Property="Padding" Value="14,12" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="PageTitle" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="30" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="CardTitle" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="16" />' + sLineBreak +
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
    '        <Style x:Key="Value" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="30" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Disc" TargetType="Border">' + sLineBreak +
    '          <Setter Property="Width" Value="36" />' + sLineBreak +
    '          <Setter Property="Height" Value="36" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="11" />' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource AccentSoft}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="DiscIcon" TargetType="FontIcon">' + sLineBreak +
    '          <Setter Property="FontSize" Value="16" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource AccentLight}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Avatar" TargetType="Border">' + sLineBreak +
    '          <Setter Property="Width" Value="36" />' + sLineBreak +
    '          <Setter Property="Height" Value="36" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="18" />' + sLineBreak +
    '          <Setter Property="Background" Value="{StaticResource AccentGradient}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="AvatarText" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="#FFFFFF" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Pill" TargetType="Border">' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="10" />' + sLineBreak +
    '          <Setter Property="Padding" Value="9,3" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Left" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="PillText" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Chip" TargetType="ToggleButton">' + sLineBreak +
    '          <Setter Property="Padding" Value="14,6" />' + sLineBreak +
    '          <Setter Property="MinHeight" Value="32" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '          <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Primary" TargetType="Button" BasedOn="{StaticResource AccentButtonStyle}">' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '          <Setter Property="Padding" Value="16,9" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Ghost" TargetType="Button">' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '          <Setter Property="Padding" Value="14,8" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Round" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Width" Value="38" />' + sLineBreak +
    '          <Setter Property="Height" Value="38" />' + sLineBreak +
    '          <Setter Property="Padding" Value="0" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="19" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <RadialGradientBrush x:Key="Glow1" Center="0.5,0.5" RadiusX="0.5" RadiusY="0.5">' + sLineBreak +
    '          <GradientStop Color="#B3E0342C" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#40E0342C" Offset="0.5" />' + sLineBreak +
    '          <GradientStop Color="#00E0342C" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '        <RadialGradientBrush x:Key="Glow2" Center="0.5,0.5" RadiusX="0.5" RadiusY="0.5">' + sLineBreak +
    '          <GradientStop Color="#99F08A3C" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#33F08A3C" Offset="0.5" />' + sLineBreak +
    '          <GradientStop Color="#00F08A3C" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '        <RadialGradientBrush x:Key="Glow3" Center="0.5,0.5" RadiusX="0.5" RadiusY="0.5">' + sLineBreak +
    '          <GradientStop Color="#CC2A3A6E" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#4D2A3A6E" Offset="0.55" />' + sLineBreak +
    '          <GradientStop Color="#002A3A6E" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '        <LinearGradientBrush x:Key="BeamBrush" StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '          <GradientStop Color="#00FFFFFF" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#0FFFFFFF" Offset="0.45" />' + sLineBreak +
    '          <GradientStop Color="#00FFFFFF" Offset="1" />' + sLineBreak +
    '        </LinearGradientBrush>' + sLineBreak +
    '        <SolidColorBrush x:Key="BaseBrush" Color="#FF0A0B0F" />' + sLineBreak +
    '        <SolidColorBrush x:Key="TintBaseBrush" Color="#B80A0B0F" />' + sLineBreak +
    '        <Style x:Key="NavItem" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Height" Value="44" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Stretch" />' + sLineBreak +
    '          <Setter Property="HorizontalContentAlignment" Value="Stretch" />' + sLineBreak +
    '          <Setter Property="VerticalContentAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="Padding" Value="13,0,12,0" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="14" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="SubItem" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Height" Value="34" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Stretch" />' + sLineBreak +
    '          <Setter Property="HorizontalContentAlignment" Value="Left" />' + sLineBreak +
    '          <Setter Property="Padding" Value="14,0" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="10" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '          <Setter Property="FontSize" Value="13" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="NavIcon" TargetType="FontIcon">' + sLineBreak +
    '          <Setter Property="FontSize" Value="16" />' + sLineBreak +
    '          <Setter Property="Width" Value="20" />' + sLineBreak +
    '          <Setter Property="HorizontalAlignment" Value="Left" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="NavText" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="14" />' + sLineBreak +
    '          <Setter Property="Margin" Value="14,0,0,0" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="TextTrimming" Value="CharacterEllipsis" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="Section" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '          <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '          <Setter Property="CharacterSpacing" Value="120" />' + sLineBreak +
    '          <Setter Property="Foreground" Value="{StaticResource FaintBrush}" />' + sLineBreak +
    '          <Setter Property="Margin" Value="14,14,0,6" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '      </ResourceDictionary>' + sLineBreak +
    '    </Grid.Resources>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Rectangle x:Name="SolidBase" Fill="{StaticResource BaseBrush}" Visibility="Collapsed" />' + sLineBreak +
    '    <Rectangle x:Name="TintBase" Fill="{StaticResource TintBaseBrush}" />' + sLineBreak +
    '    <Grid x:Name="Atmosphere" IsHitTestVisible="False">' + sLineBreak +
    '      <Ellipse x:Name="Orb3" Width="1100" Height="900" HorizontalAlignment="Left" VerticalAlignment="Top" Margin="-420,-380,0,0" Fill="{StaticResource Glow3}" />' + sLineBreak +
    '      <Ellipse x:Name="Orb1" Width="980" Height="760" HorizontalAlignment="Right" VerticalAlignment="Bottom" Margin="0,0,-260,-300" Fill="{StaticResource Glow1}" />' + sLineBreak +
    '      <Ellipse x:Name="Orb2" Width="760" Height="600" HorizontalAlignment="Center" VerticalAlignment="Center" Margin="420,180,0,0" Fill="{StaticResource Glow2}" />' + sLineBreak +
    '      <Ellipse x:Name="Orb4" Width="520" Height="420" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="0,-160,160,0" Fill="{StaticResource Glow1}" Opacity="0.55" />' + sLineBreak +
    '      <Rectangle x:Name="Beam1" Width="90" Height="1400" HorizontalAlignment="Left" VerticalAlignment="Center" Margin="420,0,0,0" Fill="{StaticResource BeamBrush}">' + sLineBreak +
    '        <Rectangle.RenderTransform><RotateTransform Angle="16" /></Rectangle.RenderTransform>' + sLineBreak +
    '      </Rectangle>' + sLineBreak +
    '      <Rectangle x:Name="Beam2" Width="46" Height="1400" HorizontalAlignment="Left" VerticalAlignment="Center" Margin="560,0,0,0" Fill="{StaticResource BeamBrush}">' + sLineBreak +
    '        <Rectangle.RenderTransform><RotateTransform Angle="16" /></Rectangle.RenderTransform>' + sLineBreak +
    '      </Rectangle>' + sLineBreak +
    '      <Rectangle x:Name="Beam3" Width="140" Height="1400" HorizontalAlignment="Right" VerticalAlignment="Center" Margin="0,0,300,0" Fill="{StaticResource BeamBrush}">' + sLineBreak +
    '        <Rectangle.RenderTransform><RotateTransform Angle="16" /></Rectangle.RenderTransform>' + sLineBreak +
    '      </Rectangle>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid>' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="Sidebar" Width="268" Margin="14,14,0,14" CornerRadius="26" Padding="12,14,12,12" Background="{StaticResource GlassStrongBrush}" BorderBrush="{StaticResource GlassRimBrush}" Borde' +
    'rThickness="1">' + sLineBreak +
    '        <Border.Resources>' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBackground" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBackgroundPointerOver" Color="#14FFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBackgroundPressed" Color="#0AFFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBorderBrush" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBorderBrushPointerOver" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonBorderBrushPressed" Color="Transparent" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonForeground" Color="#C7FFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonForegroundPointerOver" Color="#FFFFFFFF" />' + sLineBreak +
    '          <SolidColorBrush x:Key="ButtonForegroundPressed" Color="#B3FFFFFF" />' + sLineBreak +
    '        </Border.Resources>' + sLineBreak +
    '        <Grid RowSpacing="10">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="*" />' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <Grid x:Name="BrandRow" Height="44" Padding="4,0,0,0">' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="11" VerticalAlignment="Center">' + sLineBreak +
    '              <Button x:Name="LogoButton" Padding="0" CornerRadius="11" AutomationProperties.Name="Stride" ToolTipService.ToolTip="Stride Physio">' + sLineBreak +
    '                <Border Width="36" Height="36" CornerRadius="11" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                  <FontIcon Glyph="" FontSize="17" Foreground="#FFFFFF" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <StackPanel x:Name="BrandText" VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="stride" FontSize="19" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" LineHeight="20" />' + sLineBreak +
    '                <TextBlock Text="PHYSIO CLINIC" FontSize="9" FontWeight="SemiBold" CharacterSpacing="160" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <Button x:Name="CollapseButton" HorizontalAlignment="Right" VerticalAlignment="Center" Width="30" Height="30" Padding="0" CornerRadius="15" AutomationProperties.Name="Collapse the sidebar"' +
    ' ToolTipService.ToolTip="Collapse the sidebar">' + sLineBreak +
    '              <FontIcon x:Name="CollapseGlyph" Glyph="" FontSize="11" />' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <Grid Grid.Row="1">' + sLineBreak +
    '            <AutoSuggestBox x:Name="SearchBox" PlaceholderText="Search patients" QueryIcon="Find" CornerRadius="12" AutomationProperties.Name="Search patients">' + sLineBreak +
    '              <AutoSuggestBox.ItemTemplate>' + sLineBreak +
    '                <DataTemplate>' + sLineBreak +
    '                  <StackPanel Padding="0,4">' + sLineBreak +
    '                    <TextBlock Text="{Binding Name}" FontWeight="SemiBold" />' + sLineBreak +
    '                    <TextBlock Text="{Binding Condition}" FontSize="12" Opacity="0.6" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </DataTemplate>' + sLineBreak +
    '              </AutoSuggestBox.ItemTemplate>' + sLineBreak +
    '            </AutoSuggestBox>' + sLineBreak +
    '            <Button x:Name="SearchIconButton" Style="{StaticResource NavItem}" Visibility="Collapsed" AutomationProperties.Name="Search patients" ToolTipService.ToolTip="Search patients">' + sLineBreak +
    '              <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto" Margin="0,2,0,0">' + sLineBreak +
    '            <Grid x:Name="NavArea">' + sLineBreak +
    '              <Border x:Name="Pill" Height="44" VerticalAlignment="Top" CornerRadius="14" Background="{StaticResource AccentGradient}" BorderBrush="#33FFFFFF" BorderThickness="1" />' + sLineBreak +
    '              <StackPanel x:Name="NavPanel" Spacing="3">' + sLineBreak +
    '                <TextBlock x:Name="ClinicHeader" Text="CLINIC" Style="{StaticResource Section}" Margin="14,0,0,6" />' + sLineBreak +
    '                <Button x:Name="NavOverview" Style="{StaticResource NavItem}" Tag="0" AutomationProperties.Name="Overview">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="OverviewLabel" Text="Overview" Style="{StaticResource NavText}" Margin="34,0,0,0" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavSchedule" Style="{StaticResource NavItem}" Tag="1" AutomationProperties.Name="Schedule">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="ScheduleLabel" Text="Schedule" Style="{StaticResource NavText}" Margin="34,0,0,0" />' + sLineBreak +
    '                    <TextBlock x:Name="TodayCount" HorizontalAlignment="Right" VerticalAlignment="Center" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavPatients" Style="{StaticResource NavItem}" Tag="2" AutomationProperties.Name="Patients">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="PatientsLabel" Text="Patients" Style="{StaticResource NavText}" Margin="34,0,0,0" />' + sLineBreak +
    '                    <FontIcon x:Name="PatientsChevron" Glyph="" FontSize="10" HorizontalAlignment="Right" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Grid x:Name="PatientsSub" Visibility="Collapsed" Margin="22,0,0,4">' + sLineBreak +
    '                  <Border Width="1" HorizontalAlignment="Left" Background="{StaticResource LineBrush}" Margin="0,4" />' + sLineBreak +
    '                  <StackPanel Spacing="1" Margin="8,0,0,0">' + sLineBreak +
    '                    <Button x:Name="SubActive" Style="{StaticResource SubItem}" Tag="active" AutomationProperties.Name="In treatment">' + sLineBreak +
    '                      <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                        <Ellipse x:Name="SubDot0" Width="6" Height="6" Fill="{StaticResource Accent}" VerticalAlignment="Center" Opacity="0" />' + sLineBreak +
    '                        <TextBlock Text="In treatment" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Button>' + sLineBreak +
    '                    <Button x:Name="SubWaiting" Style="{StaticResource SubItem}" Tag="waiting" AutomationProperties.Name="Waiting list">' + sLineBreak +
    '                      <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                        <Ellipse x:Name="SubDot1" Width="6" Height="6" Fill="{StaticResource Accent}" VerticalAlignment="Center" Opacity="0" />' + sLineBreak +
    '                        <TextBlock Text="Waiting list" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Button>' + sLineBreak +
    '                    <Button x:Name="SubDischarged" Style="{StaticResource SubItem}" Tag="discharged" AutomationProperties.Name="Discharged">' + sLineBreak +
    '                      <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                        <Ellipse x:Name="SubDot2" Width="6" Height="6" Fill="{StaticResource Accent}" VerticalAlignment="Center" Opacity="0" />' + sLineBreak +
    '                        <TextBlock Text="Discharged" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Button>' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <Button x:Name="NavAuthorizations" Style="{StaticResource NavItem}" Tag="3" AutomationProperties.Name="Authorizations">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <Border x:Name="AuthDot" Width="8" Height="8" CornerRadius="4" Background="{StaticResource Accent}" HorizontalAlignment="Left" VerticalAlignment="Top" Margin="14,-2,0,0" Visibility' +
    '="Collapsed" />' + sLineBreak +
    '                    <TextBlock x:Name="AuthorizationsLabel" Text="Authorizations" Style="{StaticResource NavText}" Margin="34,0,0,0" />' + sLineBreak +
    '                    <Border x:Name="AuthBadge" HorizontalAlignment="Right" VerticalAlignment="Center" MinWidth="24" Height="20" CornerRadius="10" Padding="6,0" Background="{StaticResource Accent}">' + sLineBreak +
    '                      <TextBlock x:Name="AuthBadgeText" FontSize="11" FontWeight="SemiBold" Foreground="#FFFFFF" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavExercises" Style="{StaticResource NavItem}" Tag="4" AutomationProperties.Name="Exercises">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="ExercisesLabel" Text="Exercises" Style="{StaticResource NavText}" Margin="34,0,0,0" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <TextBlock x:Name="ManageHeader" Text="MANAGEMENT" Style="{StaticResource Section}" />' + sLineBreak +
    '                <Button x:Name="NavBilling" Style="{StaticResource NavItem}" Tag="5" AutomationProperties.Name="Billing">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="BillingLabel" Text="Billing" Style="{StaticResource NavText}" Margin="34,0,0,0" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="NavSettings" Style="{StaticResource NavItem}" Tag="6" AutomationProperties.Name="Settings">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '                    <TextBlock x:Name="SettingsLabel" Text="Settings" Style="{StaticResource NavText}" Margin="34,0,0,0" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </ScrollViewer>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <Button x:Name="ExpandButton" Grid.Row="3" Style="{StaticResource NavItem}" Visibility="Collapsed" AutomationProperties.Name="Expand the sidebar" ToolTipService.ToolTip="Expand the sidebar">' + sLineBreak +
    '            <FontIcon Glyph="" Style="{StaticResource NavIcon}" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <Border x:Name="CapacityCard" Grid.Row="3" CornerRadius="18" Padding="16,14" Background="{StaticResource AccentGradient}" BorderBrush="#40FFFFFF" BorderThickness="1">' + sLineBreak +
    '            <StackPanel Spacing="6">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="14" Foreground="#FFFFFF" />' + sLineBreak +
    '                <TextBlock Text="This week" FontSize="13" FontWeight="SemiBold" Foreground="#FFFFFF" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="CapacityText" FontSize="12" Foreground="#E6FFFFFF" TextWrapping="Wrap" />' + sLineBreak +
    '              <ProgressBar x:Name="CapacityBar" Maximum="100" Value="84" Foreground="#FFFFFF" Background="#40FFFFFF" Margin="0,4,0,0" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '' + sLineBreak +
    '          ' + sLineBreak +
    '          <Border x:Name="UserCard" Grid.Row="4" Style="{StaticResource Inner}" Padding="10" CornerRadius="18">' + sLineBreak +
    '            <Grid ColumnSpacing="10">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border Style="{StaticResource Avatar}">' + sLineBreak +
    '                <TextBlock Text="SL" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <StackPanel x:Name="UserText" Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Dr. Sara Lindqvist" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                <TextBlock Text="Physiotherapist, clinic lead" FontSize="11" Foreground="{StaticResource FaintBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Grid Grid.Column="1">' + sLineBreak +
    '        <Grid.RowDefinitions>' + sLineBreak +
    '          <RowDefinition Height="44" />' + sLineBreak +
    '          <RowDefinition Height="*" />' + sLineBreak +
    '        </Grid.RowDefinitions>' + sLineBreak +
    '        <Grid x:Name="DragRegion" Background="Transparent">' + sLineBreak +
    '          <TextBlock x:Name="WindowCaption" Text="Stride Physio  -  Harbour Street clinic" FontSize="12" Foreground="{StaticResource FaintBrush}" VerticalAlignment="Center" Margin="28,0,0,0" />' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '        <Frame x:Name="ContentFrame" Grid.Row="1" Padding="26,0,26,18" />' + sLineBreak +
    '' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="Toast" Grid.Row="1" HorizontalAlignment="Right" VerticalAlignment="Bottom" Margin="0,0,30,30" Width="340" Style="{StaticResource Glass}" Background="{StaticResource GlassStrong' +
    'Brush}" Padding="16,14" CornerRadius="18" IsHitTestVisible="False">' + sLineBreak +
    '          <Grid ColumnSpacing="12">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Border Style="{StaticResource Avatar}" Width="40" Height="40" CornerRadius="20">' + sLineBreak +
    '              <TextBlock x:Name="ToastInitials" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '            <StackPanel Grid.Column="1" VerticalAlignment="Center" Spacing="2">' + sLineBreak +
    '              <TextBlock x:Name="ToastTitle" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '              <TextBlock x:Name="ToastText" FontSize="12" Foreground="{StaticResource MutedBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '  </Grid>' + sLineBreak;
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Root:TWinUIGrid;F:SolidBase:TWinUIRectangle;F:TintBase:TWinUIRectangle;F:Atmosphere:TWinUIGrid;F:Orb3:TWinUIEllipse;F:Orb1:TWinUIEllipse;F:Orb2:TWinUIEllipse;F:Orb4:TWinUIEllipse;F:Beam1:TWinUIRecta' +
    'ngle;F:Beam2:TWinUIRectangle;F:Beam3:TWinUIRectangle;F:Sidebar:TWinUIBorder;F:BrandRow:TWinUIGrid;F:LogoButton:TWinUIButton;F:BrandText:TWinUIStackPanel;F:CollapseButton:TWinUIButton;F:CollapseGlyph:T' +
    'WinUIFontIcon;F:SearchBox:TWinUIAutoSuggestBox;F:SearchIconButton:TWinUIButton;F:NavArea:TWinUIGrid;F:Pill:TWinUIBorder;F:NavPanel:TWinUIStackPanel;F:ClinicHeader:TWinUITextBlock;F:NavOverview:TWinUIB' +
    'utton;F:OverviewLabel:TWinUITextBlock;F:NavSchedule:TWinUIButton;F:ScheduleLabel:TWinUITextBlock;F:TodayCount:TWinUITextBlock;F:NavPatients:TWinUIButton;F:PatientsLabel:TWinUITextBlock;F:PatientsChevr' +
    'on:TWinUIFontIcon;F:PatientsSub:TWinUIGrid;F:SubActive:TWinUIButton;F:SubDot0:TWinUIEllipse;F:SubWaiting:TWinUIButton;F:SubDot1:TWinUIEllipse;F:SubDischarged:TWinUIButton;F:SubDot2:TWinUIEllipse;F:Nav' +
    'Authorizations:TWinUIButton;F:AuthDot:TWinUIBorder;F:AuthorizationsLabel:TWinUITextBlock;F:AuthBadge:TWinUIBorder;F:AuthBadgeText:TWinUITextBlock;F:NavExercises:TWinUIButton;F:ExercisesLabel:TWinUITex' +
    'tBlock;F:ManageHeader:TWinUITextBlock;F:NavBilling:TWinUIButton;F:BillingLabel:TWinUITextBlock;F:NavSettings:TWinUIButton;F:SettingsLabel:TWinUITextBlock;F:ExpandButton:TWinUIButton;F:CapacityCard:TWi' +
    'nUIBorder;F:CapacityText:TWinUITextBlock;F:CapacityBar:TWinUIProgressBar;F:UserCard:TWinUIBorder;F:UserText:TWinUIStackPanel;F:DragRegion:TWinUIGrid;F:WindowCaption:TWinUITextBlock;F:ContentFrame:TWin' +
    'UIPageFrame;F:Toast:TWinUIBorder;F:ToastInitials:TWinUITextBlock;F:ToastTitle:TWinUITextBlock;F:ToastText:TWinUITextBlock;E:CollapseButton.Click=CollapseClick;E:ExpandButton.Click=CollapseClick;E:Logo' +
    'Button.Click=LogoClick;E:NavAuthorizations.Click=NavClick;E:NavBilling.Click=NavClick;E:NavExercises.Click=NavClick;E:NavOverview.Click=NavClick;E:NavPatients.Click=NavClick;E:NavSchedule.Click=NavCli' +
    'ck;E:NavSettings.Click=NavClick;E:Root.Loaded=RootLoaded;E:SearchBox.QuerySubmitted=SearchSubmitted;E:SearchBox.TextChanged=SearchTextChanged;E:SearchIconButton.Click=SearchIconClick;E:SubActive.Click' +
    '=SubClick;E:SubDischarged.Click=SubClick;E:SubWaiting.Click=SubClick';
  {$ENDIF}

constructor TMainWindowBase.Create;
begin
  inherited;
  // MainWindow.xaml(1): <Window> attributes
  Title := 'Stride Physio';
  Width := 1440;
  Height := 900;
  MinWidth := 1180;
  MinHeight := 720;
  Backdrop := TWinUIBackdrop.Acrylic;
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
  SolidBase := FindElement<TWinUIRectangle>('SolidBase');
  TintBase := FindElement<TWinUIRectangle>('TintBase');
  Atmosphere := FindElement<TWinUIGrid>('Atmosphere');
  Orb3 := FindElement<TWinUIEllipse>('Orb3');
  Orb1 := FindElement<TWinUIEllipse>('Orb1');
  Orb2 := FindElement<TWinUIEllipse>('Orb2');
  Orb4 := FindElement<TWinUIEllipse>('Orb4');
  Beam1 := FindElement<TWinUIRectangle>('Beam1');
  Beam2 := FindElement<TWinUIRectangle>('Beam2');
  Beam3 := FindElement<TWinUIRectangle>('Beam3');
  Sidebar := FindElement<TWinUIBorder>('Sidebar');
  BrandRow := FindElement<TWinUIGrid>('BrandRow');
  LogoButton := FindElement<TWinUIButton>('LogoButton');
  BrandText := FindElement<TWinUIStackPanel>('BrandText');
  CollapseButton := FindElement<TWinUIButton>('CollapseButton');
  CollapseGlyph := FindElement<TWinUIFontIcon>('CollapseGlyph');
  SearchBox := FindElement<TWinUIAutoSuggestBox>('SearchBox');
  SearchIconButton := FindElement<TWinUIButton>('SearchIconButton');
  NavArea := FindElement<TWinUIGrid>('NavArea');
  Pill := FindElement<TWinUIBorder>('Pill');
  NavPanel := FindElement<TWinUIStackPanel>('NavPanel');
  ClinicHeader := FindElement<TWinUITextBlock>('ClinicHeader');
  NavOverview := FindElement<TWinUIButton>('NavOverview');
  OverviewLabel := FindElement<TWinUITextBlock>('OverviewLabel');
  NavSchedule := FindElement<TWinUIButton>('NavSchedule');
  ScheduleLabel := FindElement<TWinUITextBlock>('ScheduleLabel');
  TodayCount := FindElement<TWinUITextBlock>('TodayCount');
  NavPatients := FindElement<TWinUIButton>('NavPatients');
  PatientsLabel := FindElement<TWinUITextBlock>('PatientsLabel');
  PatientsChevron := FindElement<TWinUIFontIcon>('PatientsChevron');
  PatientsSub := FindElement<TWinUIGrid>('PatientsSub');
  SubActive := FindElement<TWinUIButton>('SubActive');
  SubDot0 := FindElement<TWinUIEllipse>('SubDot0');
  SubWaiting := FindElement<TWinUIButton>('SubWaiting');
  SubDot1 := FindElement<TWinUIEllipse>('SubDot1');
  SubDischarged := FindElement<TWinUIButton>('SubDischarged');
  SubDot2 := FindElement<TWinUIEllipse>('SubDot2');
  NavAuthorizations := FindElement<TWinUIButton>('NavAuthorizations');
  AuthDot := FindElement<TWinUIBorder>('AuthDot');
  AuthorizationsLabel := FindElement<TWinUITextBlock>('AuthorizationsLabel');
  AuthBadge := FindElement<TWinUIBorder>('AuthBadge');
  AuthBadgeText := FindElement<TWinUITextBlock>('AuthBadgeText');
  NavExercises := FindElement<TWinUIButton>('NavExercises');
  ExercisesLabel := FindElement<TWinUITextBlock>('ExercisesLabel');
  ManageHeader := FindElement<TWinUITextBlock>('ManageHeader');
  NavBilling := FindElement<TWinUIButton>('NavBilling');
  BillingLabel := FindElement<TWinUITextBlock>('BillingLabel');
  NavSettings := FindElement<TWinUIButton>('NavSettings');
  SettingsLabel := FindElement<TWinUITextBlock>('SettingsLabel');
  ExpandButton := FindElement<TWinUIButton>('ExpandButton');
  CapacityCard := FindElement<TWinUIBorder>('CapacityCard');
  CapacityText := FindElement<TWinUITextBlock>('CapacityText');
  CapacityBar := FindElement<TWinUIProgressBar>('CapacityBar');
  UserCard := FindElement<TWinUIBorder>('UserCard');
  UserText := FindElement<TWinUIStackPanel>('UserText');
  DragRegion := FindElement<TWinUIGrid>('DragRegion');
  WindowCaption := FindElement<TWinUITextBlock>('WindowCaption');
  ContentFrame := FindElement<TWinUIPageFrame>('ContentFrame');
  Toast := FindElement<TWinUIBorder>('Toast');
  ToastInitials := FindElement<TWinUITextBlock>('ToastInitials');
  ToastTitle := FindElement<TWinUITextBlock>('ToastTitle');
  ToastText := FindElement<TWinUITextBlock>('ToastText');
  // Event wiring
  // MainWindow.xaml(13): Loaded="RootLoaded"
  Root.OnLoaded := TWinUIRoutedEventHandler(PublishedMethod('RootLoaded'));
  // MainWindow.xaml(324): Click="LogoClick"
  LogoButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('LogoClick'));
  // MainWindow.xaml(334): Click="CollapseClick"
  CollapseButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('CollapseClick'));
  // MainWindow.xaml(342): QuerySubmitted="SearchSubmitted"
  SearchBox.OnQuerySubmitted := TWinUIAutoSuggestBoxQuerySubmittedEventHandler(PublishedMethod('SearchSubmitted'));
  // MainWindow.xaml(342): TextChanged="SearchTextChanged"
  SearchBox.OnTextChanged := TWinUIAutoSuggestBoxTextChangedEventHandler(PublishedMethod('SearchTextChanged'));
  // MainWindow.xaml(353): Click="SearchIconClick"
  SearchIconButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SearchIconClick'));
  // MainWindow.xaml(366): Click="NavClick"
  NavOverview.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(372): Click="NavClick"
  NavSchedule.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(379): Click="NavClick"
  NavPatients.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(389): Click="SubClick"
  SubActive.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SubClick'));
  // MainWindow.xaml(395): Click="SubClick"
  SubWaiting.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SubClick'));
  // MainWindow.xaml(401): Click="SubClick"
  SubDischarged.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SubClick'));
  // MainWindow.xaml(409): Click="NavClick"
  NavAuthorizations.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(421): Click="NavClick"
  NavExercises.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(428): Click="NavClick"
  NavBilling.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(434): Click="NavClick"
  NavSettings.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NavClick'));
  // MainWindow.xaml(445): Click="CollapseClick"
  ExpandButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('CollapseClick'));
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
