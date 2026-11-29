unit PatientsPage.Xaml;

{
  TPatientsPageBase: base class of the page TPatientsPage, generated from PatientsPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change PatientsPage.xaml or the published handlers of TPatientsPage
  in PatientsPage.pas; the build regenerates this unit.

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
  TPatientsPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;              // PatientsPage.xaml(217) <Grid>
    CountText: TWinUITextBlock;      // PatientsPage.xaml(224) <TextBlock>
    Filter0: TWinUIToggleButton;     // PatientsPage.xaml(227) <ToggleButton>
    Filter1: TWinUIToggleButton;     // PatientsPage.xaml(228) <ToggleButton>
    Filter2: TWinUIToggleButton;     // PatientsPage.xaml(229) <ToggleButton>
    Filter3: TWinUIToggleButton;     // PatientsPage.xaml(230) <ToggleButton>
    ListCard: TWinUIBorder;          // PatientsPage.xaml(241) <Border>
    FilterBox: TWinUITextBox;        // PatientsPage.xaml(247) <TextBox>
    PatientList: TWinUIListView;     // PatientsPage.xaml(249) <ListView>
    EmptyText: TWinUITextBlock;      // PatientsPage.xaml(281) <TextBlock>
    RecordCard: TWinUIBorder;        // PatientsPage.xaml(286) <Border>
    RecordPanel: TWinUIStackPanel;   // PatientsPage.xaml(288) <StackPanel>
    BigInitials: TWinUITextBlock;    // PatientsPage.xaml(296) <TextBlock>
    NameText: TWinUITextBlock;       // PatientsPage.xaml(299) <TextBlock>
    InfoText: TWinUITextBlock;       // PatientsPage.xaml(300) <TextBlock>
    SendButton: TWinUIButton;        // PatientsPage.xaml(303) <Button>
    BookButton: TWinUIButton;        // PatientsPage.xaml(309) <Button>
    SessionsTile: TWinUIBorder;      // PatientsPage.xaml(323) <Border>
    SessionsText: TWinUITextBlock;   // PatientsPage.xaml(326) <TextBlock>
    SessionsBar: TWinUIProgressBar;  // PatientsPage.xaml(327) <ProgressBar>
    PainTile: TWinUIBorder;          // PatientsPage.xaml(330) <Border>
    PainNow: TWinUITextBlock;        // PatientsPage.xaml(333) <TextBlock>
    PainDelta: TWinUITextBlock;      // PatientsPage.xaml(334) <TextBlock>
    MobilityTile: TWinUIBorder;      // PatientsPage.xaml(337) <Border>
    MobilityName: TWinUITextBlock;   // PatientsPage.xaml(339) <TextBlock>
    MobilityValue: TWinUITextBlock;  // PatientsPage.xaml(340) <TextBlock>
    AreaText: TWinUITextBlock;       // PatientsPage.xaml(341) <TextBlock>
    NextTile: TWinUIBorder;          // PatientsPage.xaml(344) <Border>
    NextText: TWinUITextBlock;       // PatientsPage.xaml(347) <TextBlock>
    TherapistText: TWinUITextBlock;  // PatientsPage.xaml(348) <TextBlock>
    PainCard: TWinUIBorder;          // PatientsPage.xaml(359) <Border>
    VisitsText: TWinUITextBlock;     // PatientsPage.xaml(367) <TextBlock>
    PainPlot: TWinUICanvas;          // PatientsPage.xaml(369) <Canvas>
    Grid0: TWinUIPolyline;           // PatientsPage.xaml(370) <Polyline>
    Grid5: TWinUIPolyline;           // PatientsPage.xaml(371) <Polyline>
    Grid10: TWinUIPolyline;          // PatientsPage.xaml(372) <Polyline>
    PainArea: TWinUIPolygon;         // PatientsPage.xaml(373) <Polygon>
    PainLine: TWinUIPolyline;        // PatientsPage.xaml(374) <Polyline>
    LastDot: TWinUIEllipse;          // PatientsPage.xaml(376) <Ellipse>
    PlanCard: TWinUIBorder;          // PatientsPage.xaml(380) <Border>
    PhaseRow0: TWinUIGrid;           // PatientsPage.xaml(383) <Grid>
    PhaseTodo0: TWinUIBorder;        // PatientsPage.xaml(389) <Border>
    PhaseNow0: TWinUIBorder;         // PatientsPage.xaml(392) <Border>
    PhaseDone0: TWinUIBorder;        // PatientsPage.xaml(395) <Border>
    PhaseCaption0: TWinUITextBlock;  // PatientsPage.xaml(401) <TextBlock>
    PhaseRow1: TWinUIGrid;           // PatientsPage.xaml(404) <Grid>
    PhaseTodo1: TWinUIBorder;        // PatientsPage.xaml(410) <Border>
    PhaseNow1: TWinUIBorder;         // PatientsPage.xaml(413) <Border>
    PhaseDone1: TWinUIBorder;        // PatientsPage.xaml(416) <Border>
    PhaseCaption1: TWinUITextBlock;  // PatientsPage.xaml(422) <TextBlock>
    PhaseRow2: TWinUIGrid;           // PatientsPage.xaml(425) <Grid>
    PhaseTodo2: TWinUIBorder;        // PatientsPage.xaml(431) <Border>
    PhaseNow2: TWinUIBorder;         // PatientsPage.xaml(434) <Border>
    PhaseDone2: TWinUIBorder;        // PatientsPage.xaml(437) <Border>
    PhaseCaption2: TWinUITextBlock;  // PatientsPage.xaml(443) <TextBlock>
    PhaseRow3: TWinUIGrid;           // PatientsPage.xaml(446) <Grid>
    PhaseTodo3: TWinUIBorder;        // PatientsPage.xaml(452) <Border>
    PhaseNow3: TWinUIBorder;         // PatientsPage.xaml(455) <Border>
    PhaseDone3: TWinUIBorder;        // PatientsPage.xaml(458) <Border>
    PhaseCaption3: TWinUITextBlock;  // PatientsPage.xaml(464) <TextBlock>
    GoalCard: TWinUIBorder;          // PatientsPage.xaml(477) <Border>
    GoalText: TWinUITextBlock;       // PatientsPage.xaml(483) <TextBlock>
    ConditionText: TWinUITextBlock;  // PatientsPage.xaml(484) <TextBlock>
    DischargeButton: TWinUIButton;   // PatientsPage.xaml(485) <Button>
    HomeCard: TWinUIBorder;          // PatientsPage.xaml(488) <Border>
    HomeList: TWinUIItemsControl;    // PatientsPage.xaml(491) <ItemsControl>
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
  // PatientsPage.xaml(1): the page; event attributes became the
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
    '  <Grid RowSpacing="14" Padding="0,2,0,0">' + sLineBreak +
    '    <Grid.RowDefinitions>' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '      <RowDefinition Height="*" />' + sLineBreak +
    '    </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid x:Name="Header" ColumnSpacing="10">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '      <StackPanel Spacing="2">' + sLineBreak +
    '        <TextBlock Style="{StaticResource PageTitle}" Text="Patients" />' + sLineBreak +
    '        <TextBlock x:Name="CountText" Style="{StaticResource Label}" FontSize="14" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <StackPanel Grid.Column="1" Orientation="Horizontal" Spacing="8" VerticalAlignment="Center">' + sLineBreak +
    '        <ToggleButton x:Name="Filter0" Style="{StaticResource Chip}" Tag="all" Content="All" />' + sLineBreak +
    '        <ToggleButton x:Name="Filter1" Style="{StaticResource Chip}" Tag="active" Content="In treatment" />' + sLineBreak +
    '        <ToggleButton x:Name="Filter2" Style="{StaticResource Chip}" Tag="waiting" Content="Waiting list" />' + sLineBreak +
    '        <ToggleButton x:Name="Filter3" Style="{StaticResource Chip}" Tag="discharged" Content="Discharged" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid Grid.Row="1" ColumnSpacing="16">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="350" />' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="ListCard" Style="{StaticResource Glass}" Padding="10,14,10,10">' + sLineBreak +
    '        <Grid RowSpacing="10">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="*" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '          <TextBox x:Name="FilterBox" PlaceholderText="Filter by name or condition" CornerRadius="12" Margin="4,0" AutomationProperties.Name="Filter patients" />' + sLineBreak +
    '          <ListView x:Name="PatientList" Grid.Row="1" SelectionMode="Single" AutomationProperties.Name="Patients">' + sLineBreak +
    '            <ListView.ItemTemplate>' + sLineBreak +
    '              <DataTemplate>' + sLineBreak +
    '                <Grid ColumnSpacing="12" Padding="0,9">' + sLineBreak +
    '                  <Grid.ColumnDefinitions>' + sLineBreak +
    '                    <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                    <ColumnDefinition Width="*" />' + sLineBreak +
    '                    <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                  </Grid.ColumnDefinitions>' + sLineBreak +
    '                  <Border Width="38" Height="38" CornerRadius="19" Background="{StaticResource Ink1A}">' + sLineBreak +
    '                    <TextBlock Text="{Binding Initials}" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <StackPanel Grid.Column="1" VerticalAlignment="Center" Spacing="1">' + sLineBreak +
    '                    <TextBlock Text="{Binding Name}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                    <TextBlock Text="{Binding Condition}" FontSize="12" Foreground="{StaticResource Ink80}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                    <ProgressBar Value="{Binding Progress}" Maximum="100" Margin="0,5,0,0" Foreground="{StaticResource Accent}" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                  <Grid Grid.Column="2" VerticalAlignment="Top">' + sLineBreak +
    '                    <Border CornerRadius="9" Padding="8,2" Background="{StaticResource GoodSoftBrush}" Visibility="{Binding IsActive, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                      <TextBlock Text="{Binding StatusText}" FontSize="10" FontWeight="SemiBold" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                    <Border CornerRadius="9" Padding="8,2" Background="{StaticResource WarnSoftBrush}" Visibility="{Binding IsWaiting, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                      <TextBlock Text="{Binding StatusText}" FontSize="10" FontWeight="SemiBold" Foreground="{StaticResource WarnBrush}" />' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                    <Border CornerRadius="9" Padding="8,2" Background="{StaticResource Ink14}" Visibility="{Binding IsDischarged, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                      <TextBlock Text="{Binding StatusText}" FontSize="10" FontWeight="SemiBold" Foreground="{StaticResource InkA6}" />' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '              </DataTemplate>' + sLineBreak +
    '            </ListView.ItemTemplate>' + sLineBreak +
    '          </ListView>' + sLineBreak +
    '          <TextBlock x:Name="EmptyText" Grid.Row="1" Style="{StaticResource Label}" Text="No patient matches." Margin="8" Visibility="Collapsed" />' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="RecordCard" Grid.Column="1" Style="{StaticResource Glass}" Padding="24,22,14,20">' + sLineBreak +
    '        <ScrollViewer VerticalScrollBarVisibility="Auto">' + sLineBreak +
    '          <StackPanel x:Name="RecordPanel" Spacing="18" Padding="0,0,10,0">' + sLineBreak +
    '            <Grid ColumnSpacing="16">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '                <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border Width="64" Height="64" CornerRadius="32" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                <TextBlock x:Name="BigInitials" FontSize="22" FontWeight="SemiBold" Foreground="#FFFFFF" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <StackPanel Grid.Column="1" VerticalAlignment="Center" Spacing="3">' + sLineBreak +
    '                <TextBlock x:Name="NameText" FontSize="24" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock x:Name="InfoText" Style="{StaticResource Label}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="2" Orientation="Horizontal" Spacing="8" VerticalAlignment="Center">' + sLineBreak +
    '                <Button x:Name="SendButton" Style="{StaticResource Ghost}">' + sLineBreak +
    '                  <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '                    <TextBlock Text="Send exercises" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '                <Button x:Name="BookButton" Style="{StaticResource Primary}">' + sLineBreak +
    '                  <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '                    <TextBlock Text="Book a session" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </Button>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '' + sLineBreak +
    '            ' + sLineBreak +
    '            <Grid ColumnSpacing="12">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border x:Name="SessionsTile" Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="6">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Caption}" Text="Sessions" />' + sLineBreak +
    '                  <TextBlock x:Name="SessionsText" FontSize="20" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <ProgressBar x:Name="SessionsBar" Maximum="100" Value="56" Foreground="{StaticResource Accent}" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="PainTile" Grid.Column="1" Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="6">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Caption}" Text="Pain now (0-10)" />' + sLineBreak +
    '                  <TextBlock x:Name="PainNow" FontSize="20" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="PainDelta" FontSize="12" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="MobilityTile" Grid.Column="2" Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="6">' + sLineBreak +
    '                  <TextBlock x:Name="MobilityName" Style="{StaticResource Caption}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                  <TextBlock x:Name="MobilityValue" FontSize="20" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="AreaText" Style="{StaticResource Caption}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="NextTile" Grid.Column="3" Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="6">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Caption}" Text="Next visit" />' + sLineBreak +
    '                  <TextBlock x:Name="NextText" FontSize="16" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextWrapping="Wrap" />' + sLineBreak +
    '                  <TextBlock x:Name="TherapistText" Style="{StaticResource Caption}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '' + sLineBreak +
    '            ' + sLineBreak +
    '            <Grid ColumnSpacing="12">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="1.4*" />' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border x:Name="PainCard" Style="{StaticResource Inner}" Padding="16,14">' + sLineBreak +
    '                <Grid RowSpacing="10">' + sLineBreak +
    '                  <Grid.RowDefinitions>' + sLineBreak +
    '                    <RowDefinition Height="Auto" />' + sLineBreak +
    '                    <RowDefinition Height="*" />' + sLineBreak +
    '                  </Grid.RowDefinitions>' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <TextBlock Style="{StaticResource CardTitle}" FontSize="14" Text="Pain score by visit" />' + sLineBreak +
    '                    <TextBlock x:Name="VisitsText" Style="{StaticResource Caption}" HorizontalAlignment="Right" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <Canvas x:Name="PainPlot" Grid.Row="1" Height="170">' + sLineBreak +
    '                    <Polyline x:Name="Grid0" Stroke="{StaticResource Ink14}" StrokeThickness="1" />' + sLineBreak +
    '                    <Polyline x:Name="Grid5" Stroke="{StaticResource Ink14}" StrokeThickness="1" StrokeDashArray="3,3" />' + sLineBreak +
    '                    <Polyline x:Name="Grid10" Stroke="{StaticResource Ink14}" StrokeThickness="1" />' + sLineBreak +
    '                    <Polygon x:Name="PainArea" Fill="{StaticResource AccentFaint}" />' + sLineBreak +
    '                    <Polyline x:Name="PainLine" Stroke="{StaticResource AccentLight}" StrokeThickness="3" StrokeLineJoin="Round" StrokeStartLineCap="Round" StrokeEndLineCap="Round" />' + sLineBreak +
    '                    <Ellipse x:Name="LastDot" Width="12" Height="12" Fill="#FFFFFF" Stroke="{StaticResource Accent}" StrokeThickness="3" />' + sLineBreak +
    '                  </Canvas>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="PlanCard" Grid.Column="1" Style="{StaticResource Inner}" Padding="16,14">' + sLineBreak +
    '                <StackPanel Spacing="12">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource CardTitle}" FontSize="14" Text="Treatment plan" />' + sLineBreak +
    '                    <Grid ColumnSpacing="12" x:Name="PhaseRow0">' + sLineBreak +
    '                      <Grid.ColumnDefinitions>' + sLineBreak +
    '                        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                        <ColumnDefinition Width="*" />' + sLineBreak +
    '                      </Grid.ColumnDefinitions>' + sLineBreak +
    '                      <Grid Width="28" Height="28">' + sLineBreak +
    '                        <Border x:Name="PhaseTodo0" CornerRadius="14" Background="{StaticResource Ink14}" BorderBrush="{StaticResource Ink26}" BorderThickness="1">' + sLineBreak +
    '                          <TextBlock Text="1" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseNow0" CornerRadius="14" Background="{StaticResource AccentSoft}" BorderBrush="{StaticResource Accent}" BorderThickness="2" Visibility="Collapsed">' + sLineBreak +
    '                          <TextBlock Text="1" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseDone0" CornerRadius="14" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                          <FontIcon Glyph="" FontSize="12" Foreground="#FFFFFF" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                      </Grid>' + sLineBreak +
    '                      <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                        <TextBlock Text="Protect" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock x:Name="PhaseCaption0" Style="{StaticResource Caption}" Text="Calm the pain and swelling" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Grid>' + sLineBreak +
    '                    <Grid ColumnSpacing="12" x:Name="PhaseRow1">' + sLineBreak +
    '                      <Grid.ColumnDefinitions>' + sLineBreak +
    '                        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                        <ColumnDefinition Width="*" />' + sLineBreak +
    '                      </Grid.ColumnDefinitions>' + sLineBreak +
    '                      <Grid Width="28" Height="28">' + sLineBreak +
    '                        <Border x:Name="PhaseTodo1" CornerRadius="14" Background="{StaticResource Ink14}" BorderBrush="{StaticResource Ink26}" BorderThickness="1">' + sLineBreak +
    '                          <TextBlock Text="2" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseNow1" CornerRadius="14" Background="{StaticResource AccentSoft}" BorderBrush="{StaticResource Accent}" BorderThickness="2" Visibility="Collapsed">' + sLineBreak +
    '                          <TextBlock Text="2" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseDone1" CornerRadius="14" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                          <FontIcon Glyph="" FontSize="12" Foreground="#FFFFFF" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                      </Grid>' + sLineBreak +
    '                      <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                        <TextBlock Text="Mobilise" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock x:Name="PhaseCaption1" Style="{StaticResource Caption}" Text="Restore the range of motion" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Grid>' + sLineBreak +
    '                    <Grid ColumnSpacing="12" x:Name="PhaseRow2">' + sLineBreak +
    '                      <Grid.ColumnDefinitions>' + sLineBreak +
    '                        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                        <ColumnDefinition Width="*" />' + sLineBreak +
    '                      </Grid.ColumnDefinitions>' + sLineBreak +
    '                      <Grid Width="28" Height="28">' + sLineBreak +
    '                        <Border x:Name="PhaseTodo2" CornerRadius="14" Background="{StaticResource Ink14}" BorderBrush="{StaticResource Ink26}" BorderThickness="1">' + sLineBreak +
    '                          <TextBlock Text="3" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseNow2" CornerRadius="14" Background="{StaticResource AccentSoft}" BorderBrush="{StaticResource Accent}" BorderThickness="2" Visibility="Collapsed">' + sLineBreak +
    '                          <TextBlock Text="3" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseDone2" CornerRadius="14" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                          <FontIcon Glyph="" FontSize="12" Foreground="#FFFFFF" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                      </Grid>' + sLineBreak +
    '                      <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                        <TextBlock Text="Strengthen" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock x:Name="PhaseCaption2" Style="{StaticResource Caption}" Text="Build strength and control" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Grid>' + sLineBreak +
    '                    <Grid ColumnSpacing="12" x:Name="PhaseRow3">' + sLineBreak +
    '                      <Grid.ColumnDefinitions>' + sLineBreak +
    '                        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                        <ColumnDefinition Width="*" />' + sLineBreak +
    '                      </Grid.ColumnDefinitions>' + sLineBreak +
    '                      <Grid Width="28" Height="28">' + sLineBreak +
    '                        <Border x:Name="PhaseTodo3" CornerRadius="14" Background="{StaticResource Ink14}" BorderBrush="{StaticResource Ink26}" BorderThickness="1">' + sLineBreak +
    '                          <TextBlock Text="4" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseNow3" CornerRadius="14" Background="{StaticResource AccentSoft}" BorderBrush="{StaticResource Accent}" BorderThickness="2" Visibility="Collapsed">' + sLineBreak +
    '                          <TextBlock Text="4" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                        <Border x:Name="PhaseDone3" CornerRadius="14" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                          <FontIcon Glyph="" FontSize="12" Foreground="#FFFFFF" />' + sLineBreak +
    '                        </Border>' + sLineBreak +
    '                      </Grid>' + sLineBreak +
    '                      <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                        <TextBlock Text="Return to activity" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock x:Name="PhaseCaption3" Style="{StaticResource Caption}" Text="Sport, work and daily life" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Grid>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '' + sLineBreak +
    '            ' + sLineBreak +
    '            <Grid ColumnSpacing="12">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '                <ColumnDefinition Width="1.4*" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border x:Name="GoalCard" Style="{StaticResource Inner}" Padding="16,14">' + sLineBreak +
    '                <StackPanel Spacing="10">' + sLineBreak +
    '                  <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="14" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                    <TextBlock Style="{StaticResource CardTitle}" FontSize="14" Text="The patient''s goal" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="GoalText" FontSize="16" Foreground="{StaticResource TextBrush}" TextWrapping="Wrap" />' + sLineBreak +
    '                  <TextBlock x:Name="ConditionText" Style="{StaticResource Label}" TextWrapping="Wrap" />' + sLineBreak +
    '                  <Button x:Name="DischargeButton" Style="{StaticResource Ghost}" Content="Discharge" Margin="0,6,0,0" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="HomeCard" Grid.Column="1" Style="{StaticResource Inner}" Padding="16,14">' + sLineBreak +
    '                <StackPanel Spacing="6">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource CardTitle}" FontSize="14" Text="Home exercises" />' + sLineBreak +
    '                  <ItemsControl x:Name="HomeList">' + sLineBreak +
    '                    <ItemsControl.ItemTemplate>' + sLineBreak +
    '                      <DataTemplate>' + sLineBreak +
    '                        <Grid ColumnSpacing="12" Padding="0,6">' + sLineBreak +
    '                          <Grid.ColumnDefinitions>' + sLineBreak +
    '                            <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                            <ColumnDefinition Width="*" />' + sLineBreak +
    '                            <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                          </Grid.ColumnDefinitions>' + sLineBreak +
    '                          <Border Width="32" Height="32" CornerRadius="10" Background="{StaticResource AccentSoft}">' + sLineBreak +
    '                            <FontIcon Glyph="{Binding Glyph}" FontSize="14" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                          </Border>' + sLineBreak +
    '                          <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                            <TextBlock Text="{Binding Name}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '                            <TextBlock Text="{Binding Dose}" FontSize="12" Foreground="{StaticResource Ink80}" />' + sLineBreak +
    '                          </StackPanel>' + sLineBreak +
    '                          <CheckBox Grid.Column="2" MinWidth="0" VerticalAlignment="Center" AutomationProperties.Name="Done today" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                      </DataTemplate>' + sLineBreak +
    '                    </ItemsControl.ItemTemplate>' + sLineBreak +
    '                  </ItemsControl>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </ScrollViewer>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:CountText:TWinUITextBlock;F:Filter0:TWinUIToggleButton;F:Filter1:TWinUIToggleButton;F:Filter2:TWinUIToggleButton;F:Filter3:TWinUIToggleButton;F:ListCard:TWinUIBorder;F:FilterBox:' +
    'TWinUITextBox;F:PatientList:TWinUIListView;F:EmptyText:TWinUITextBlock;F:RecordCard:TWinUIBorder;F:RecordPanel:TWinUIStackPanel;F:BigInitials:TWinUITextBlock;F:NameText:TWinUITextBlock;F:InfoText:TWin' +
    'UITextBlock;F:SendButton:TWinUIButton;F:BookButton:TWinUIButton;F:SessionsTile:TWinUIBorder;F:SessionsText:TWinUITextBlock;F:SessionsBar:TWinUIProgressBar;F:PainTile:TWinUIBorder;F:PainNow:TWinUITextB' +
    'lock;F:PainDelta:TWinUITextBlock;F:MobilityTile:TWinUIBorder;F:MobilityName:TWinUITextBlock;F:MobilityValue:TWinUITextBlock;F:AreaText:TWinUITextBlock;F:NextTile:TWinUIBorder;F:NextText:TWinUITextBloc' +
    'k;F:TherapistText:TWinUITextBlock;F:PainCard:TWinUIBorder;F:VisitsText:TWinUITextBlock;F:PainPlot:TWinUICanvas;F:Grid0:TWinUIPolyline;F:Grid5:TWinUIPolyline;F:Grid10:TWinUIPolyline;F:PainArea:TWinUIPo' +
    'lygon;F:PainLine:TWinUIPolyline;F:LastDot:TWinUIEllipse;F:PlanCard:TWinUIBorder;F:PhaseRow0:TWinUIGrid;F:PhaseTodo0:TWinUIBorder;F:PhaseNow0:TWinUIBorder;F:PhaseDone0:TWinUIBorder;F:PhaseCaption0:TWin' +
    'UITextBlock;F:PhaseRow1:TWinUIGrid;F:PhaseTodo1:TWinUIBorder;F:PhaseNow1:TWinUIBorder;F:PhaseDone1:TWinUIBorder;F:PhaseCaption1:TWinUITextBlock;F:PhaseRow2:TWinUIGrid;F:PhaseTodo2:TWinUIBorder;F:Phase' +
    'Now2:TWinUIBorder;F:PhaseDone2:TWinUIBorder;F:PhaseCaption2:TWinUITextBlock;F:PhaseRow3:TWinUIGrid;F:PhaseTodo3:TWinUIBorder;F:PhaseNow3:TWinUIBorder;F:PhaseDone3:TWinUIBorder;F:PhaseCaption3:TWinUITe' +
    'xtBlock;F:GoalCard:TWinUIBorder;F:GoalText:TWinUITextBlock;F:ConditionText:TWinUITextBlock;F:DischargeButton:TWinUIButton;F:HomeCard:TWinUIBorder;F:HomeList:TWinUIItemsControl;E:BookButton.Click=BookC' +
    'lick;E:DischargeButton.Click=DischargeClick;E:Filter0.Click=FilterClick;E:Filter1.Click=FilterClick;E:Filter2.Click=FilterClick;E:Filter3.Click=FilterClick;E:FilterBox.TextChanged=FilterTextChanged;E:' +
    'PainPlot.SizeChanged=PainPlotSizeChanged;E:PatientList.SelectionChanged=PatientChanged;E:SendButton.Click=SendClick';
  {$ENDIF}

constructor TPatientsPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'PatientsPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TPatientsPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  CountText := FindElement<TWinUITextBlock>('CountText');
  Filter0 := FindElement<TWinUIToggleButton>('Filter0');
  Filter1 := FindElement<TWinUIToggleButton>('Filter1');
  Filter2 := FindElement<TWinUIToggleButton>('Filter2');
  Filter3 := FindElement<TWinUIToggleButton>('Filter3');
  ListCard := FindElement<TWinUIBorder>('ListCard');
  FilterBox := FindElement<TWinUITextBox>('FilterBox');
  PatientList := FindElement<TWinUIListView>('PatientList');
  EmptyText := FindElement<TWinUITextBlock>('EmptyText');
  RecordCard := FindElement<TWinUIBorder>('RecordCard');
  RecordPanel := FindElement<TWinUIStackPanel>('RecordPanel');
  BigInitials := FindElement<TWinUITextBlock>('BigInitials');
  NameText := FindElement<TWinUITextBlock>('NameText');
  InfoText := FindElement<TWinUITextBlock>('InfoText');
  SendButton := FindElement<TWinUIButton>('SendButton');
  BookButton := FindElement<TWinUIButton>('BookButton');
  SessionsTile := FindElement<TWinUIBorder>('SessionsTile');
  SessionsText := FindElement<TWinUITextBlock>('SessionsText');
  SessionsBar := FindElement<TWinUIProgressBar>('SessionsBar');
  PainTile := FindElement<TWinUIBorder>('PainTile');
  PainNow := FindElement<TWinUITextBlock>('PainNow');
  PainDelta := FindElement<TWinUITextBlock>('PainDelta');
  MobilityTile := FindElement<TWinUIBorder>('MobilityTile');
  MobilityName := FindElement<TWinUITextBlock>('MobilityName');
  MobilityValue := FindElement<TWinUITextBlock>('MobilityValue');
  AreaText := FindElement<TWinUITextBlock>('AreaText');
  NextTile := FindElement<TWinUIBorder>('NextTile');
  NextText := FindElement<TWinUITextBlock>('NextText');
  TherapistText := FindElement<TWinUITextBlock>('TherapistText');
  PainCard := FindElement<TWinUIBorder>('PainCard');
  VisitsText := FindElement<TWinUITextBlock>('VisitsText');
  PainPlot := FindElement<TWinUICanvas>('PainPlot');
  Grid0 := FindElement<TWinUIPolyline>('Grid0');
  Grid5 := FindElement<TWinUIPolyline>('Grid5');
  Grid10 := FindElement<TWinUIPolyline>('Grid10');
  PainArea := FindElement<TWinUIPolygon>('PainArea');
  PainLine := FindElement<TWinUIPolyline>('PainLine');
  LastDot := FindElement<TWinUIEllipse>('LastDot');
  PlanCard := FindElement<TWinUIBorder>('PlanCard');
  PhaseRow0 := FindElement<TWinUIGrid>('PhaseRow0');
  PhaseTodo0 := FindElement<TWinUIBorder>('PhaseTodo0');
  PhaseNow0 := FindElement<TWinUIBorder>('PhaseNow0');
  PhaseDone0 := FindElement<TWinUIBorder>('PhaseDone0');
  PhaseCaption0 := FindElement<TWinUITextBlock>('PhaseCaption0');
  PhaseRow1 := FindElement<TWinUIGrid>('PhaseRow1');
  PhaseTodo1 := FindElement<TWinUIBorder>('PhaseTodo1');
  PhaseNow1 := FindElement<TWinUIBorder>('PhaseNow1');
  PhaseDone1 := FindElement<TWinUIBorder>('PhaseDone1');
  PhaseCaption1 := FindElement<TWinUITextBlock>('PhaseCaption1');
  PhaseRow2 := FindElement<TWinUIGrid>('PhaseRow2');
  PhaseTodo2 := FindElement<TWinUIBorder>('PhaseTodo2');
  PhaseNow2 := FindElement<TWinUIBorder>('PhaseNow2');
  PhaseDone2 := FindElement<TWinUIBorder>('PhaseDone2');
  PhaseCaption2 := FindElement<TWinUITextBlock>('PhaseCaption2');
  PhaseRow3 := FindElement<TWinUIGrid>('PhaseRow3');
  PhaseTodo3 := FindElement<TWinUIBorder>('PhaseTodo3');
  PhaseNow3 := FindElement<TWinUIBorder>('PhaseNow3');
  PhaseDone3 := FindElement<TWinUIBorder>('PhaseDone3');
  PhaseCaption3 := FindElement<TWinUITextBlock>('PhaseCaption3');
  GoalCard := FindElement<TWinUIBorder>('GoalCard');
  GoalText := FindElement<TWinUITextBlock>('GoalText');
  ConditionText := FindElement<TWinUITextBlock>('ConditionText');
  DischargeButton := FindElement<TWinUIButton>('DischargeButton');
  HomeCard := FindElement<TWinUIBorder>('HomeCard');
  HomeList := FindElement<TWinUIItemsControl>('HomeList');
  // Event wiring
  // PatientsPage.xaml(227): Click="FilterClick"
  Filter0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // PatientsPage.xaml(228): Click="FilterClick"
  Filter1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // PatientsPage.xaml(229): Click="FilterClick"
  Filter2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // PatientsPage.xaml(230): Click="FilterClick"
  Filter3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // PatientsPage.xaml(247): TextChanged="FilterTextChanged"
  FilterBox.OnTextChanged := TWinUITextChangedEventHandler(PublishedMethod('FilterTextChanged'));
  // PatientsPage.xaml(249): SelectionChanged="PatientChanged"
  PatientList.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('PatientChanged'));
  // PatientsPage.xaml(303): Click="SendClick"
  SendButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SendClick'));
  // PatientsPage.xaml(309): Click="BookClick"
  BookButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('BookClick'));
  // PatientsPage.xaml(369): SizeChanged="PainPlotSizeChanged"
  PainPlot.OnSizeChanged := TWinUISizeChangedEventHandler(PublishedMethod('PainPlotSizeChanged'));
  // PatientsPage.xaml(485): Click="DischargeClick"
  DischargeButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('DischargeClick'));
end;

{$IFDEF DEBUG}
// Hot reload: PatientsPage.xaml edited in the IDE while the app runs
procedure TPatientsPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
