unit ReportsPage.Xaml;

{
  TReportsPageBase: base class of the page TReportsPage, generated from ReportsPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change ReportsPage.xaml or the published handlers of TReportsPage
  in ReportsPage.pas; the build regenerates this unit.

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
  TReportsPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;           // ReportsPage.xaml(223) <Grid>
    RateCard: TWinUIBorder;       // ReportsPage.xaml(236) <Border>
    Ring: TWinUIGrid;             // ReportsPage.xaml(240) <Grid>
    RingTrack: TWinUIPolyline;    // ReportsPage.xaml(241) <Polyline>
    RingArc: TWinUIPolyline;      // ReportsPage.xaml(242) <Polyline>
    RateText: TWinUITextBlock;    // ReportsPage.xaml(244) <TextBlock>
    BarsCard: TWinUIBorder;       // ReportsPage.xaml(255) <Border>
    BarsHint: TWinUITextBlock;    // ReportsPage.xaml(260) <TextBlock>
    BarValue0: TWinUITextBlock;   // ReportsPage.xaml(265) <TextBlock>
    Bar0: TWinUIBorder;           // ReportsPage.xaml(266) <Border>
    BarMonth0: TWinUITextBlock;   // ReportsPage.xaml(267) <TextBlock>
    BarValue1: TWinUITextBlock;   // ReportsPage.xaml(270) <TextBlock>
    Bar1: TWinUIBorder;           // ReportsPage.xaml(271) <Border>
    BarMonth1: TWinUITextBlock;   // ReportsPage.xaml(272) <TextBlock>
    BarValue2: TWinUITextBlock;   // ReportsPage.xaml(275) <TextBlock>
    Bar2: TWinUIBorder;           // ReportsPage.xaml(276) <Border>
    BarMonth2: TWinUITextBlock;   // ReportsPage.xaml(277) <TextBlock>
    BarValue3: TWinUITextBlock;   // ReportsPage.xaml(280) <TextBlock>
    Bar3: TWinUIBorder;           // ReportsPage.xaml(281) <Border>
    BarMonth3: TWinUITextBlock;   // ReportsPage.xaml(282) <TextBlock>
    BarValue4: TWinUITextBlock;   // ReportsPage.xaml(285) <TextBlock>
    Bar4: TWinUIBorder;           // ReportsPage.xaml(286) <Border>
    BarMonth4: TWinUITextBlock;   // ReportsPage.xaml(287) <TextBlock>
    BarValue5: TWinUITextBlock;   // ReportsPage.xaml(290) <TextBlock>
    Bar5: TWinUIBorder;           // ReportsPage.xaml(291) <Border>
    BarMonth5: TWinUITextBlock;   // ReportsPage.xaml(292) <TextBlock>
    BarValue6: TWinUITextBlock;   // ReportsPage.xaml(295) <TextBlock>
    Bar6: TWinUIBorder;           // ReportsPage.xaml(296) <Border>
    BarMonth6: TWinUITextBlock;   // ReportsPage.xaml(297) <TextBlock>
    BarValue7: TWinUITextBlock;   // ReportsPage.xaml(300) <TextBlock>
    Bar7: TWinUIBorder;           // ReportsPage.xaml(301) <Border>
    BarMonth7: TWinUITextBlock;   // ReportsPage.xaml(302) <TextBlock>
    BarValue8: TWinUITextBlock;   // ReportsPage.xaml(305) <TextBlock>
    Bar8: TWinUIBorder;           // ReportsPage.xaml(306) <Border>
    BarMonth8: TWinUITextBlock;   // ReportsPage.xaml(307) <TextBlock>
    BarValue9: TWinUITextBlock;   // ReportsPage.xaml(310) <TextBlock>
    Bar9: TWinUIBorder;           // ReportsPage.xaml(311) <Border>
    BarMonth9: TWinUITextBlock;   // ReportsPage.xaml(312) <TextBlock>
    BarValue10: TWinUITextBlock;  // ReportsPage.xaml(315) <TextBlock>
    Bar10: TWinUIBorder;          // ReportsPage.xaml(316) <Border>
    BarMonth10: TWinUITextBlock;  // ReportsPage.xaml(317) <TextBlock>
    BarValue11: TWinUITextBlock;  // ReportsPage.xaml(320) <TextBlock>
    Bar11: TWinUIBorder;          // ReportsPage.xaml(321) <Border>
    BarMonth11: TWinUITextBlock;  // ReportsPage.xaml(322) <TextBlock>
    TeamCard: TWinUIBorder;       // ReportsPage.xaml(328) <Border>
    Leader0: TWinUIGrid;          // ReportsPage.xaml(332) <Grid>
    LeaderBar0: TWinUIBorder;     // ReportsPage.xaml(344) <Border>
    Leader1: TWinUIGrid;          // ReportsPage.xaml(352) <Grid>
    LeaderBar1: TWinUIBorder;     // ReportsPage.xaml(364) <Border>
    Leader2: TWinUIGrid;          // ReportsPage.xaml(372) <Grid>
    LeaderBar2: TWinUIBorder;     // ReportsPage.xaml(384) <Border>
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
  // ReportsPage.xaml(1): the page; event attributes became the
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
    '  <ScrollViewer HorizontalScrollMode="Disabled" VerticalScrollBarVisibility="Auto">' + sLineBreak +
    '    <StackPanel Spacing="14" Padding="2,4,10,24" MaxWidth="1500">' + sLineBreak +
    '      <Grid x:Name="Header" Margin="4,6,0,0">' + sLineBreak +
    '        <StackPanel Spacing="2">' + sLineBreak +
    '          <TextBlock Text="CRM" Style="{StaticResource Caption}" />' + sLineBreak +
    '          <TextBlock Text="Reports" Style="{StaticResource PageTitle}" />' + sLineBreak +
    '          <TextBlock Text="The year so far" Style="{StaticResource Label}" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '      <Grid ColumnSpacing="14">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="320" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="RateCard" Style="{StaticResource Card}">' + sLineBreak +
    '          <StackPanel Spacing="4">' + sLineBreak +
    '            <TextBlock Text="Win rate" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBlock Text="Deals won of deals closed" Style="{StaticResource Caption}" />' + sLineBreak +
    '            <Grid x:Name="Ring" Width="190" Height="190" Margin="0,18,0,8" HorizontalAlignment="Center">' + sLineBreak +
    '              <Polyline x:Name="RingTrack" Stroke="{StaticResource Ink14}" StrokeThickness="16" />' + sLineBreak +
    '              <Polyline x:Name="RingArc" Stroke="{StaticResource Accent}" StrokeThickness="16" StrokeStartLineCap="Round" StrokeEndLineCap="Round" />' + sLineBreak +
    '              <StackPanel HorizontalAlignment="Center" VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock x:Name="RateText" Text="38%" Style="{StaticResource Big}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock Text="up from 31%" FontSize="12" HorizontalAlignment="Center" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Grid Margin="0,8,0,0">' + sLineBreak +
    '              <StackPanel><TextBlock Text="Won" Style="{StaticResource Caption}" /><TextBlock Text="122" FontSize="18" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" /></StackPanel>' + sLineBreak +
    '              <StackPanel HorizontalAlignment="Right"><TextBlock Text="Lost" Style="{StaticResource Caption}" HorizontalAlignment="Right" /><TextBlock Text="199" FontSize="18" FontWeight="SemiBold" Ho' +
    'rizontalAlignment="Right" Foreground="{StaticResource TextBrush}" /></StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="BarsCard" Grid.Column="1" Style="{StaticResource Card}">' + sLineBreak +
    '          <Grid RowSpacing="8">' + sLineBreak +
    '            <Grid.RowDefinitions><RowDefinition Height="Auto" /><RowDefinition Height="*" /></Grid.RowDefinitions>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock Text="Deals won per month" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '              <TextBlock x:Name="BarsHint" Text="122 this year, best in October" Style="{StaticResource Caption}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <Grid Grid.Row="1" Height="240" ColumnSpacing="6">' + sLineBreak +
    '              <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefin' +
    'ition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /></' +
    'Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Grid.Column="0" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue0" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar0" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth0" Text="Jan" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="1" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue1" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar1" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth1" Text="Feb" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="2" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue2" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar2" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth2" Text="Mar" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="3" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue3" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar3" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth3" Text="Apr" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="4" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue4" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar4" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth4" Text="May" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="5" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue5" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar5" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth5" Text="Jun" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="6" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue6" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar6" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth6" Text="Jul" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="7" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue7" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar7" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth7" Text="Aug" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="8" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue8" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar8" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth8" Text="Sep" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="9" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue9" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar9" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth9" Text="Oct" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="10" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue10" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar10" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth10" Text="Nov" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="11" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '              <TextBlock x:Name="BarValue11" Text="38" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Bar11" Width="22" Height="80" CornerRadius="6,6,3,3" HorizontalAlignment="Center" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="BarMonth11" Text="Dec" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '      <Border x:Name="TeamCard" Style="{StaticResource Card}">' + sLineBreak +
    '        <StackPanel>' + sLineBreak +
    '          <TextBlock Text="Leaderboard" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '          <TextBlock Text="Revenue won this year" Style="{StaticResource Caption}" Margin="0,0,0,6" />' + sLineBreak +
    '          <Grid x:Name="Leader0" ColumnSpacing="12" Margin="0,8,0,8">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Border Style="{StaticResource Avatar}" Width="38" Height="38" CornerRadius="19"><TextBlock Text="ND" Style="{StaticResource AvatarText}" /></Border>' + sLineBreak +
    '            <StackPanel Grid.Column="1" Spacing="5" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="Nora Duarte" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              <Grid Height="6">' + sLineBreak +
    '                <Grid.ColumnDefinitions><ColumnDefinition Width="100*" /><ColumnDefinition Width="0*" /></Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="3" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="LeaderBar0" CornerRadius="3" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="$412k" FontSize="14" FontWeight="SemiBold" HorizontalAlignment="Right" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              <TextBlock Text="14 deals won" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Grid x:Name="Leader1" ColumnSpacing="12" Margin="0,8,0,8">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Border Style="{StaticResource Avatar}" Width="38" Height="38" CornerRadius="19"><TextBlock Text="CM" Style="{StaticResource AvatarText}" /></Border>' + sLineBreak +
    '            <StackPanel Grid.Column="1" Spacing="5" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="Chris Moreau" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              <Grid Height="6">' + sLineBreak +
    '                <Grid.ColumnDefinitions><ColumnDefinition Width="78*" /><ColumnDefinition Width="22*" /></Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="3" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="LeaderBar1" CornerRadius="3" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="$321k" FontSize="14" FontWeight="SemiBold" HorizontalAlignment="Right" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              <TextBlock Text="11 deals won" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Grid x:Name="Leader2" ColumnSpacing="12" Margin="0,8,0,8">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Border Style="{StaticResource Avatar}" Width="38" Height="38" CornerRadius="19"><TextBlock Text="JK" Style="{StaticResource AvatarText}" /></Border>' + sLineBreak +
    '            <StackPanel Grid.Column="1" Spacing="5" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="Jonas Kade" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              <Grid Height="6">' + sLineBreak +
    '                <Grid.ColumnDefinitions><ColumnDefinition Width="61*" /><ColumnDefinition Width="39*" /></Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="3" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="LeaderBar2" CornerRadius="3" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="$252k" FontSize="14" FontWeight="SemiBold" HorizontalAlignment="Right" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              <TextBlock Text="9 deals won" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '    </StackPanel>' + sLineBreak +
    '  </ScrollViewer>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:RateCard:TWinUIBorder;F:Ring:TWinUIGrid;F:RingTrack:TWinUIPolyline;F:RingArc:TWinUIPolyline;F:RateText:TWinUITextBlock;F:BarsCard:TWinUIBorder;F:BarsHint:TWinUITextBlock;F:BarVal' +
    'ue0:TWinUITextBlock;F:Bar0:TWinUIBorder;F:BarMonth0:TWinUITextBlock;F:BarValue1:TWinUITextBlock;F:Bar1:TWinUIBorder;F:BarMonth1:TWinUITextBlock;F:BarValue2:TWinUITextBlock;F:Bar2:TWinUIBorder;F:BarMon' +
    'th2:TWinUITextBlock;F:BarValue3:TWinUITextBlock;F:Bar3:TWinUIBorder;F:BarMonth3:TWinUITextBlock;F:BarValue4:TWinUITextBlock;F:Bar4:TWinUIBorder;F:BarMonth4:TWinUITextBlock;F:BarValue5:TWinUITextBlock;' +
    'F:Bar5:TWinUIBorder;F:BarMonth5:TWinUITextBlock;F:BarValue6:TWinUITextBlock;F:Bar6:TWinUIBorder;F:BarMonth6:TWinUITextBlock;F:BarValue7:TWinUITextBlock;F:Bar7:TWinUIBorder;F:BarMonth7:TWinUITextBlock;' +
    'F:BarValue8:TWinUITextBlock;F:Bar8:TWinUIBorder;F:BarMonth8:TWinUITextBlock;F:BarValue9:TWinUITextBlock;F:Bar9:TWinUIBorder;F:BarMonth9:TWinUITextBlock;F:BarValue10:TWinUITextBlock;F:Bar10:TWinUIBorde' +
    'r;F:BarMonth10:TWinUITextBlock;F:BarValue11:TWinUITextBlock;F:Bar11:TWinUIBorder;F:BarMonth11:TWinUITextBlock;F:TeamCard:TWinUIBorder;F:Leader0:TWinUIGrid;F:LeaderBar0:TWinUIBorder;F:Leader1:TWinUIGri' +
    'd;F:LeaderBar1:TWinUIBorder;F:Leader2:TWinUIGrid;F:LeaderBar2:TWinUIBorder;';
  {$ENDIF}

constructor TReportsPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'ReportsPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TReportsPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  RateCard := FindElement<TWinUIBorder>('RateCard');
  Ring := FindElement<TWinUIGrid>('Ring');
  RingTrack := FindElement<TWinUIPolyline>('RingTrack');
  RingArc := FindElement<TWinUIPolyline>('RingArc');
  RateText := FindElement<TWinUITextBlock>('RateText');
  BarsCard := FindElement<TWinUIBorder>('BarsCard');
  BarsHint := FindElement<TWinUITextBlock>('BarsHint');
  BarValue0 := FindElement<TWinUITextBlock>('BarValue0');
  Bar0 := FindElement<TWinUIBorder>('Bar0');
  BarMonth0 := FindElement<TWinUITextBlock>('BarMonth0');
  BarValue1 := FindElement<TWinUITextBlock>('BarValue1');
  Bar1 := FindElement<TWinUIBorder>('Bar1');
  BarMonth1 := FindElement<TWinUITextBlock>('BarMonth1');
  BarValue2 := FindElement<TWinUITextBlock>('BarValue2');
  Bar2 := FindElement<TWinUIBorder>('Bar2');
  BarMonth2 := FindElement<TWinUITextBlock>('BarMonth2');
  BarValue3 := FindElement<TWinUITextBlock>('BarValue3');
  Bar3 := FindElement<TWinUIBorder>('Bar3');
  BarMonth3 := FindElement<TWinUITextBlock>('BarMonth3');
  BarValue4 := FindElement<TWinUITextBlock>('BarValue4');
  Bar4 := FindElement<TWinUIBorder>('Bar4');
  BarMonth4 := FindElement<TWinUITextBlock>('BarMonth4');
  BarValue5 := FindElement<TWinUITextBlock>('BarValue5');
  Bar5 := FindElement<TWinUIBorder>('Bar5');
  BarMonth5 := FindElement<TWinUITextBlock>('BarMonth5');
  BarValue6 := FindElement<TWinUITextBlock>('BarValue6');
  Bar6 := FindElement<TWinUIBorder>('Bar6');
  BarMonth6 := FindElement<TWinUITextBlock>('BarMonth6');
  BarValue7 := FindElement<TWinUITextBlock>('BarValue7');
  Bar7 := FindElement<TWinUIBorder>('Bar7');
  BarMonth7 := FindElement<TWinUITextBlock>('BarMonth7');
  BarValue8 := FindElement<TWinUITextBlock>('BarValue8');
  Bar8 := FindElement<TWinUIBorder>('Bar8');
  BarMonth8 := FindElement<TWinUITextBlock>('BarMonth8');
  BarValue9 := FindElement<TWinUITextBlock>('BarValue9');
  Bar9 := FindElement<TWinUIBorder>('Bar9');
  BarMonth9 := FindElement<TWinUITextBlock>('BarMonth9');
  BarValue10 := FindElement<TWinUITextBlock>('BarValue10');
  Bar10 := FindElement<TWinUIBorder>('Bar10');
  BarMonth10 := FindElement<TWinUITextBlock>('BarMonth10');
  BarValue11 := FindElement<TWinUITextBlock>('BarValue11');
  Bar11 := FindElement<TWinUIBorder>('Bar11');
  BarMonth11 := FindElement<TWinUITextBlock>('BarMonth11');
  TeamCard := FindElement<TWinUIBorder>('TeamCard');
  Leader0 := FindElement<TWinUIGrid>('Leader0');
  LeaderBar0 := FindElement<TWinUIBorder>('LeaderBar0');
  Leader1 := FindElement<TWinUIGrid>('Leader1');
  LeaderBar1 := FindElement<TWinUIBorder>('LeaderBar1');
  Leader2 := FindElement<TWinUIGrid>('Leader2');
  LeaderBar2 := FindElement<TWinUIBorder>('LeaderBar2');
end;

{$IFDEF DEBUG}
// Hot reload: ReportsPage.xaml edited in the IDE while the app runs
procedure TReportsPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
