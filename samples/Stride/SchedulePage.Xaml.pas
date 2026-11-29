unit SchedulePage.Xaml;

{
  TSchedulePageBase: base class of the page TSchedulePage, generated from SchedulePage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change SchedulePage.xaml or the published handlers of TSchedulePage
  in SchedulePage.pas; the build regenerates this unit.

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
  TSchedulePageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;               // SchedulePage.xaml(244) <Grid>
    WeekText: TWinUITextBlock;        // SchedulePage.xaml(251) <TextBlock>
    PrevWeekButton: TWinUIButton;     // SchedulePage.xaml(254) <Button>
    TodayButton: TWinUIButton;        // SchedulePage.xaml(257) <Button>
    NextWeekButton: TWinUIButton;     // SchedulePage.xaml(258) <Button>
    NewVisitButton: TWinUIButton;     // SchedulePage.xaml(261) <Button>
    DayStrip: TWinUIGrid;             // SchedulePage.xaml(271) <Grid>
    DayButton0: TWinUIToggleButton;   // SchedulePage.xaml(275) <ToggleButton>
    DayName0: TWinUITextBlock;        // SchedulePage.xaml(279) <TextBlock>
    DayNumber0: TWinUITextBlock;      // SchedulePage.xaml(280) <TextBlock>
    DayCount0: TWinUITextBlock;       // SchedulePage.xaml(282) <TextBlock>
    DayButton1: TWinUIToggleButton;   // SchedulePage.xaml(285) <ToggleButton>
    DayName1: TWinUITextBlock;        // SchedulePage.xaml(289) <TextBlock>
    DayNumber1: TWinUITextBlock;      // SchedulePage.xaml(290) <TextBlock>
    DayCount1: TWinUITextBlock;       // SchedulePage.xaml(292) <TextBlock>
    DayButton2: TWinUIToggleButton;   // SchedulePage.xaml(295) <ToggleButton>
    DayName2: TWinUITextBlock;        // SchedulePage.xaml(299) <TextBlock>
    DayNumber2: TWinUITextBlock;      // SchedulePage.xaml(300) <TextBlock>
    DayCount2: TWinUITextBlock;       // SchedulePage.xaml(302) <TextBlock>
    DayButton3: TWinUIToggleButton;   // SchedulePage.xaml(305) <ToggleButton>
    DayName3: TWinUITextBlock;        // SchedulePage.xaml(309) <TextBlock>
    DayNumber3: TWinUITextBlock;      // SchedulePage.xaml(310) <TextBlock>
    DayCount3: TWinUITextBlock;       // SchedulePage.xaml(312) <TextBlock>
    DayButton4: TWinUIToggleButton;   // SchedulePage.xaml(315) <ToggleButton>
    DayName4: TWinUITextBlock;        // SchedulePage.xaml(319) <TextBlock>
    DayNumber4: TWinUITextBlock;      // SchedulePage.xaml(320) <TextBlock>
    DayCount4: TWinUITextBlock;       // SchedulePage.xaml(322) <TextBlock>
    DayButton5: TWinUIToggleButton;   // SchedulePage.xaml(325) <ToggleButton>
    DayName5: TWinUITextBlock;        // SchedulePage.xaml(329) <TextBlock>
    DayNumber5: TWinUITextBlock;      // SchedulePage.xaml(330) <TextBlock>
    DayCount5: TWinUITextBlock;       // SchedulePage.xaml(332) <TextBlock>
    DayCard: TWinUIBorder;            // SchedulePage.xaml(344) <Border>
    HeadInitials0: TWinUITextBlock;   // SchedulePage.xaml(357) <TextBlock>
    HeadName0: TWinUITextBlock;       // SchedulePage.xaml(360) <TextBlock>
    HeadCount0: TWinUITextBlock;      // SchedulePage.xaml(361) <TextBlock>
    HeadInitials1: TWinUITextBlock;   // SchedulePage.xaml(366) <TextBlock>
    HeadName1: TWinUITextBlock;       // SchedulePage.xaml(369) <TextBlock>
    HeadCount1: TWinUITextBlock;      // SchedulePage.xaml(370) <TextBlock>
    HeadInitials2: TWinUITextBlock;   // SchedulePage.xaml(375) <TextBlock>
    HeadName2: TWinUITextBlock;       // SchedulePage.xaml(378) <TextBlock>
    HeadCount2: TWinUITextBlock;      // SchedulePage.xaml(379) <TextBlock>
    HeadInitials3: TWinUITextBlock;   // SchedulePage.xaml(384) <TextBlock>
    HeadName3: TWinUITextBlock;       // SchedulePage.xaml(387) <TextBlock>
    HeadCount3: TWinUITextBlock;      // SchedulePage.xaml(388) <TextBlock>
    DayScroller: TWinUIScrollViewer;  // SchedulePage.xaml(392) <ScrollViewer>
    DayGrid: TWinUIGrid;              // SchedulePage.xaml(393) <Grid>
    NowLine: TWinUIGrid;              // SchedulePage.xaml(412) <Grid>
    Column0: TWinUIItemsControl;      // SchedulePage.xaml(416) <ItemsControl>
    Column1: TWinUIItemsControl;      // SchedulePage.xaml(417) <ItemsControl>
    Column2: TWinUIItemsControl;      // SchedulePage.xaml(418) <ItemsControl>
    Column3: TWinUIItemsControl;      // SchedulePage.xaml(419) <ItemsControl>
    BookPanel: TWinUIBorder;          // SchedulePage.xaml(426) <Border>
    CloseBookButton: TWinUIButton;    // SchedulePage.xaml(431) <Button>
    PatientBox: TWinUIComboBox;       // SchedulePage.xaml(436) <ComboBox>
    TherapistBox: TWinUIComboBox;     // SchedulePage.xaml(437) <ComboBox>
    BookDayBox: TWinUIComboBox;       // SchedulePage.xaml(438) <ComboBox>
    LengthBox: TWinUIComboBox;        // SchedulePage.xaml(444) <ComboBox>
    TimeBox: TWinUIComboBox;          // SchedulePage.xaml(445) <ComboBox>
    KindBox: TWinUIComboBox;          // SchedulePage.xaml(447) <ComboBox>
    RoomBox: TWinUIComboBox;          // SchedulePage.xaml(448) <ComboBox>
    BookHint: TWinUITextBlock;        // SchedulePage.xaml(449) <TextBlock>
    CancelBookButton: TWinUIButton;   // SchedulePage.xaml(455) <Button>
    BookButton: TWinUIButton;         // SchedulePage.xaml(456) <Button>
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
  // SchedulePage.xaml(1): the page; event attributes became the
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
    '      <x:Double x:Key="HourHeight">104</x:Double>' + sLineBreak +
    '      <DataTemplate x:Key="VisitTemplate">' + sLineBreak +
    '        <StackPanel>' + sLineBreak +
    '          <Border Height="{Binding Gap}" />' + sLineBreak +
    '          <Border Height="{Binding BlockHeight}" Margin="4,0" CornerRadius="11" Background="{StaticResource SlotBrush}" BorderBrush="{StaticResource Ink1F}" BorderThickness="1" Opacity="{Binding CardO' +
    'pacity}" Padding="0">' + sLineBreak +
    '            <Grid ColumnSpacing="9">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="4" />' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border CornerRadius="2" Margin="4,6,0,6" Background="{StaticResource Accent}" />' + sLineBreak +
    '              <StackPanel Grid.Column="1" Padding="0,4,8,4">' + sLineBreak +
    '                <Grid>' + sLineBreak +
    '                  <TextBlock Text="{Binding PatientName}" FontSize="12" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" TextTrimming="CharacterEllipsis" Margin="0,0,14,0" />' + sLineBreak +
    '                  <Ellipse Width="7" Height="7" Fill="{StaticResource GoodBrush}" HorizontalAlignment="Right" VerticalAlignment="Center" Visibility="{Binding IsHere, Converter={StaticResource BoolToVi' +
    'sibility}}" />' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <TextBlock Text="{Binding RangeText}" FontSize="11" Foreground="{StaticResource InkCC}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                <TextBlock Text="{Binding Place}" FontSize="11" Foreground="{StaticResource InkA6}" TextTrimming="CharacterEllipsis" Visibility="{Binding IsLong, Converter={StaticResource BoolToVisibi' +
    'lity}}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </DataTemplate>' + sLineBreak +
    '    </ResourceDictionary>' + sLineBreak +
    '  </Page.Resources>' + sLineBreak +
    '' + sLineBreak +
    '  <Grid RowSpacing="14" Padding="0,2,0,0">' + sLineBreak +
    '    <Grid.RowDefinitions>' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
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
    '        <TextBlock Style="{StaticResource PageTitle}" Text="Schedule" />' + sLineBreak +
    '        <TextBlock x:Name="WeekText" Style="{StaticResource Label}" FontSize="14" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <StackPanel Grid.Column="1" Orientation="Horizontal" Spacing="8" VerticalAlignment="Center">' + sLineBreak +
    '        <Button x:Name="PrevWeekButton" Style="{StaticResource Round}" AutomationProperties.Name="Previous week" ToolTipService.ToolTip="Previous week">' + sLineBreak +
    '          <FontIcon Glyph="" FontSize="12" />' + sLineBreak +
    '        </Button>' + sLineBreak +
    '        <Button x:Name="TodayButton" Style="{StaticResource Ghost}" Content="Today" />' + sLineBreak +
    '        <Button x:Name="NextWeekButton" Style="{StaticResource Round}" AutomationProperties.Name="Next week" ToolTipService.ToolTip="Next week">' + sLineBreak +
    '          <FontIcon Glyph="" FontSize="12" />' + sLineBreak +
    '        </Button>' + sLineBreak +
    '        <Button x:Name="NewVisitButton" Style="{StaticResource Primary}" Margin="6,0,0,0" AutomationProperties.Name="New appointment">' + sLineBreak +
    '          <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '            <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '            <TextBlock Text="New appointment" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Button>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Grid x:Name="DayStrip" Grid.Row="1" ColumnSpacing="10">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '        <ToggleButton x:Name="DayButton0" Grid.Column="0" Style="{StaticResource Chip}" Tag="0" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" Padding="14,10" CornerRadius="16" Aut' +
    'omationProperties.Name="Day 1">' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="DayName0" FontSize="12" Opacity="0.75" />' + sLineBreak +
    '              <TextBlock x:Name="DayNumber0" FontSize="22" FontWeight="SemiBold" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock x:Name="DayCount0" FontSize="11" Opacity="0.75" HorizontalAlignment="Right" VerticalAlignment="Bottom" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </ToggleButton>' + sLineBreak +
    '        <ToggleButton x:Name="DayButton1" Grid.Column="1" Style="{StaticResource Chip}" Tag="1" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" Padding="14,10" CornerRadius="16" Aut' +
    'omationProperties.Name="Day 2">' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="DayName1" FontSize="12" Opacity="0.75" />' + sLineBreak +
    '              <TextBlock x:Name="DayNumber1" FontSize="22" FontWeight="SemiBold" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock x:Name="DayCount1" FontSize="11" Opacity="0.75" HorizontalAlignment="Right" VerticalAlignment="Bottom" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </ToggleButton>' + sLineBreak +
    '        <ToggleButton x:Name="DayButton2" Grid.Column="2" Style="{StaticResource Chip}" Tag="2" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" Padding="14,10" CornerRadius="16" Aut' +
    'omationProperties.Name="Day 3">' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="DayName2" FontSize="12" Opacity="0.75" />' + sLineBreak +
    '              <TextBlock x:Name="DayNumber2" FontSize="22" FontWeight="SemiBold" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock x:Name="DayCount2" FontSize="11" Opacity="0.75" HorizontalAlignment="Right" VerticalAlignment="Bottom" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </ToggleButton>' + sLineBreak +
    '        <ToggleButton x:Name="DayButton3" Grid.Column="3" Style="{StaticResource Chip}" Tag="3" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" Padding="14,10" CornerRadius="16" Aut' +
    'omationProperties.Name="Day 4">' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="DayName3" FontSize="12" Opacity="0.75" />' + sLineBreak +
    '              <TextBlock x:Name="DayNumber3" FontSize="22" FontWeight="SemiBold" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock x:Name="DayCount3" FontSize="11" Opacity="0.75" HorizontalAlignment="Right" VerticalAlignment="Bottom" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </ToggleButton>' + sLineBreak +
    '        <ToggleButton x:Name="DayButton4" Grid.Column="4" Style="{StaticResource Chip}" Tag="4" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" Padding="14,10" CornerRadius="16" Aut' +
    'omationProperties.Name="Day 5">' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="DayName4" FontSize="12" Opacity="0.75" />' + sLineBreak +
    '              <TextBlock x:Name="DayNumber4" FontSize="22" FontWeight="SemiBold" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock x:Name="DayCount4" FontSize="11" Opacity="0.75" HorizontalAlignment="Right" VerticalAlignment="Bottom" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </ToggleButton>' + sLineBreak +
    '        <ToggleButton x:Name="DayButton5" Grid.Column="5" Style="{StaticResource Chip}" Tag="5" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" Padding="14,10" CornerRadius="16" Aut' +
    'omationProperties.Name="Day 6">' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="DayName5" FontSize="12" Opacity="0.75" />' + sLineBreak +
    '              <TextBlock x:Name="DayNumber5" FontSize="22" FontWeight="SemiBold" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock x:Name="DayCount5" FontSize="11" Opacity="0.75" HorizontalAlignment="Right" VerticalAlignment="Bottom" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </ToggleButton>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid Grid.Row="2" ColumnSpacing="16">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="DayCard" Style="{StaticResource Glass}" Padding="16,16,10,10">' + sLineBreak +
    '        <Grid RowSpacing="10">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="*" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="52" />' + sLineBreak +
    '              <ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel Grid.Column="1" Orientation="Horizontal" Spacing="10" Margin="6,0">' + sLineBreak +
    '                <Border Width="32" Height="32" CornerRadius="16" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                  <TextBlock x:Name="HeadInitials0" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '                <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                  <TextBlock x:Name="HeadName0" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                  <TextBlock x:Name="HeadCount0" Style="{StaticResource Caption}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="2" Orientation="Horizontal" Spacing="10" Margin="6,0">' + sLineBreak +
    '                <Border Width="32" Height="32" CornerRadius="16" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                  <TextBlock x:Name="HeadInitials1" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '                <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                  <TextBlock x:Name="HeadName1" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                  <TextBlock x:Name="HeadCount1" Style="{StaticResource Caption}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="3" Orientation="Horizontal" Spacing="10" Margin="6,0">' + sLineBreak +
    '                <Border Width="32" Height="32" CornerRadius="16" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                  <TextBlock x:Name="HeadInitials2" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '                <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                  <TextBlock x:Name="HeadName2" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                  <TextBlock x:Name="HeadCount2" Style="{StaticResource Caption}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="4" Orientation="Horizontal" Spacing="10" Margin="6,0">' + sLineBreak +
    '                <Border Width="32" Height="32" CornerRadius="16" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                  <TextBlock x:Name="HeadInitials3" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '                <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                  <TextBlock x:Name="HeadName3" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                  <TextBlock x:Name="HeadCount3" Style="{StaticResource Caption}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <ScrollViewer x:Name="DayScroller" Grid.Row="1" VerticalScrollBarVisibility="Auto">' + sLineBreak +
    '            <Grid x:Name="DayGrid" Padding="0,8,6,12">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="52" />' + sLineBreak +
    '                <ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel Grid.ColumnSpan="5">' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="08:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="09:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="10:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="11:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="12:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="13:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="14:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="15:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="16:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="17:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '                  <Grid Height="{StaticResource HourHeight}"><Border Height="1" VerticalAlignment="Top" Background="{StaticResource LineBrush}" /><TextBlock Text="18:00" Style="{StaticResource Caption' +
    '}" Margin="0,4,0,0" /></Grid>' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              ' + sLineBreak +
    '              <Grid x:Name="NowLine" Grid.ColumnSpan="5" VerticalAlignment="Top" Height="10" Margin="44,0,0,0" IsHitTestVisible="False">' + sLineBreak +
    '                <Border Height="2" VerticalAlignment="Center" Background="{StaticResource Accent}" Margin="6,0,0,0" />' + sLineBreak +
    '                <Ellipse Width="10" Height="10" HorizontalAlignment="Left" Fill="{StaticResource Accent}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '                <ItemsControl x:Name="Column0" Grid.Column="1" ItemTemplate="{StaticResource VisitTemplate}" />' + sLineBreak +
    '                <ItemsControl x:Name="Column1" Grid.Column="2" ItemTemplate="{StaticResource VisitTemplate}" />' + sLineBreak +
    '                <ItemsControl x:Name="Column2" Grid.Column="3" ItemTemplate="{StaticResource VisitTemplate}" />' + sLineBreak +
    '                <ItemsControl x:Name="Column3" Grid.Column="4" ItemTemplate="{StaticResource VisitTemplate}" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </ScrollViewer>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="BookPanel" Grid.Column="1" Width="320" Style="{StaticResource Glass}" Background="{StaticResource GlassStrongBrush}" Visibility="Collapsed">' + sLineBreak +
    '        <ScrollViewer VerticalScrollBarVisibility="Auto">' + sLineBreak +
    '          <StackPanel Spacing="14" Padding="0,0,4,0">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <TextBlock Style="{StaticResource CardTitle}" Text="New appointment" VerticalAlignment="Center" />' + sLineBreak +
    '              <Button x:Name="CloseBookButton" Style="{StaticResource Round}" Width="32" Height="32" HorizontalAlignment="Right" AutomationProperties.Name="Close" ToolTipService.ToolTip="Close">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="11" />' + sLineBreak +
    '              </Button>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <ComboBox x:Name="PatientBox" Header="Patient" HorizontalAlignment="Stretch" PlaceholderText="Choose a patient" />' + sLineBreak +
    '            <ComboBox x:Name="TherapistBox" Header="Therapist" HorizontalAlignment="Stretch" />' + sLineBreak +
    '            <ComboBox x:Name="BookDayBox" Header="Day" HorizontalAlignment="Stretch" />' + sLineBreak +
    '            <Grid ColumnSpacing="10">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <ComboBox x:Name="LengthBox" Header="Length" HorizontalAlignment="Stretch" />' + sLineBreak +
    '              <ComboBox x:Name="TimeBox" Grid.Column="1" Header="Free at" HorizontalAlignment="Stretch" PlaceholderText="No free time" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <ComboBox x:Name="KindBox" Header="Treatment" HorizontalAlignment="Stretch" />' + sLineBreak +
    '            <ComboBox x:Name="RoomBox" Header="Room" HorizontalAlignment="Stretch" />' + sLineBreak +
    '            <TextBlock x:Name="BookHint" Style="{StaticResource Caption}" TextWrapping="Wrap" />' + sLineBreak +
    '            <Grid ColumnSpacing="10" Margin="0,4,0,0">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '                <ColumnDefinition />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Button x:Name="CancelBookButton" Style="{StaticResource Ghost}" Content="Cancel" HorizontalAlignment="Stretch" />' + sLineBreak +
    '              <Button x:Name="BookButton" Grid.Column="1" Style="{StaticResource Primary}" Content="Book" HorizontalAlignment="Stretch" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </ScrollViewer>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:WeekText:TWinUITextBlock;F:PrevWeekButton:TWinUIButton;F:TodayButton:TWinUIButton;F:NextWeekButton:TWinUIButton;F:NewVisitButton:TWinUIButton;F:DayStrip:TWinUIGrid;F:DayButton0:T' +
    'WinUIToggleButton;F:DayName0:TWinUITextBlock;F:DayNumber0:TWinUITextBlock;F:DayCount0:TWinUITextBlock;F:DayButton1:TWinUIToggleButton;F:DayName1:TWinUITextBlock;F:DayNumber1:TWinUITextBlock;F:DayCount' +
    '1:TWinUITextBlock;F:DayButton2:TWinUIToggleButton;F:DayName2:TWinUITextBlock;F:DayNumber2:TWinUITextBlock;F:DayCount2:TWinUITextBlock;F:DayButton3:TWinUIToggleButton;F:DayName3:TWinUITextBlock;F:DayNu' +
    'mber3:TWinUITextBlock;F:DayCount3:TWinUITextBlock;F:DayButton4:TWinUIToggleButton;F:DayName4:TWinUITextBlock;F:DayNumber4:TWinUITextBlock;F:DayCount4:TWinUITextBlock;F:DayButton5:TWinUIToggleButton;F:' +
    'DayName5:TWinUITextBlock;F:DayNumber5:TWinUITextBlock;F:DayCount5:TWinUITextBlock;F:DayCard:TWinUIBorder;F:HeadInitials0:TWinUITextBlock;F:HeadName0:TWinUITextBlock;F:HeadCount0:TWinUITextBlock;F:Head' +
    'Initials1:TWinUITextBlock;F:HeadName1:TWinUITextBlock;F:HeadCount1:TWinUITextBlock;F:HeadInitials2:TWinUITextBlock;F:HeadName2:TWinUITextBlock;F:HeadCount2:TWinUITextBlock;F:HeadInitials3:TWinUITextBl' +
    'ock;F:HeadName3:TWinUITextBlock;F:HeadCount3:TWinUITextBlock;F:DayScroller:TWinUIScrollViewer;F:DayGrid:TWinUIGrid;F:NowLine:TWinUIGrid;F:Column0:TWinUIItemsControl;F:Column1:TWinUIItemsControl;F:Colu' +
    'mn2:TWinUIItemsControl;F:Column3:TWinUIItemsControl;F:BookPanel:TWinUIBorder;F:CloseBookButton:TWinUIButton;F:PatientBox:TWinUIComboBox;F:TherapistBox:TWinUIComboBox;F:BookDayBox:TWinUIComboBox;F:Leng' +
    'thBox:TWinUIComboBox;F:TimeBox:TWinUIComboBox;F:KindBox:TWinUIComboBox;F:RoomBox:TWinUIComboBox;F:BookHint:TWinUITextBlock;F:CancelBookButton:TWinUIButton;F:BookButton:TWinUIButton;E:BookButton.Click=' +
    'BookClick;E:BookDayBox.SelectionChanged=BookChanged;E:CancelBookButton.Click=CancelBookClick;E:CloseBookButton.Click=CancelBookClick;E:DayButton0.Click=DayClick;E:DayButton1.Click=DayClick;E:DayButton' +
    '2.Click=DayClick;E:DayButton3.Click=DayClick;E:DayButton4.Click=DayClick;E:DayButton5.Click=DayClick;E:LengthBox.SelectionChanged=BookChanged;E:NewVisitButton.Click=NewVisitClick;E:NextWeekButton.Clic' +
    'k=NextWeekClick;E:PrevWeekButton.Click=PrevWeekClick;E:TherapistBox.SelectionChanged=BookChanged;E:TodayButton.Click=TodayClick';
  {$ENDIF}

constructor TSchedulePageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'SchedulePage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TSchedulePageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  WeekText := FindElement<TWinUITextBlock>('WeekText');
  PrevWeekButton := FindElement<TWinUIButton>('PrevWeekButton');
  TodayButton := FindElement<TWinUIButton>('TodayButton');
  NextWeekButton := FindElement<TWinUIButton>('NextWeekButton');
  NewVisitButton := FindElement<TWinUIButton>('NewVisitButton');
  DayStrip := FindElement<TWinUIGrid>('DayStrip');
  DayButton0 := FindElement<TWinUIToggleButton>('DayButton0');
  DayName0 := FindElement<TWinUITextBlock>('DayName0');
  DayNumber0 := FindElement<TWinUITextBlock>('DayNumber0');
  DayCount0 := FindElement<TWinUITextBlock>('DayCount0');
  DayButton1 := FindElement<TWinUIToggleButton>('DayButton1');
  DayName1 := FindElement<TWinUITextBlock>('DayName1');
  DayNumber1 := FindElement<TWinUITextBlock>('DayNumber1');
  DayCount1 := FindElement<TWinUITextBlock>('DayCount1');
  DayButton2 := FindElement<TWinUIToggleButton>('DayButton2');
  DayName2 := FindElement<TWinUITextBlock>('DayName2');
  DayNumber2 := FindElement<TWinUITextBlock>('DayNumber2');
  DayCount2 := FindElement<TWinUITextBlock>('DayCount2');
  DayButton3 := FindElement<TWinUIToggleButton>('DayButton3');
  DayName3 := FindElement<TWinUITextBlock>('DayName3');
  DayNumber3 := FindElement<TWinUITextBlock>('DayNumber3');
  DayCount3 := FindElement<TWinUITextBlock>('DayCount3');
  DayButton4 := FindElement<TWinUIToggleButton>('DayButton4');
  DayName4 := FindElement<TWinUITextBlock>('DayName4');
  DayNumber4 := FindElement<TWinUITextBlock>('DayNumber4');
  DayCount4 := FindElement<TWinUITextBlock>('DayCount4');
  DayButton5 := FindElement<TWinUIToggleButton>('DayButton5');
  DayName5 := FindElement<TWinUITextBlock>('DayName5');
  DayNumber5 := FindElement<TWinUITextBlock>('DayNumber5');
  DayCount5 := FindElement<TWinUITextBlock>('DayCount5');
  DayCard := FindElement<TWinUIBorder>('DayCard');
  HeadInitials0 := FindElement<TWinUITextBlock>('HeadInitials0');
  HeadName0 := FindElement<TWinUITextBlock>('HeadName0');
  HeadCount0 := FindElement<TWinUITextBlock>('HeadCount0');
  HeadInitials1 := FindElement<TWinUITextBlock>('HeadInitials1');
  HeadName1 := FindElement<TWinUITextBlock>('HeadName1');
  HeadCount1 := FindElement<TWinUITextBlock>('HeadCount1');
  HeadInitials2 := FindElement<TWinUITextBlock>('HeadInitials2');
  HeadName2 := FindElement<TWinUITextBlock>('HeadName2');
  HeadCount2 := FindElement<TWinUITextBlock>('HeadCount2');
  HeadInitials3 := FindElement<TWinUITextBlock>('HeadInitials3');
  HeadName3 := FindElement<TWinUITextBlock>('HeadName3');
  HeadCount3 := FindElement<TWinUITextBlock>('HeadCount3');
  DayScroller := FindElement<TWinUIScrollViewer>('DayScroller');
  DayGrid := FindElement<TWinUIGrid>('DayGrid');
  NowLine := FindElement<TWinUIGrid>('NowLine');
  Column0 := FindElement<TWinUIItemsControl>('Column0');
  Column1 := FindElement<TWinUIItemsControl>('Column1');
  Column2 := FindElement<TWinUIItemsControl>('Column2');
  Column3 := FindElement<TWinUIItemsControl>('Column3');
  BookPanel := FindElement<TWinUIBorder>('BookPanel');
  CloseBookButton := FindElement<TWinUIButton>('CloseBookButton');
  PatientBox := FindElement<TWinUIComboBox>('PatientBox');
  TherapistBox := FindElement<TWinUIComboBox>('TherapistBox');
  BookDayBox := FindElement<TWinUIComboBox>('BookDayBox');
  LengthBox := FindElement<TWinUIComboBox>('LengthBox');
  TimeBox := FindElement<TWinUIComboBox>('TimeBox');
  KindBox := FindElement<TWinUIComboBox>('KindBox');
  RoomBox := FindElement<TWinUIComboBox>('RoomBox');
  BookHint := FindElement<TWinUITextBlock>('BookHint');
  CancelBookButton := FindElement<TWinUIButton>('CancelBookButton');
  BookButton := FindElement<TWinUIButton>('BookButton');
  // Event wiring
  // SchedulePage.xaml(254): Click="PrevWeekClick"
  PrevWeekButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('PrevWeekClick'));
  // SchedulePage.xaml(257): Click="TodayClick"
  TodayButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('TodayClick'));
  // SchedulePage.xaml(258): Click="NextWeekClick"
  NextWeekButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NextWeekClick'));
  // SchedulePage.xaml(261): Click="NewVisitClick"
  NewVisitButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NewVisitClick'));
  // SchedulePage.xaml(275): Click="DayClick"
  DayButton0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('DayClick'));
  // SchedulePage.xaml(285): Click="DayClick"
  DayButton1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('DayClick'));
  // SchedulePage.xaml(295): Click="DayClick"
  DayButton2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('DayClick'));
  // SchedulePage.xaml(305): Click="DayClick"
  DayButton3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('DayClick'));
  // SchedulePage.xaml(315): Click="DayClick"
  DayButton4.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('DayClick'));
  // SchedulePage.xaml(325): Click="DayClick"
  DayButton5.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('DayClick'));
  // SchedulePage.xaml(431): Click="CancelBookClick"
  CloseBookButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('CancelBookClick'));
  // SchedulePage.xaml(437): SelectionChanged="BookChanged"
  TherapistBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('BookChanged'));
  // SchedulePage.xaml(438): SelectionChanged="BookChanged"
  BookDayBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('BookChanged'));
  // SchedulePage.xaml(444): SelectionChanged="BookChanged"
  LengthBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('BookChanged'));
  // SchedulePage.xaml(455): Click="CancelBookClick"
  CancelBookButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('CancelBookClick'));
  // SchedulePage.xaml(456): Click="BookClick"
  BookButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('BookClick'));
end;

{$IFDEF DEBUG}
// Hot reload: SchedulePage.xaml edited in the IDE while the app runs
procedure TSchedulePageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
