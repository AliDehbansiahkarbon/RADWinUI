unit OverviewPage.Xaml;

{
  TOverviewPageBase: base class of the page TOverviewPage, generated from OverviewPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change OverviewPage.xaml or the published handlers of TOverviewPage
  in OverviewPage.pas; the build regenerates this unit.

  Fields      one per x:Name element, in XAML order
  Create      loads the page, fills the fields, wires the events
  Comments    name the XAML line each item comes from
}

interface

uses
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Pages;

type
  // Published handlers of the descendant are found by name (MethodAddress)
  {$M+}
  TOverviewPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;                   // OverviewPage.xaml(221) <Grid>
    GreetingText: TWinUITextBlock;        // OverviewPage.xaml(227) <TextBlock>
    DateText: TWinUITextBlock;            // OverviewPage.xaml(228) <TextBlock>
    MonthText: TWinUITextBlock;           // OverviewPage.xaml(234) <TextBlock>
    NewVisitButton: TWinUIButton;         // OverviewPage.xaml(237) <Button>
    RevenueCard: TWinUIBorder;            // OverviewPage.xaml(254) <Border>
    RevenuePill: TWinUIBorder;            // OverviewPage.xaml(258) <Border>
    RevenueDelta: TWinUITextBlock;        // OverviewPage.xaml(259) <TextBlock>
    RevenueValue: TWinUITextBlock;        // OverviewPage.xaml(263) <TextBlock>
    SessionsCard: TWinUIBorder;           // OverviewPage.xaml(266) <Border>
    HereText: TWinUITextBlock;            // OverviewPage.xaml(271) <TextBlock>
    SessionsValue: TWinUITextBlock;       // OverviewPage.xaml(275) <TextBlock>
    PatientsCard: TWinUIBorder;           // OverviewPage.xaml(278) <Border>
    WaitingText: TWinUITextBlock;         // OverviewPage.xaml(283) <TextBlock>
    PatientsValue: TWinUITextBlock;       // OverviewPage.xaml(287) <TextBlock>
    AuthCard: TWinUIBorder;               // OverviewPage.xaml(290) <Border>
    ReviewLink: TWinUIHyperlinkButton;    // OverviewPage.xaml(294) <HyperlinkButton>
    AuthLabel: TWinUITextBlock;           // OverviewPage.xaml(297) <TextBlock>
    AuthValue: TWinUITextBlock;           // OverviewPage.xaml(298) <TextBlock>
    ChartCard: TWinUIBorder;              // OverviewPage.xaml(309) <Border>
    ChartHint: TWinUITextBlock;           // OverviewPage.xaml(318) <TextBlock>
    PeakText: TWinUITextBlock;            // OverviewPage.xaml(323) <TextBlock>
    Chart: TWinUIGrid;                    // OverviewPage.xaml(327) <Grid>
    Val0: TWinUITextBlock;                // OverviewPage.xaml(343) <TextBlock>
    Bar0: TWinUIBorder;                   // OverviewPage.xaml(344) <Border>
    Day0: TWinUITextBlock;                // OverviewPage.xaml(345) <TextBlock>
    Val1: TWinUITextBlock;                // OverviewPage.xaml(348) <TextBlock>
    Bar1: TWinUIBorder;                   // OverviewPage.xaml(349) <Border>
    Day1: TWinUITextBlock;                // OverviewPage.xaml(350) <TextBlock>
    Val2: TWinUITextBlock;                // OverviewPage.xaml(353) <TextBlock>
    Bar2: TWinUIBorder;                   // OverviewPage.xaml(354) <Border>
    Day2: TWinUITextBlock;                // OverviewPage.xaml(355) <TextBlock>
    Val3: TWinUITextBlock;                // OverviewPage.xaml(358) <TextBlock>
    Bar3: TWinUIBorder;                   // OverviewPage.xaml(359) <Border>
    Day3: TWinUITextBlock;                // OverviewPage.xaml(360) <TextBlock>
    Val4: TWinUITextBlock;                // OverviewPage.xaml(363) <TextBlock>
    Bar4: TWinUIBorder;                   // OverviewPage.xaml(364) <Border>
    Day4: TWinUITextBlock;                // OverviewPage.xaml(365) <TextBlock>
    Val5: TWinUITextBlock;                // OverviewPage.xaml(368) <TextBlock>
    Bar5: TWinUIBorder;                   // OverviewPage.xaml(369) <Border>
    Day5: TWinUITextBlock;                // OverviewPage.xaml(370) <TextBlock>
    Val6: TWinUITextBlock;                // OverviewPage.xaml(373) <TextBlock>
    Bar6: TWinUIBorder;                   // OverviewPage.xaml(374) <Border>
    Day6: TWinUITextBlock;                // OverviewPage.xaml(375) <TextBlock>
    Val7: TWinUITextBlock;                // OverviewPage.xaml(378) <TextBlock>
    Bar7: TWinUIBorder;                   // OverviewPage.xaml(379) <Border>
    Day7: TWinUITextBlock;                // OverviewPage.xaml(380) <TextBlock>
    Val8: TWinUITextBlock;                // OverviewPage.xaml(383) <TextBlock>
    Bar8: TWinUIBorder;                   // OverviewPage.xaml(384) <Border>
    Day8: TWinUITextBlock;                // OverviewPage.xaml(385) <TextBlock>
    Val9: TWinUITextBlock;                // OverviewPage.xaml(388) <TextBlock>
    Bar9: TWinUIBorder;                   // OverviewPage.xaml(389) <Border>
    Day9: TWinUITextBlock;                // OverviewPage.xaml(390) <TextBlock>
    Val10: TWinUITextBlock;               // OverviewPage.xaml(393) <TextBlock>
    Bar10: TWinUIBorder;                  // OverviewPage.xaml(394) <Border>
    Day10: TWinUITextBlock;               // OverviewPage.xaml(395) <TextBlock>
    Val11: TWinUITextBlock;               // OverviewPage.xaml(398) <TextBlock>
    Bar11: TWinUIBorder;                  // OverviewPage.xaml(399) <Border>
    Day11: TWinUITextBlock;               // OverviewPage.xaml(400) <TextBlock>
    GoalsCard: TWinUIBorder;              // OverviewPage.xaml(406) <Border>
    Ring: TWinUICanvas;                   // OverviewPage.xaml(415) <Canvas>
    RingTrack: TWinUIPolyline;            // OverviewPage.xaml(416) <Polyline>
    RingArc: TWinUIPolyline;              // OverviewPage.xaml(417) <Polyline>
    GoalsPercent: TWinUITextBlock;        // OverviewPage.xaml(420) <TextBlock>
    GoalsText: TWinUITextBlock;           // OverviewPage.xaml(421) <TextBlock>
    ReachedCount: TWinUITextBlock;        // OverviewPage.xaml(430) <TextBlock>
    WorkingCount: TWinUITextBlock;        // OverviewPage.xaml(437) <TextBlock>
    NextCard: TWinUIBorder;               // OverviewPage.xaml(450) <Border>
    ScheduleLink: TWinUIHyperlinkButton;  // OverviewPage.xaml(454) <HyperlinkButton>
    NoneText: TWinUITextBlock;            // OverviewPage.xaml(457) <TextBlock>
    NextList: TWinUIItemsControl;         // OverviewPage.xaml(458) <ItemsControl>
    TeamCard: TWinUIBorder;               // OverviewPage.xaml(494) <Border>
    TeamList: TWinUIItemsControl;         // OverviewPage.xaml(497) <ItemsControl>
    DoneText: TWinUITextBlock;            // OverviewPage.xaml(522) <TextBlock>
    DoneBar: TWinUIProgressBar;           // OverviewPage.xaml(524) <ProgressBar>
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
  // OverviewPage.xaml(1): the page; event attributes became the
  // wiring below, x:Class, x:DataType and RADWinUI attributes are removed
  PageXaml =
    '<Page xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml">' + sLineBreak +
    '  ' + sLineBreak +
    '  <Page.Resources>' + sLineBreak +
    '    <ResourceDictionary>' + sLineBreak +
    '      ' + sLineBreak +
    '      <AcrylicBrush x:Key="GlassBrush" TintColor="#14161B" TintOpacity="0.42" TintLuminosityOpacity="0.38" FallbackColor="#E6181A20" />' + sLineBreak +
    '      <AcrylicBrush x:Key="GlassStrongBrush" TintColor="#111318" TintOpacity="0.6" TintLuminosityOpacity="0.5" FallbackColor="#F2131519" />' + sLineBreak +
    '      <LinearGradientBrush x:Key="GlassRimBrush" StartPoint="0,0" EndPoint="0.35,1">' + sLineBreak +
    '        <GradientStop Color="#52FFFFFF" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#17FFFFFF" Offset="0.35" />' + sLineBreak +
    '        <GradientStop Color="#08FFFFFF" Offset="0.7" />' + sLineBreak +
    '        <GradientStop Color="#1FFFFFFF" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      <SolidColorBrush x:Key="InnerBrush" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InnerRimBrush" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="LineBrush" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextBrush" Color="#F2FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="MutedBrush" Color="#A6FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="FaintBrush" Color="#66FFFFFF" />' + sLineBreak +
    '      ' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink0D" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink14" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink1A" Color="#1AFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink1F" Color="#1FFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink26" Color="#26FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink33" Color="#33FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink73" Color="#73FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink80" Color="#80FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink8C" Color="#8CFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink99" Color="#99FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InkA6" Color="#A6FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InkCC" Color="#CCFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InkE6" Color="#E6FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InkF2" Color="#F2FFFFFF" />' + sLineBreak +
    '      ' + sLineBreak +
    '      <SolidColorBrush x:Key="SlotBrush" Color="#E61C1E25" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Accent" Color="#F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentSoft" Color="#38F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentFaint" Color="#1CF0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentLight" Color="#FF8A78" />' + sLineBreak +
    '      <LinearGradientBrush x:Key="AccentGradient" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '        <GradientStop Color="#FF8A78" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#F0443A" Offset="0.5" />' + sLineBreak +
    '        <GradientStop Color="#B81E2B" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      <LinearGradientBrush x:Key="BarBrush" StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '        <GradientStop Color="#F0443A" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#B3B81E2B" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      <LinearGradientBrush x:Key="HotBarBrush" StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '        <GradientStop Color="#FFFFFFFF" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#F0443A" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      <LinearGradientBrush x:Key="RingBrush" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '        <GradientStop Color="#FF8A78" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#F0443A" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      <SolidColorBrush x:Key="GoodBrush" Color="#4ADE9A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="GoodSoftBrush" Color="#244ADE9A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="WarnBrush" Color="#F5B84A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="WarnSoftBrush" Color="#24F5B84A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InfoBrush" Color="#8CC2FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InfoSoftBrush" Color="#248CC2FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="MutedSoftBrush" Color="#14FFFFFF" />' + sLineBreak +
    '      ' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBackground" Color="#F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBackgroundPointerOver" Color="#FF8A78" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBackgroundPressed" Color="#B81E2B" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonForeground" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonForegroundPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonForegroundPressed" Color="#E6FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBorderBrush" Color="#33FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBorderBrushPointerOver" Color="#4DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBorderBrushPressed" Color="#1AFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBackground" Color="#0FFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBackgroundPointerOver" Color="#1CFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBackgroundPressed" Color="#0AFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBorderBrush" Color="#1AFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBorderBrushPointerOver" Color="#29FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBorderBrushPressed" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchFillOn" Color="#F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchFillOnPointerOver" Color="#FF8A78" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchFillOnPressed" Color="#B81E2B" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderTrackValueFill" Color="#F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderTrackValueFillPointerOver" Color="#FF8A78" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderTrackValueFillPressed" Color="#B81E2B" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderThumbBackground" Color="#F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderThumbBackgroundPointerOver" Color="#FF8A78" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackground" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundPointerOver" Color="#1AFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundChecked" Color="#F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPointerOver" Color="#FF8A78" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPressed" Color="#B81E2B" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonForegroundChecked" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonForegroundCheckedPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBorderBrush" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBorderBrushChecked" Color="#33FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundSelected" Color="#2EF0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPointerOver" Color="#3DF0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPressed" Color="#24F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemSelectionIndicatorBrush" Color="#F0443A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundPointerOver" Color="#0FFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBackground" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBackgroundPointerOver" Color="#17FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBackgroundFocused" Color="#59000000" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBorderBrush" Color="#1AFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBorderBrushPointerOver" Color="#2EFFFFFF" />' + sLineBreak +
    '      <Style x:Key="Glass" TargetType="Border">' + sLineBreak +
    '        <Setter Property="Background" Value="{StaticResource GlassBrush}" />' + sLineBreak +
    '        <Setter Property="BorderBrush" Value="{StaticResource GlassRimBrush}" />' + sLineBreak +
    '        <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="22" />' + sLineBreak +
    '        <Setter Property="Padding" Value="22,20" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Inner" TargetType="Border">' + sLineBreak +
    '        <Setter Property="Background" Value="{StaticResource InnerBrush}" />' + sLineBreak +
    '        <Setter Property="BorderBrush" Value="{StaticResource InnerRimBrush}" />' + sLineBreak +
    '        <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="14" />' + sLineBreak +
    '        <Setter Property="Padding" Value="14,12" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="PageTitle" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="30" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="CardTitle" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="16" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Label" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="13" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource MutedBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Caption" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource FaintBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Value" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="30" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Disc" TargetType="Border">' + sLineBreak +
    '        <Setter Property="Width" Value="36" />' + sLineBreak +
    '        <Setter Property="Height" Value="36" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="11" />' + sLineBreak +
    '        <Setter Property="Background" Value="{StaticResource AccentSoft}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="DiscIcon" TargetType="FontIcon">' + sLineBreak +
    '        <Setter Property="FontSize" Value="16" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource AccentLight}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Avatar" TargetType="Border">' + sLineBreak +
    '        <Setter Property="Width" Value="36" />' + sLineBreak +
    '        <Setter Property="Height" Value="36" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="18" />' + sLineBreak +
    '        <Setter Property="Background" Value="{StaticResource AccentGradient}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="AvatarText" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="#FFFFFF" />' + sLineBreak +
    '        <Setter Property="HorizontalAlignment" Value="Center" />' + sLineBreak +
    '        <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Pill" TargetType="Border">' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="10" />' + sLineBreak +
    '        <Setter Property="Padding" Value="9,3" />' + sLineBreak +
    '        <Setter Property="HorizontalAlignment" Value="Left" />' + sLineBreak +
    '        <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="PillText" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Chip" TargetType="ToggleButton">' + sLineBreak +
    '        <Setter Property="Padding" Value="14,6" />' + sLineBreak +
    '        <Setter Property="MinHeight" Value="32" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '        <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Primary" TargetType="Button" BasedOn="{StaticResource AccentButtonStyle}">' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '        <Setter Property="Padding" Value="16,9" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Ghost" TargetType="Button">' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '        <Setter Property="Padding" Value="14,8" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Round" TargetType="Button">' + sLineBreak +
    '        <Setter Property="Width" Value="38" />' + sLineBreak +
    '        <Setter Property="Height" Value="38" />' + sLineBreak +
    '        <Setter Property="Padding" Value="0" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="19" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '    </ResourceDictionary>' + sLineBreak +
    '  </Page.Resources>' + sLineBreak +
    '' + sLineBreak +
    '  <ScrollViewer>' + sLineBreak +
    '    <Grid RowSpacing="16" Padding="0,2,0,8">' + sLineBreak +
    '      <Grid.RowDefinitions>' + sLineBreak +
    '        <RowDefinition Height="Auto" />' + sLineBreak +
    '        <RowDefinition Height="Auto" />' + sLineBreak +
    '        <RowDefinition Height="Auto" />' + sLineBreak +
    '        <RowDefinition Height="Auto" />' + sLineBreak +
    '      </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Grid x:Name="Header" ColumnSpacing="12">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        <StackPanel Spacing="2">' + sLineBreak +
    '          <TextBlock x:Name="GreetingText" Style="{StaticResource PageTitle}" Text="Good morning, Sara" />' + sLineBreak +
    '          <TextBlock x:Name="DateText" Style="{StaticResource Label}" FontSize="14" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '        <StackPanel Grid.Column="1" Orientation="Horizontal" Spacing="10" VerticalAlignment="Center">' + sLineBreak +
    '          <Border Style="{StaticResource Inner}" Padding="12,8" CornerRadius="12">' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '              <FontIcon Glyph="" FontSize="13" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="MonthText" FontSize="13" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <Button x:Name="NewVisitButton" Style="{StaticResource Primary}" AutomationProperties.Name="New appointment">' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '              <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '              <TextBlock Text="New appointment" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Button>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Grid Grid.Row="1" ColumnSpacing="16">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition />' + sLineBreak +
    '          <ColumnDefinition />' + sLineBreak +
    '          <ColumnDefinition />' + sLineBreak +
    '          <ColumnDefinition />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        <Border x:Name="RevenueCard" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="8">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <Border Style="{StaticResource Disc}" HorizontalAlignment="Left"><FontIcon Style="{StaticResource DiscIcon}" Glyph="" /></Border>' + sLineBreak +
    '              <Border x:Name="RevenuePill" Style="{StaticResource Pill}" Background="{StaticResource GoodSoftBrush}" HorizontalAlignment="Right">' + sLineBreak +
    '                <TextBlock x:Name="RevenueDelta" Style="{StaticResource PillText}" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <TextBlock Style="{StaticResource Label}" Text="Revenue this month" />' + sLineBreak +
    '            <TextBlock x:Name="RevenueValue" Style="{StaticResource Value}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <Border x:Name="SessionsCard" Grid.Column="1" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="8">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <Border Style="{StaticResource Disc}" HorizontalAlignment="Left"><FontIcon Style="{StaticResource DiscIcon}" Glyph="" /></Border>' + sLineBreak +
    '              <Border Style="{StaticResource Pill}" Background="{StaticResource InfoSoftBrush}" HorizontalAlignment="Right">' + sLineBreak +
    '                <TextBlock x:Name="HereText" Style="{StaticResource PillText}" Foreground="{StaticResource InfoBrush}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <TextBlock Style="{StaticResource Label}" Text="Sessions today" />' + sLineBreak +
    '            <TextBlock x:Name="SessionsValue" Style="{StaticResource Value}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <Border x:Name="PatientsCard" Grid.Column="2" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="8">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <Border Style="{StaticResource Disc}" HorizontalAlignment="Left"><FontIcon Style="{StaticResource DiscIcon}" Glyph="" /></Border>' + sLineBreak +
    '              <Border Style="{StaticResource Pill}" Background="{StaticResource WarnSoftBrush}" HorizontalAlignment="Right">' + sLineBreak +
    '                <TextBlock x:Name="WaitingText" Style="{StaticResource PillText}" Foreground="{StaticResource WarnBrush}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <TextBlock Style="{StaticResource Label}" Text="Patients in treatment" />' + sLineBreak +
    '            <TextBlock x:Name="PatientsValue" Style="{StaticResource Value}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <Border x:Name="AuthCard" Grid.Column="3" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="8">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <Border Style="{StaticResource Disc}" HorizontalAlignment="Left"><FontIcon Style="{StaticResource DiscIcon}" Glyph="" /></Border>' + sLineBreak +
    '              <HyperlinkButton x:Name="ReviewLink" Content="Review" HorizontalAlignment="Right" Padding="6,2" FontSize="12" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <TextBlock x:Name="AuthLabel" Style="{StaticResource Label}" Text="Authorizations to renew" />' + sLineBreak +
    '            <TextBlock x:Name="AuthValue" Style="{StaticResource Value}" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Grid Grid.Row="2" ColumnSpacing="16">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="2.1*" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        <Border x:Name="ChartCard" Style="{StaticResource Glass}">' + sLineBreak +
    '          <Grid RowSpacing="14">' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="*" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <StackPanel>' + sLineBreak +
    '                <TextBlock Style="{StaticResource CardTitle}" Text="Sessions per day" />' + sLineBreak +
    '                <TextBlock x:Name="ChartHint" Style="{StaticResource Caption}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <Border Style="{StaticResource Pill}" Background="{StaticResource GoodSoftBrush}" HorizontalAlignment="Right" VerticalAlignment="Top" Padding="10,4">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                  <FontIcon Glyph="" FontSize="11" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="PeakText" Style="{StaticResource PillText}" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Grid x:Name="Chart" Grid.Row="1" Height="196" ColumnSpacing="6">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel Grid.Column="0" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val0" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar0" Width="30" Height="60" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day0" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="1" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val1" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar1" Width="30" Height="97" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day1" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="2" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val2" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar2" Width="30" Height="134" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day2" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="3" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val3" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar3" Width="30" Height="61" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day3" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="4" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val4" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar4" Width="30" Height="98" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day4" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="5" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val5" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar5" Width="30" Height="135" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day5" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="6" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val6" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar6" Width="30" Height="62" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day6" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="7" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val7" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar7" Width="30" Height="99" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day7" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="8" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val8" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar8" Width="30" Height="136" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day8" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="9" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val9" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar9" Width="30" Height="63" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day9" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="10" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val10" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar10" Width="30" Height="100" CornerRadius="9,9,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day10" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="11" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="Val11" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="Bar11" Width="30" Height="137" CornerRadius="9,9,5,5" Background="{StaticResource HotBarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="Day11" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '' + sLineBreak +
    '        <Border x:Name="GoalsCard" Grid.Column="1" Style="{StaticResource Glass}">' + sLineBreak +
    '          <Grid RowSpacing="12">' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="*" />' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <TextBlock Style="{StaticResource CardTitle}" Text="Treatment goals" />' + sLineBreak +
    '            <Grid Grid.Row="1" Width="176" Height="176" HorizontalAlignment="Center" VerticalAlignment="Center">' + sLineBreak +
    '              <Canvas x:Name="Ring" Width="176" Height="176">' + sLineBreak +
    '                <Polyline x:Name="RingTrack" Stroke="{StaticResource Ink1A}" StrokeThickness="16" />' + sLineBreak +
    '                <Polyline x:Name="RingArc" Stroke="{StaticResource RingBrush}" StrokeThickness="16" StrokeStartLineCap="Round" StrokeEndLineCap="Round" StrokeLineJoin="Round" />' + sLineBreak +
    '              </Canvas>' + sLineBreak +
    '              <StackPanel HorizontalAlignment="Center" VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock x:Name="GoalsPercent" FontSize="38" FontWeight="SemiBold" HorizontalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock x:Name="GoalsText" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <StackPanel Grid.Row="2" Spacing="6">' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '                  <Ellipse Width="8" Height="8" Fill="{StaticResource Accent}" VerticalAlignment="Center" />' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Label}" Text="Goal reached or near" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <TextBlock x:Name="ReachedCount" HorizontalAlignment="Right" FontSize="13" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '                  <Ellipse Width="8" Height="8" Fill="{StaticResource Ink33}" VerticalAlignment="Center" />' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Label}" Text="Still working on it" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <TextBlock x:Name="WorkingCount" HorizontalAlignment="Right" FontSize="13" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Grid Grid.Row="3" ColumnSpacing="16">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="1.5*" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        <Border x:Name="NextCard" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="10">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <TextBlock Style="{StaticResource CardTitle}" Text="Next up today" />' + sLineBreak +
    '              <HyperlinkButton x:Name="ScheduleLink" Content="Open the schedule" HorizontalAlignment="Right" Padding="6,2" FontSize="12" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <TextBlock x:Name="NoneText" Style="{StaticResource Label}" Text="No more sessions today." Visibility="Collapsed" />' + sLineBreak +
    '            <ItemsControl x:Name="NextList">' + sLineBreak +
    '              <ItemsControl.ItemTemplate>' + sLineBreak +
    '                <DataTemplate>' + sLineBreak +
    '                  <Grid ColumnSpacing="14" Padding="0,5">' + sLineBreak +
    '                    <Grid.ColumnDefinitions>' + sLineBreak +
    '                      <ColumnDefinition Width="52" />' + sLineBreak +
    '                      <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                      <ColumnDefinition Width="*" />' + sLineBreak +
    '                      <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                    </Grid.ColumnDefinitions>' + sLineBreak +
    '                    <TextBlock Text="{Binding TimeText}" FontWeight="SemiBold" VerticalAlignment="Center" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '                    <Border Grid.Column="1" Width="34" Height="34" CornerRadius="17" Background="{StaticResource Ink1A}">' + sLineBreak +
    '                      <TextBlock Text="{Binding Initials}" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                    <StackPanel Grid.Column="2" VerticalAlignment="Center">' + sLineBreak +
    '                      <TextBlock Text="{Binding PatientName}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                      <TextBlock Text="{Binding Place}" FontSize="12" Foreground="{StaticResource Ink80}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                    <Grid Grid.Column="3" VerticalAlignment="Center">' + sLineBreak +
    '                      <Border CornerRadius="10" Padding="9,3" Background="{StaticResource GoodSoftBrush}" Visibility="{Binding IsCheckedIn, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                        <TextBlock Text="{Binding StatusText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                      <Border CornerRadius="10" Padding="9,3" Background="{StaticResource InfoSoftBrush}" Visibility="{Binding IsInSession, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                        <TextBlock Text="{Binding StatusText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource InfoBrush}" />' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                      <Border CornerRadius="10" Padding="9,3" Background="{StaticResource Ink14}" Visibility="{Binding IsConfirmed, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                        <TextBlock Text="{Binding StatusText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource InkA6}" />' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                    </Grid>' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </DataTemplate>' + sLineBreak +
    '              </ItemsControl.ItemTemplate>' + sLineBreak +
    '            </ItemsControl>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '' + sLineBreak +
    '        <Border x:Name="TeamCard" Grid.Column="1" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="10">' + sLineBreak +
    '            <TextBlock Style="{StaticResource CardTitle}" Text="Team on duty" />' + sLineBreak +
    '            <ItemsControl x:Name="TeamList">' + sLineBreak +
    '              <ItemsControl.ItemTemplate>' + sLineBreak +
    '                <DataTemplate>' + sLineBreak +
    '                  <Grid ColumnSpacing="12" Padding="0,5">' + sLineBreak +
    '                    <Grid.ColumnDefinitions>' + sLineBreak +
    '                      <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                      <ColumnDefinition Width="*" />' + sLineBreak +
    '                      <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                    </Grid.ColumnDefinitions>' + sLineBreak +
    '                    <Border Width="34" Height="34" CornerRadius="17" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                      <TextBlock Text="{Binding Initials}" FontSize="12" FontWeight="SemiBold" Foreground="#FFFFFF" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                    <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                      <TextBlock Text="{Binding Name}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                      <TextBlock Text="{Binding Role}" FontSize="12" Foreground="{StaticResource Ink80}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                    <TextBlock Grid.Column="2" Text="{Binding LoadText}" FontSize="12" Foreground="{StaticResource InkA6}" VerticalAlignment="Center" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </DataTemplate>' + sLineBreak +
    '              </ItemsControl.ItemTemplate>' + sLineBreak +
    '            </ItemsControl>' + sLineBreak +
    '            <Border Style="{StaticResource Inner}" Margin="0,6,0,0">' + sLineBreak +
    '              <StackPanel Spacing="8">' + sLineBreak +
    '                <Grid>' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Label}" Text="Today''s sessions done" />' + sLineBreak +
    '                  <TextBlock x:Name="DoneText" HorizontalAlignment="Right" FontSize="13" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <ProgressBar x:Name="DoneBar" Maximum="100" Value="40" Foreground="{StaticResource Accent}" Background="{StaticResource Ink1A}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '  </ScrollViewer>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:GreetingText:TWinUITextBlock;F:DateText:TWinUITextBlock;F:MonthText:TWinUITextBlock;F:NewVisitButton:TWinUIButton;F:RevenueCard:TWinUIBorder;F:RevenuePill:TWinUIBorder;F:RevenueD' +
    'elta:TWinUITextBlock;F:RevenueValue:TWinUITextBlock;F:SessionsCard:TWinUIBorder;F:HereText:TWinUITextBlock;F:SessionsValue:TWinUITextBlock;F:PatientsCard:TWinUIBorder;F:WaitingText:TWinUITextBlock;F:P' +
    'atientsValue:TWinUITextBlock;F:AuthCard:TWinUIBorder;F:ReviewLink:TWinUIHyperlinkButton;F:AuthLabel:TWinUITextBlock;F:AuthValue:TWinUITextBlock;F:ChartCard:TWinUIBorder;F:ChartHint:TWinUITextBlock;F:P' +
    'eakText:TWinUITextBlock;F:Chart:TWinUIGrid;F:Val0:TWinUITextBlock;F:Bar0:TWinUIBorder;F:Day0:TWinUITextBlock;F:Val1:TWinUITextBlock;F:Bar1:TWinUIBorder;F:Day1:TWinUITextBlock;F:Val2:TWinUITextBlock;F:' +
    'Bar2:TWinUIBorder;F:Day2:TWinUITextBlock;F:Val3:TWinUITextBlock;F:Bar3:TWinUIBorder;F:Day3:TWinUITextBlock;F:Val4:TWinUITextBlock;F:Bar4:TWinUIBorder;F:Day4:TWinUITextBlock;F:Val5:TWinUITextBlock;F:Ba' +
    'r5:TWinUIBorder;F:Day5:TWinUITextBlock;F:Val6:TWinUITextBlock;F:Bar6:TWinUIBorder;F:Day6:TWinUITextBlock;F:Val7:TWinUITextBlock;F:Bar7:TWinUIBorder;F:Day7:TWinUITextBlock;F:Val8:TWinUITextBlock;F:Bar8' +
    ':TWinUIBorder;F:Day8:TWinUITextBlock;F:Val9:TWinUITextBlock;F:Bar9:TWinUIBorder;F:Day9:TWinUITextBlock;F:Val10:TWinUITextBlock;F:Bar10:TWinUIBorder;F:Day10:TWinUITextBlock;F:Val11:TWinUITextBlock;F:Ba' +
    'r11:TWinUIBorder;F:Day11:TWinUITextBlock;F:GoalsCard:TWinUIBorder;F:Ring:TWinUICanvas;F:RingTrack:TWinUIPolyline;F:RingArc:TWinUIPolyline;F:GoalsPercent:TWinUITextBlock;F:GoalsText:TWinUITextBlock;F:R' +
    'eachedCount:TWinUITextBlock;F:WorkingCount:TWinUITextBlock;F:NextCard:TWinUIBorder;F:ScheduleLink:TWinUIHyperlinkButton;F:NoneText:TWinUITextBlock;F:NextList:TWinUIItemsControl;F:TeamCard:TWinUIBorder' +
    ';F:TeamList:TWinUIItemsControl;F:DoneText:TWinUITextBlock;F:DoneBar:TWinUIProgressBar;E:NewVisitButton.Click=NewVisitClick;E:ReviewLink.Click=ReviewClick;E:ScheduleLink.Click=ScheduleClick';
  {$ENDIF}

constructor TOverviewPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'OverviewPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TOverviewPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  GreetingText := FindElement<TWinUITextBlock>('GreetingText');
  DateText := FindElement<TWinUITextBlock>('DateText');
  MonthText := FindElement<TWinUITextBlock>('MonthText');
  NewVisitButton := FindElement<TWinUIButton>('NewVisitButton');
  RevenueCard := FindElement<TWinUIBorder>('RevenueCard');
  RevenuePill := FindElement<TWinUIBorder>('RevenuePill');
  RevenueDelta := FindElement<TWinUITextBlock>('RevenueDelta');
  RevenueValue := FindElement<TWinUITextBlock>('RevenueValue');
  SessionsCard := FindElement<TWinUIBorder>('SessionsCard');
  HereText := FindElement<TWinUITextBlock>('HereText');
  SessionsValue := FindElement<TWinUITextBlock>('SessionsValue');
  PatientsCard := FindElement<TWinUIBorder>('PatientsCard');
  WaitingText := FindElement<TWinUITextBlock>('WaitingText');
  PatientsValue := FindElement<TWinUITextBlock>('PatientsValue');
  AuthCard := FindElement<TWinUIBorder>('AuthCard');
  ReviewLink := FindElement<TWinUIHyperlinkButton>('ReviewLink');
  AuthLabel := FindElement<TWinUITextBlock>('AuthLabel');
  AuthValue := FindElement<TWinUITextBlock>('AuthValue');
  ChartCard := FindElement<TWinUIBorder>('ChartCard');
  ChartHint := FindElement<TWinUITextBlock>('ChartHint');
  PeakText := FindElement<TWinUITextBlock>('PeakText');
  Chart := FindElement<TWinUIGrid>('Chart');
  Val0 := FindElement<TWinUITextBlock>('Val0');
  Bar0 := FindElement<TWinUIBorder>('Bar0');
  Day0 := FindElement<TWinUITextBlock>('Day0');
  Val1 := FindElement<TWinUITextBlock>('Val1');
  Bar1 := FindElement<TWinUIBorder>('Bar1');
  Day1 := FindElement<TWinUITextBlock>('Day1');
  Val2 := FindElement<TWinUITextBlock>('Val2');
  Bar2 := FindElement<TWinUIBorder>('Bar2');
  Day2 := FindElement<TWinUITextBlock>('Day2');
  Val3 := FindElement<TWinUITextBlock>('Val3');
  Bar3 := FindElement<TWinUIBorder>('Bar3');
  Day3 := FindElement<TWinUITextBlock>('Day3');
  Val4 := FindElement<TWinUITextBlock>('Val4');
  Bar4 := FindElement<TWinUIBorder>('Bar4');
  Day4 := FindElement<TWinUITextBlock>('Day4');
  Val5 := FindElement<TWinUITextBlock>('Val5');
  Bar5 := FindElement<TWinUIBorder>('Bar5');
  Day5 := FindElement<TWinUITextBlock>('Day5');
  Val6 := FindElement<TWinUITextBlock>('Val6');
  Bar6 := FindElement<TWinUIBorder>('Bar6');
  Day6 := FindElement<TWinUITextBlock>('Day6');
  Val7 := FindElement<TWinUITextBlock>('Val7');
  Bar7 := FindElement<TWinUIBorder>('Bar7');
  Day7 := FindElement<TWinUITextBlock>('Day7');
  Val8 := FindElement<TWinUITextBlock>('Val8');
  Bar8 := FindElement<TWinUIBorder>('Bar8');
  Day8 := FindElement<TWinUITextBlock>('Day8');
  Val9 := FindElement<TWinUITextBlock>('Val9');
  Bar9 := FindElement<TWinUIBorder>('Bar9');
  Day9 := FindElement<TWinUITextBlock>('Day9');
  Val10 := FindElement<TWinUITextBlock>('Val10');
  Bar10 := FindElement<TWinUIBorder>('Bar10');
  Day10 := FindElement<TWinUITextBlock>('Day10');
  Val11 := FindElement<TWinUITextBlock>('Val11');
  Bar11 := FindElement<TWinUIBorder>('Bar11');
  Day11 := FindElement<TWinUITextBlock>('Day11');
  GoalsCard := FindElement<TWinUIBorder>('GoalsCard');
  Ring := FindElement<TWinUICanvas>('Ring');
  RingTrack := FindElement<TWinUIPolyline>('RingTrack');
  RingArc := FindElement<TWinUIPolyline>('RingArc');
  GoalsPercent := FindElement<TWinUITextBlock>('GoalsPercent');
  GoalsText := FindElement<TWinUITextBlock>('GoalsText');
  ReachedCount := FindElement<TWinUITextBlock>('ReachedCount');
  WorkingCount := FindElement<TWinUITextBlock>('WorkingCount');
  NextCard := FindElement<TWinUIBorder>('NextCard');
  ScheduleLink := FindElement<TWinUIHyperlinkButton>('ScheduleLink');
  NoneText := FindElement<TWinUITextBlock>('NoneText');
  NextList := FindElement<TWinUIItemsControl>('NextList');
  TeamCard := FindElement<TWinUIBorder>('TeamCard');
  TeamList := FindElement<TWinUIItemsControl>('TeamList');
  DoneText := FindElement<TWinUITextBlock>('DoneText');
  DoneBar := FindElement<TWinUIProgressBar>('DoneBar');
  // Event wiring
  // OverviewPage.xaml(237): Click="NewVisitClick"
  NewVisitButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NewVisitClick'));
  // OverviewPage.xaml(294): Click="ReviewClick"
  ReviewLink.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ReviewClick'));
  // OverviewPage.xaml(454): Click="ScheduleClick"
  ScheduleLink.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ScheduleClick'));
end;

{$IFDEF DEBUG}
// Hot reload: OverviewPage.xaml edited in the IDE while the app runs
procedure TOverviewPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
