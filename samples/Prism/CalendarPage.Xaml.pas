unit CalendarPage.Xaml;

{
  TCalendarPageBase: base class of the page TCalendarPage, generated from CalendarPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change CalendarPage.xaml or the published handlers of TCalendarPage
  in CalendarPage.pas; the build regenerates this unit.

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
  TCalendarPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;            // CalendarPage.xaml(231) <Grid>
    WeekText: TWinUITextBlock;     // CalendarPage.xaml(235) <TextBlock>
    WeekCard: TWinUIBorder;        // CalendarPage.xaml(244) <Border>
    DayName0: TWinUITextBlock;     // CalendarPage.xaml(256) <TextBlock>
    DayDisc0: TWinUIBorder;        // CalendarPage.xaml(257) <Border>
    DayNum0: TWinUITextBlock;      // CalendarPage.xaml(258) <TextBlock>
    DayName1: TWinUITextBlock;     // CalendarPage.xaml(262) <TextBlock>
    DayDisc1: TWinUIBorder;        // CalendarPage.xaml(263) <Border>
    DayNum1: TWinUITextBlock;      // CalendarPage.xaml(264) <TextBlock>
    DayName2: TWinUITextBlock;     // CalendarPage.xaml(268) <TextBlock>
    DayDisc2: TWinUIBorder;        // CalendarPage.xaml(269) <Border>
    DayNum2: TWinUITextBlock;      // CalendarPage.xaml(270) <TextBlock>
    DayName3: TWinUITextBlock;     // CalendarPage.xaml(274) <TextBlock>
    DayDisc3: TWinUIBorder;        // CalendarPage.xaml(275) <Border>
    DayNum3: TWinUITextBlock;      // CalendarPage.xaml(276) <TextBlock>
    DayName4: TWinUITextBlock;     // CalendarPage.xaml(280) <TextBlock>
    DayDisc4: TWinUIBorder;        // CalendarPage.xaml(281) <Border>
    DayNum4: TWinUITextBlock;      // CalendarPage.xaml(282) <TextBlock>
    EventLayer: TWinUIGrid;        // CalendarPage.xaml(315) <Grid>
    Ev0: TWinUIBorder;             // CalendarPage.xaml(316) <Border>
    EvTitle0: TWinUITextBlock;     // CalendarPage.xaml(319) <TextBlock>
    EvMeta0: TWinUITextBlock;      // CalendarPage.xaml(320) <TextBlock>
    Ev1: TWinUIBorder;             // CalendarPage.xaml(323) <Border>
    EvTitle1: TWinUITextBlock;     // CalendarPage.xaml(326) <TextBlock>
    EvMeta1: TWinUITextBlock;      // CalendarPage.xaml(327) <TextBlock>
    Ev2: TWinUIBorder;             // CalendarPage.xaml(330) <Border>
    EvTitle2: TWinUITextBlock;     // CalendarPage.xaml(333) <TextBlock>
    EvMeta2: TWinUITextBlock;      // CalendarPage.xaml(334) <TextBlock>
    Ev3: TWinUIBorder;             // CalendarPage.xaml(337) <Border>
    EvTitle3: TWinUITextBlock;     // CalendarPage.xaml(340) <TextBlock>
    EvMeta3: TWinUITextBlock;      // CalendarPage.xaml(341) <TextBlock>
    Ev4: TWinUIBorder;             // CalendarPage.xaml(344) <Border>
    EvTitle4: TWinUITextBlock;     // CalendarPage.xaml(347) <TextBlock>
    EvMeta4: TWinUITextBlock;      // CalendarPage.xaml(348) <TextBlock>
    Ev5: TWinUIBorder;             // CalendarPage.xaml(351) <Border>
    EvTitle5: TWinUITextBlock;     // CalendarPage.xaml(354) <TextBlock>
    EvMeta5: TWinUITextBlock;      // CalendarPage.xaml(355) <TextBlock>
    Ev6: TWinUIBorder;             // CalendarPage.xaml(358) <Border>
    EvTitle6: TWinUITextBlock;     // CalendarPage.xaml(361) <TextBlock>
    EvMeta6: TWinUITextBlock;      // CalendarPage.xaml(362) <TextBlock>
    Ev7: TWinUIBorder;             // CalendarPage.xaml(365) <Border>
    EvTitle7: TWinUITextBlock;     // CalendarPage.xaml(368) <TextBlock>
    EvMeta7: TWinUITextBlock;      // CalendarPage.xaml(369) <TextBlock>
    Ev8: TWinUIBorder;             // CalendarPage.xaml(372) <Border>
    EvTitle8: TWinUITextBlock;     // CalendarPage.xaml(375) <TextBlock>
    EvMeta8: TWinUITextBlock;      // CalendarPage.xaml(376) <TextBlock>
    Ev9: TWinUIBorder;             // CalendarPage.xaml(379) <Border>
    EvTitle9: TWinUITextBlock;     // CalendarPage.xaml(382) <TextBlock>
    EvMeta9: TWinUITextBlock;      // CalendarPage.xaml(383) <TextBlock>
    Ev10: TWinUIBorder;            // CalendarPage.xaml(386) <Border>
    EvTitle10: TWinUITextBlock;    // CalendarPage.xaml(389) <TextBlock>
    EvMeta10: TWinUITextBlock;     // CalendarPage.xaml(390) <TextBlock>
    Ev11: TWinUIBorder;            // CalendarPage.xaml(393) <Border>
    EvTitle11: TWinUITextBlock;    // CalendarPage.xaml(396) <TextBlock>
    EvMeta11: TWinUITextBlock;     // CalendarPage.xaml(397) <TextBlock>
    NowLine: TWinUIGrid;           // CalendarPage.xaml(400) <Grid>
    NextCard: TWinUIBorder;        // CalendarPage.xaml(410) <Border>
    NextList: TWinUIItemsControl;  // CalendarPage.xaml(413) <ItemsControl>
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
  // CalendarPage.xaml(1): the page; event attributes became the
  // wiring below, x:Class, x:DataType and RADWinUI attributes are removed
  PageXaml =
    '<Page xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml">' + sLineBreak +
    '  ' + sLineBreak +
    '  <Page.Resources>' + sLineBreak +
    '    <ResourceDictionary>' + sLineBreak +
    '      ' + sLineBreak +
    '      <SolidColorBrush x:Key="BaseBrush" Color="#080B26" />' + sLineBreak +
    '      <SolidColorBrush x:Key="PanelBrush" Color="#E6141842" />' + sLineBreak +
    '      <SolidColorBrush x:Key="CardBrush" Color="#D91A1F55" />' + sLineBreak +
    '      <SolidColorBrush x:Key="FieldBrush" Color="#B3232A6A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="PopupBrush" Color="#F7141842" />' + sLineBreak +
    '      <SolidColorBrush x:Key="RimBrush" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="LineBrush" Color="#0FFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextBrush" Color="#F2FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="MutedBrush" Color="#A6FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="FaintBrush" Color="#6BFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink08" Color="#08FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink0D" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink14" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink1F" Color="#1FFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink33" Color="#33FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Ink80" Color="#80FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="InkCC" Color="#CCFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="Accent" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentSoft" Color="#334F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentFaint" Color="#1A4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentText" Color="#7B84F8" />' + sLineBreak +
    '      <SolidColorBrush x:Key="OnAccent" Color="#FFFFFF" />' + sLineBreak +
    '      <LinearGradientBrush x:Key="AccentGradient" StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '        <GradientStop Color="#8F98FF" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#4F5BF5" Offset="0.55" />' + sLineBreak +
    '        <GradientStop Color="#2A33B8" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      ' + sLineBreak +
    '      <LinearGradientBrush x:Key="FunnelBrush" StartPoint="0,0" EndPoint="1,0">' + sLineBreak +
    '        <GradientStop Color="#8C4F5BF5" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#664F5BF5" Offset="0.55" />' + sLineBreak +
    '        <GradientStop Color="#F24F5BF5" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      <LinearGradientBrush x:Key="BarBrush" StartPoint="0,0" EndPoint="1,0">' + sLineBreak +
    '        <GradientStop Color="#8F98FF" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#4F5BF5" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '      <SolidColorBrush x:Key="GoodBrush" Color="#4ADE9A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="GoodSoftBrush" Color="#244ADE9A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="WarmBrush" Color="#F5B84A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="WarmSoftBrush" Color="#24F5B84A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="HotBrush" Color="#FF6B7D" />' + sLineBreak +
    '      <SolidColorBrush x:Key="HotSoftBrush" Color="#24FF6B7D" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ColdBrush" Color="#7CB2FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ColdSoftBrush" Color="#247CB2FF" />' + sLineBreak +
    '      ' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBackground" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBackgroundPointerOver" Color="#8F98FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBackgroundPressed" Color="#2A33B8" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonForeground" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonForegroundPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonForegroundPressed" Color="#E6FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBorderBrush" Color="Transparent" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBorderBrushPointerOver" Color="Transparent" />' + sLineBreak +
    '      <SolidColorBrush x:Key="AccentButtonBorderBrushPressed" Color="Transparent" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBackground" Color="#B3232A6A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBackgroundPointerOver" Color="#1FFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBackgroundPressed" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBorderBrush" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBorderBrushPointerOver" Color="#26FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonBorderBrushPressed" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonForeground" Color="#E6FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonForegroundPointerOver" Color="#FFFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ButtonForegroundPressed" Color="#B3FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackground" Color="#00232A6A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundPointerOver" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBorderBrush" Color="#00FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonForeground" Color="#B3FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundChecked" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPointerOver" Color="#8F98FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBackgroundCheckedPressed" Color="#2A33B8" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonForegroundChecked" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonForegroundCheckedPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonForegroundCheckedPressed" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBorderBrushChecked" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleButtonBorderBrushCheckedPointerOver" Color="#8F98FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchFillOn" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchFillOnPointerOver" Color="#8F98FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchFillOnPressed" Color="#2A33B8" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchKnobFillOn" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchKnobFillOnPointerOver" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ToggleSwitchKnobFillOnPressed" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderTrackValueFill" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderTrackValueFillPointerOver" Color="#8F98FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderTrackValueFillPressed" Color="#2A33B8" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderThumbBackground" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="SliderThumbBackgroundPointerOver" Color="#8F98FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundPointerOver" Color="#0DFFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundSelected" Color="#294F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPointerOver" Color="#334F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemBackgroundSelectedPressed" Color="#1F4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ListViewItemSelectionIndicatorBrush" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="ProgressBarForeground" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="CheckBoxCheckBackgroundFillChecked" Color="#4F5BF5" />' + sLineBreak +
    '      <SolidColorBrush x:Key="CheckBoxCheckBackgroundFillCheckedPointerOver" Color="#8F98FF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="CheckBoxCheckGlyphForegroundChecked" Color="#FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBackground" Color="#B3232A6A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBackgroundPointerOver" Color="#CC232A6A" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBackgroundFocused" Color="#FF1A1F55" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBorderBrush" Color="#14FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlBorderBrushPointerOver" Color="#26FFFFFF" />' + sLineBreak +
    '      <SolidColorBrush x:Key="TextControlForeground" Color="#F2FFFFFF" />' + sLineBreak +
    '      ' + sLineBreak +
    '      <Style x:Key="Card" TargetType="Border">' + sLineBreak +
    '        <Setter Property="Background" Value="{StaticResource CardBrush}" />' + sLineBreak +
    '        <Setter Property="BorderBrush" Value="{StaticResource RimBrush}" />' + sLineBreak +
    '        <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="18" />' + sLineBreak +
    '        <Setter Property="Padding" Value="20,18" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Field" TargetType="Border">' + sLineBreak +
    '        <Setter Property="Background" Value="{StaticResource FieldBrush}" />' + sLineBreak +
    '        <Setter Property="BorderBrush" Value="{StaticResource RimBrush}" />' + sLineBreak +
    '        <Setter Property="BorderThickness" Value="1" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '        <Setter Property="Padding" Value="12,10" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="PageTitle" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="30" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Headline" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="24" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="CardTitle" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="15" />' + sLineBreak +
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
    '      <Style x:Key="Overline" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="10.5" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="CharacterSpacing" Value="110" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource FaintBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Value" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="28" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Big" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="40" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource TextBrush}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Avatar" TargetType="Border">' + sLineBreak +
    '        <Setter Property="Width" Value="32" />' + sLineBreak +
    '        <Setter Property="Height" Value="32" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '        <Setter Property="Background" Value="{StaticResource AccentSoft}" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="AvatarText" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '        <Setter Property="Foreground" Value="{StaticResource AccentText}" />' + sLineBreak +
    '        <Setter Property="HorizontalAlignment" Value="Center" />' + sLineBreak +
    '        <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Pill" TargetType="Border">' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="10" />' + sLineBreak +
    '        <Setter Property="Padding" Value="8,2" />' + sLineBreak +
    '        <Setter Property="HorizontalAlignment" Value="Left" />' + sLineBreak +
    '        <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="PillText" TargetType="TextBlock">' + sLineBreak +
    '        <Setter Property="FontSize" Value="11" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Chip" TargetType="Button">' + sLineBreak +
    '        <Setter Property="Padding" Value="14,7" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '        <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Primary" TargetType="Button" BasedOn="{StaticResource AccentButtonStyle}">' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '        <Setter Property="Padding" Value="16,9" />' + sLineBreak +
    '        <Setter Property="FontWeight" Value="SemiBold" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Ghost" TargetType="Button">' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="12" />' + sLineBreak +
    '        <Setter Property="Padding" Value="14,8" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Square" TargetType="Button">' + sLineBreak +
    '        <Setter Property="Width" Value="36" />' + sLineBreak +
    '        <Setter Property="Height" Value="36" />' + sLineBreak +
    '        <Setter Property="Padding" Value="0" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="11" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '      <Style x:Key="Segment" TargetType="ToggleButton">' + sLineBreak +
    '        <Setter Property="Padding" Value="14,6" />' + sLineBreak +
    '        <Setter Property="MinHeight" Value="30" />' + sLineBreak +
    '        <Setter Property="CornerRadius" Value="9" />' + sLineBreak +
    '        <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '        <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '      </Style>' + sLineBreak +
    '    </ResourceDictionary>' + sLineBreak +
    '  </Page.Resources>' + sLineBreak +
    '  <Grid Padding="2,4,10,16" RowSpacing="14" ColumnSpacing="14">' + sLineBreak +
    '    <Grid.RowDefinitions>' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '      <RowDefinition Height="*" />' + sLineBreak +
    '    </Grid.RowDefinitions>' + sLineBreak +
    '    <Grid.ColumnDefinitions>' + sLineBreak +
    '      <ColumnDefinition Width="*" />' + sLineBreak +
    '      <ColumnDefinition Width="300" />' + sLineBreak +
    '    </Grid.ColumnDefinitions>' + sLineBreak +
    '    <Grid x:Name="Header" Grid.ColumnSpan="2" Margin="4,6,0,0">' + sLineBreak +
    '      <StackPanel Spacing="2">' + sLineBreak +
    '        <TextBlock Text="CRM" Style="{StaticResource Caption}" />' + sLineBreak +
    '        <TextBlock Text="Calendar" Style="{StaticResource PageTitle}" />' + sLineBreak +
    '        <TextBlock x:Name="WeekText" Text="This week - 10 events" Style="{StaticResource Label}" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <StackPanel Orientation="Horizontal" Spacing="8" HorizontalAlignment="Right" VerticalAlignment="Center">' + sLineBreak +
    '        <Button Style="{StaticResource Square}" AutomationProperties.Name="Previous week" ToolTipService.ToolTip="Previous week" x:Name="_rw1"><FontIcon Glyph="" FontSize="12" /></Button>' + sLineBreak +
    '        <Button Style="{StaticResource Ghost}" Content="This week" x:Name="_rw2" />' + sLineBreak +
    '        <Button Style="{StaticResource Square}" AutomationProperties.Name="Next week" ToolTipService.ToolTip="Next week" x:Name="_rw3"><FontIcon Glyph="" FontSize="12" /></Button>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Border x:Name="WeekCard" Grid.Row="1" Style="{StaticResource Card}" Padding="16,14,16,0">' + sLineBreak +
    '      <Grid RowSpacing="10">' + sLineBreak +
    '        <Grid.RowDefinitions>' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="*" />' + sLineBreak +
    '        </Grid.RowDefinitions>' + sLineBreak +
    '        <Grid>' + sLineBreak +
    '          <Grid.ColumnDefinitions>' + sLineBreak +
    '            <ColumnDefinition Width="52" />' + sLineBreak +
    '            <ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" />' + sLineBreak +
    '          </Grid.ColumnDefinitions>' + sLineBreak +
    '          <StackPanel Grid.Column="1" HorizontalAlignment="Center" Spacing="2">' + sLineBreak +
    '            <TextBlock x:Name="DayName0" Text="Mon" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Border x:Name="DayDisc0" Width="34" Height="34" CornerRadius="17">' + sLineBreak +
    '              <TextBlock x:Name="DayNum0" Text="15" FontSize="15" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <StackPanel Grid.Column="2" HorizontalAlignment="Center" Spacing="2">' + sLineBreak +
    '            <TextBlock x:Name="DayName1" Text="Mon" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Border x:Name="DayDisc1" Width="34" Height="34" CornerRadius="17">' + sLineBreak +
    '              <TextBlock x:Name="DayNum1" Text="15" FontSize="15" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <StackPanel Grid.Column="3" HorizontalAlignment="Center" Spacing="2">' + sLineBreak +
    '            <TextBlock x:Name="DayName2" Text="Mon" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Border x:Name="DayDisc2" Width="34" Height="34" CornerRadius="17">' + sLineBreak +
    '              <TextBlock x:Name="DayNum2" Text="15" FontSize="15" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <StackPanel Grid.Column="4" HorizontalAlignment="Center" Spacing="2">' + sLineBreak +
    '            <TextBlock x:Name="DayName3" Text="Mon" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Border x:Name="DayDisc3" Width="34" Height="34" CornerRadius="17">' + sLineBreak +
    '              <TextBlock x:Name="DayNum3" Text="15" FontSize="15" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <StackPanel Grid.Column="5" HorizontalAlignment="Center" Spacing="2">' + sLineBreak +
    '            <TextBlock x:Name="DayName4" Text="Mon" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Border x:Name="DayDisc4" Width="34" Height="34" CornerRadius="17">' + sLineBreak +
    '              <TextBlock x:Name="DayNum4" Text="15" FontSize="15" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '        <ScrollViewer Grid.Row="1" HorizontalScrollMode="Disabled">' + sLineBreak +
    '          <Grid Height="600" Margin="0,8,0,16">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="52" />' + sLineBreak +
    '              <ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <TextBlock Text="8:00" FontSize="11" Margin="0,-7,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,0,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="9:00" FontSize="11" Margin="0,49,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,56,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="10:00" FontSize="11" Margin="0,105,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,112,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="11:00" FontSize="11" Margin="0,161,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,168,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="12:00" FontSize="11" Margin="0,217,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,224,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="13:00" FontSize="11" Margin="0,273,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,280,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="14:00" FontSize="11" Margin="0,329,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,336,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="15:00" FontSize="11" Margin="0,385,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,392,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="16:00" FontSize="11" Margin="0,441,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,448,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="17:00" FontSize="11" Margin="0,497,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,504,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <TextBlock Text="18:00" FontSize="11" Margin="0,553,0,0" VerticalAlignment="Top" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <Rectangle Grid.Column="1" Grid.ColumnSpan="5" Height="1" VerticalAlignment="Top" Margin="0,560,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            ' + sLineBreak +
    '            <Grid x:Name="EventLayer" Grid.Column="1" Grid.ColumnSpan="5">' + sLineBreak +
    '              <Border x:Name="Ev0" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle0" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta0" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev1" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle1" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta1" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev2" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle2" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta2" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev3" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle3" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta3" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev4" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle4" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta4" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev5" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle5" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta5" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev6" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle6" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta6" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev7" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle7" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta7" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev8" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle8" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta8" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev9" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="{' +
    'StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle9" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta9" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev10" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="' +
    '{StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle10" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta10" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border x:Name="Ev11" HorizontalAlignment="Left" VerticalAlignment="Top" CornerRadius="10" Padding="10,6" BorderThickness="3,0,0,0" Background="{StaticResource AccentSoft}" BorderBrush="' +
    '{StaticResource Accent}" Visibility="Collapsed">' + sLineBreak +
    '                <StackPanel>' + sLineBreak +
    '                  <TextBlock x:Name="EvTitle11" FontSize="12" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock x:Name="EvMeta11" FontSize="11" TextTrimming="CharacterEllipsis" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Grid x:Name="NowLine" VerticalAlignment="Top" HorizontalAlignment="Left" IsHitTestVisible="False">' + sLineBreak +
    '                <Rectangle Height="2" Fill="{StaticResource HotBrush}" VerticalAlignment="Center" />' + sLineBreak +
    '                <Ellipse Width="10" Height="10" Fill="{StaticResource HotBrush}" HorizontalAlignment="Left" Margin="-5,0,0,0" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </ScrollViewer>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '' + sLineBreak +
    '    <Border x:Name="NextCard" Grid.Row="1" Grid.Column="1" Style="{StaticResource Card}">' + sLineBreak +
    '      <StackPanel Spacing="12">' + sLineBreak +
    '        <TextBlock Text="Coming up" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '        <ItemsControl x:Name="NextList">' + sLineBreak +
    '          <ItemsControl.ItemTemplate>' + sLineBreak +
    '            <DataTemplate>' + sLineBreak +
    '              <Grid ColumnSpacing="12" Margin="0,0,0,14">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                  <ColumnDefinition Width="*" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Width="4" CornerRadius="2" Background="{StaticResource Accent}" />' + sLineBreak +
    '                <StackPanel Grid.Column="1" Spacing="2">' + sLineBreak +
    '                  <TextBlock Text="{Binding Title}" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock Text="{Binding Who}" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                  <TextBlock Text="{Binding When}" FontSize="11.5" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </DataTemplate>' + sLineBreak +
    '          </ItemsControl.ItemTemplate>' + sLineBreak +
    '        </ItemsControl>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:WeekText:TWinUITextBlock;F:WeekCard:TWinUIBorder;F:DayName0:TWinUITextBlock;F:DayDisc0:TWinUIBorder;F:DayNum0:TWinUITextBlock;F:DayName1:TWinUITextBlock;F:DayDisc1:TWinUIBorder;F' +
    ':DayNum1:TWinUITextBlock;F:DayName2:TWinUITextBlock;F:DayDisc2:TWinUIBorder;F:DayNum2:TWinUITextBlock;F:DayName3:TWinUITextBlock;F:DayDisc3:TWinUIBorder;F:DayNum3:TWinUITextBlock;F:DayName4:TWinUIText' +
    'Block;F:DayDisc4:TWinUIBorder;F:DayNum4:TWinUITextBlock;F:EventLayer:TWinUIGrid;F:Ev0:TWinUIBorder;F:EvTitle0:TWinUITextBlock;F:EvMeta0:TWinUITextBlock;F:Ev1:TWinUIBorder;F:EvTitle1:TWinUITextBlock;F:' +
    'EvMeta1:TWinUITextBlock;F:Ev2:TWinUIBorder;F:EvTitle2:TWinUITextBlock;F:EvMeta2:TWinUITextBlock;F:Ev3:TWinUIBorder;F:EvTitle3:TWinUITextBlock;F:EvMeta3:TWinUITextBlock;F:Ev4:TWinUIBorder;F:EvTitle4:TW' +
    'inUITextBlock;F:EvMeta4:TWinUITextBlock;F:Ev5:TWinUIBorder;F:EvTitle5:TWinUITextBlock;F:EvMeta5:TWinUITextBlock;F:Ev6:TWinUIBorder;F:EvTitle6:TWinUITextBlock;F:EvMeta6:TWinUITextBlock;F:Ev7:TWinUIBord' +
    'er;F:EvTitle7:TWinUITextBlock;F:EvMeta7:TWinUITextBlock;F:Ev8:TWinUIBorder;F:EvTitle8:TWinUITextBlock;F:EvMeta8:TWinUITextBlock;F:Ev9:TWinUIBorder;F:EvTitle9:TWinUITextBlock;F:EvMeta9:TWinUITextBlock;' +
    'F:Ev10:TWinUIBorder;F:EvTitle10:TWinUITextBlock;F:EvMeta10:TWinUITextBlock;F:Ev11:TWinUIBorder;F:EvTitle11:TWinUITextBlock;F:EvMeta11:TWinUITextBlock;F:NowLine:TWinUIGrid;F:NextCard:TWinUIBorder;F:Nex' +
    'tList:TWinUIItemsControl;E:EventLayer.SizeChanged=LayerSizeChanged;E:_rw1.Click=PreviousClick;E:_rw2.Click=TodayClick;E:_rw3.Click=NextClick';
  {$ENDIF}

constructor TCalendarPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'CalendarPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TCalendarPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  WeekText := FindElement<TWinUITextBlock>('WeekText');
  WeekCard := FindElement<TWinUIBorder>('WeekCard');
  DayName0 := FindElement<TWinUITextBlock>('DayName0');
  DayDisc0 := FindElement<TWinUIBorder>('DayDisc0');
  DayNum0 := FindElement<TWinUITextBlock>('DayNum0');
  DayName1 := FindElement<TWinUITextBlock>('DayName1');
  DayDisc1 := FindElement<TWinUIBorder>('DayDisc1');
  DayNum1 := FindElement<TWinUITextBlock>('DayNum1');
  DayName2 := FindElement<TWinUITextBlock>('DayName2');
  DayDisc2 := FindElement<TWinUIBorder>('DayDisc2');
  DayNum2 := FindElement<TWinUITextBlock>('DayNum2');
  DayName3 := FindElement<TWinUITextBlock>('DayName3');
  DayDisc3 := FindElement<TWinUIBorder>('DayDisc3');
  DayNum3 := FindElement<TWinUITextBlock>('DayNum3');
  DayName4 := FindElement<TWinUITextBlock>('DayName4');
  DayDisc4 := FindElement<TWinUIBorder>('DayDisc4');
  DayNum4 := FindElement<TWinUITextBlock>('DayNum4');
  EventLayer := FindElement<TWinUIGrid>('EventLayer');
  Ev0 := FindElement<TWinUIBorder>('Ev0');
  EvTitle0 := FindElement<TWinUITextBlock>('EvTitle0');
  EvMeta0 := FindElement<TWinUITextBlock>('EvMeta0');
  Ev1 := FindElement<TWinUIBorder>('Ev1');
  EvTitle1 := FindElement<TWinUITextBlock>('EvTitle1');
  EvMeta1 := FindElement<TWinUITextBlock>('EvMeta1');
  Ev2 := FindElement<TWinUIBorder>('Ev2');
  EvTitle2 := FindElement<TWinUITextBlock>('EvTitle2');
  EvMeta2 := FindElement<TWinUITextBlock>('EvMeta2');
  Ev3 := FindElement<TWinUIBorder>('Ev3');
  EvTitle3 := FindElement<TWinUITextBlock>('EvTitle3');
  EvMeta3 := FindElement<TWinUITextBlock>('EvMeta3');
  Ev4 := FindElement<TWinUIBorder>('Ev4');
  EvTitle4 := FindElement<TWinUITextBlock>('EvTitle4');
  EvMeta4 := FindElement<TWinUITextBlock>('EvMeta4');
  Ev5 := FindElement<TWinUIBorder>('Ev5');
  EvTitle5 := FindElement<TWinUITextBlock>('EvTitle5');
  EvMeta5 := FindElement<TWinUITextBlock>('EvMeta5');
  Ev6 := FindElement<TWinUIBorder>('Ev6');
  EvTitle6 := FindElement<TWinUITextBlock>('EvTitle6');
  EvMeta6 := FindElement<TWinUITextBlock>('EvMeta6');
  Ev7 := FindElement<TWinUIBorder>('Ev7');
  EvTitle7 := FindElement<TWinUITextBlock>('EvTitle7');
  EvMeta7 := FindElement<TWinUITextBlock>('EvMeta7');
  Ev8 := FindElement<TWinUIBorder>('Ev8');
  EvTitle8 := FindElement<TWinUITextBlock>('EvTitle8');
  EvMeta8 := FindElement<TWinUITextBlock>('EvMeta8');
  Ev9 := FindElement<TWinUIBorder>('Ev9');
  EvTitle9 := FindElement<TWinUITextBlock>('EvTitle9');
  EvMeta9 := FindElement<TWinUITextBlock>('EvMeta9');
  Ev10 := FindElement<TWinUIBorder>('Ev10');
  EvTitle10 := FindElement<TWinUITextBlock>('EvTitle10');
  EvMeta10 := FindElement<TWinUITextBlock>('EvMeta10');
  Ev11 := FindElement<TWinUIBorder>('Ev11');
  EvTitle11 := FindElement<TWinUITextBlock>('EvTitle11');
  EvMeta11 := FindElement<TWinUITextBlock>('EvMeta11');
  NowLine := FindElement<TWinUIGrid>('NowLine');
  NextCard := FindElement<TWinUIBorder>('NextCard');
  NextList := FindElement<TWinUIItemsControl>('NextList');
  // Event wiring
  // CalendarPage.xaml(238): Click="PreviousClick"
  FindElement<TWinUIButton>('_rw1').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('PreviousClick'));
  // CalendarPage.xaml(239): Click="TodayClick"
  FindElement<TWinUIButton>('_rw2').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('TodayClick'));
  // CalendarPage.xaml(240): Click="NextClick"
  FindElement<TWinUIButton>('_rw3').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NextClick'));
  // CalendarPage.xaml(315): SizeChanged="LayerSizeChanged"
  EventLayer.OnSizeChanged := TWinUISizeChangedEventHandler(PublishedMethod('LayerSizeChanged'));
end;

{$IFDEF DEBUG}
// Hot reload: CalendarPage.xaml edited in the IDE while the app runs
procedure TCalendarPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
