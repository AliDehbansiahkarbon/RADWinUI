unit HomePage.Xaml;

{
  THomePageBase: base class of the page THomePage, generated from HomePage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change HomePage.xaml or the published handlers of THomePage
  in HomePage.pas; the build regenerates this unit.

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
  THomePageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;                // HomePage.xaml(227) <Grid>
    GreetingText: TWinUITextBlock;     // HomePage.xaml(229) <TextBlock>
    SubText: TWinUITextBlock;          // HomePage.xaml(230) <TextBlock>
    FocusButton: TWinUIButton;         // HomePage.xaml(233) <Button>
    FocusGlyph: TWinUIFontIcon;        // HomePage.xaml(234) <FontIcon>
    PipelineCard: TWinUIBorder;        // HomePage.xaml(243) <Border>
    Stage0: TWinUIStackPanel;          // HomePage.xaml(265) <StackPanel>
    Count0: TWinUITextBlock;           // HomePage.xaml(267) <TextBlock>
    Money0: TWinUITextBlock;           // HomePage.xaml(268) <TextBlock>
    Share0: TWinUITextBlock;           // HomePage.xaml(269) <TextBlock>
    Stage1: TWinUIStackPanel;          // HomePage.xaml(271) <StackPanel>
    Count1: TWinUITextBlock;           // HomePage.xaml(273) <TextBlock>
    Money1: TWinUITextBlock;           // HomePage.xaml(274) <TextBlock>
    Share1: TWinUITextBlock;           // HomePage.xaml(275) <TextBlock>
    Stage2: TWinUIStackPanel;          // HomePage.xaml(277) <StackPanel>
    Count2: TWinUITextBlock;           // HomePage.xaml(279) <TextBlock>
    Money2: TWinUITextBlock;           // HomePage.xaml(280) <TextBlock>
    Share2: TWinUITextBlock;           // HomePage.xaml(281) <TextBlock>
    Stage3: TWinUIStackPanel;          // HomePage.xaml(283) <StackPanel>
    Count3: TWinUITextBlock;           // HomePage.xaml(285) <TextBlock>
    Money3: TWinUITextBlock;           // HomePage.xaml(286) <TextBlock>
    Share3: TWinUITextBlock;           // HomePage.xaml(287) <TextBlock>
    Stage4: TWinUIStackPanel;          // HomePage.xaml(289) <StackPanel>
    Count4: TWinUITextBlock;           // HomePage.xaml(291) <TextBlock>
    Money4: TWinUITextBlock;           // HomePage.xaml(292) <TextBlock>
    Share4: TWinUITextBlock;           // HomePage.xaml(293) <TextBlock>
    FunnelHost: TWinUIGrid;            // HomePage.xaml(297) <Grid>
    Funnel: TWinUIPolygon;             // HomePage.xaml(298) <Polygon>
    FunnelEdge: TWinUIPolyline;        // HomePage.xaml(299) <Polyline>
    Mark1: TWinUIRectangle;            // HomePage.xaml(300) <Rectangle>
    Mark2: TWinUIRectangle;            // HomePage.xaml(301) <Rectangle>
    Mark3: TWinUIRectangle;            // HomePage.xaml(302) <Rectangle>
    Mark4: TWinUIRectangle;            // HomePage.xaml(303) <Rectangle>
    AskCard: TWinUIBorder;             // HomePage.xaml(309) <Border>
    AskOrb: TWinUIBorder;              // HomePage.xaml(317) <Border>
    AskBox: TWinUITextBox;             // HomePage.xaml(320) <TextBox>
    AnswerPanel: TWinUIBorder;         // HomePage.xaml(334) <Border>
    AnswerQuestion: TWinUITextBlock;   // HomePage.xaml(343) <TextBlock>
    AnswerText: TWinUITextBlock;       // HomePage.xaml(344) <TextBlock>
    GoalCard: TWinUIBorder;            // HomePage.xaml(356) <Border>
    GoalTitle: TWinUITextBlock;        // HomePage.xaml(363) <TextBlock>
    GoalHint: TWinUITextBlock;         // HomePage.xaml(364) <TextBlock>
    GoalValue: TWinUITextBlock;        // HomePage.xaml(365) <TextBlock>
    GoalShare: TWinUITextBlock;        // HomePage.xaml(366) <TextBlock>
    GoalTrack: TWinUIGrid;             // HomePage.xaml(368) <Grid>
    GoalFill: TWinUIBorder;            // HomePage.xaml(370) <Border>
    ExpectedTick: TWinUIRectangle;     // HomePage.xaml(371) <Rectangle>
    ExpectedText: TWinUITextBlock;     // HomePage.xaml(372) <TextBlock>
    GoalText: TWinUITextBlock;         // HomePage.xaml(373) <TextBlock>
    ForecastLabel: TWinUITextBlock;    // HomePage.xaml(377) <TextBlock>
    ForecastValue: TWinUITextBlock;    // HomePage.xaml(378) <TextBlock>
    PaceLabel: TWinUITextBlock;        // HomePage.xaml(381) <TextBlock>
    PaceValue: TWinUITextBlock;        // HomePage.xaml(382) <TextBlock>
    CalMonth: TWinUITextBlock;         // HomePage.xaml(388) <TextBlock>
    CalGrid: TWinUIGrid;               // HomePage.xaml(390) <Grid>
    Cal0: TWinUIBorder;                // HomePage.xaml(406) <Border>
    CalT0: TWinUITextBlock;            // HomePage.xaml(406) <TextBlock>
    Cal1: TWinUIBorder;                // HomePage.xaml(407) <Border>
    CalT1: TWinUITextBlock;            // HomePage.xaml(407) <TextBlock>
    Cal2: TWinUIBorder;                // HomePage.xaml(408) <Border>
    CalT2: TWinUITextBlock;            // HomePage.xaml(408) <TextBlock>
    Cal3: TWinUIBorder;                // HomePage.xaml(409) <Border>
    CalT3: TWinUITextBlock;            // HomePage.xaml(409) <TextBlock>
    Cal4: TWinUIBorder;                // HomePage.xaml(410) <Border>
    CalT4: TWinUITextBlock;            // HomePage.xaml(410) <TextBlock>
    Cal5: TWinUIBorder;                // HomePage.xaml(411) <Border>
    CalT5: TWinUITextBlock;            // HomePage.xaml(411) <TextBlock>
    Cal6: TWinUIBorder;                // HomePage.xaml(412) <Border>
    CalT6: TWinUITextBlock;            // HomePage.xaml(412) <TextBlock>
    Cal7: TWinUIBorder;                // HomePage.xaml(413) <Border>
    CalT7: TWinUITextBlock;            // HomePage.xaml(413) <TextBlock>
    Cal8: TWinUIBorder;                // HomePage.xaml(414) <Border>
    CalT8: TWinUITextBlock;            // HomePage.xaml(414) <TextBlock>
    Cal9: TWinUIBorder;                // HomePage.xaml(415) <Border>
    CalT9: TWinUITextBlock;            // HomePage.xaml(415) <TextBlock>
    Cal10: TWinUIBorder;               // HomePage.xaml(416) <Border>
    CalT10: TWinUITextBlock;           // HomePage.xaml(416) <TextBlock>
    Cal11: TWinUIBorder;               // HomePage.xaml(417) <Border>
    CalT11: TWinUITextBlock;           // HomePage.xaml(417) <TextBlock>
    Cal12: TWinUIBorder;               // HomePage.xaml(418) <Border>
    CalT12: TWinUITextBlock;           // HomePage.xaml(418) <TextBlock>
    Cal13: TWinUIBorder;               // HomePage.xaml(419) <Border>
    CalT13: TWinUITextBlock;           // HomePage.xaml(419) <TextBlock>
    Cal14: TWinUIBorder;               // HomePage.xaml(420) <Border>
    CalT14: TWinUITextBlock;           // HomePage.xaml(420) <TextBlock>
    Cal15: TWinUIBorder;               // HomePage.xaml(421) <Border>
    CalT15: TWinUITextBlock;           // HomePage.xaml(421) <TextBlock>
    Cal16: TWinUIBorder;               // HomePage.xaml(422) <Border>
    CalT16: TWinUITextBlock;           // HomePage.xaml(422) <TextBlock>
    Cal17: TWinUIBorder;               // HomePage.xaml(423) <Border>
    CalT17: TWinUITextBlock;           // HomePage.xaml(423) <TextBlock>
    Cal18: TWinUIBorder;               // HomePage.xaml(424) <Border>
    CalT18: TWinUITextBlock;           // HomePage.xaml(424) <TextBlock>
    Cal19: TWinUIBorder;               // HomePage.xaml(425) <Border>
    CalT19: TWinUITextBlock;           // HomePage.xaml(425) <TextBlock>
    Cal20: TWinUIBorder;               // HomePage.xaml(426) <Border>
    CalT20: TWinUITextBlock;           // HomePage.xaml(426) <TextBlock>
    Cal21: TWinUIBorder;               // HomePage.xaml(427) <Border>
    CalT21: TWinUITextBlock;           // HomePage.xaml(427) <TextBlock>
    Cal22: TWinUIBorder;               // HomePage.xaml(428) <Border>
    CalT22: TWinUITextBlock;           // HomePage.xaml(428) <TextBlock>
    Cal23: TWinUIBorder;               // HomePage.xaml(429) <Border>
    CalT23: TWinUITextBlock;           // HomePage.xaml(429) <TextBlock>
    Cal24: TWinUIBorder;               // HomePage.xaml(430) <Border>
    CalT24: TWinUITextBlock;           // HomePage.xaml(430) <TextBlock>
    Cal25: TWinUIBorder;               // HomePage.xaml(431) <Border>
    CalT25: TWinUITextBlock;           // HomePage.xaml(431) <TextBlock>
    Cal26: TWinUIBorder;               // HomePage.xaml(432) <Border>
    CalT26: TWinUITextBlock;           // HomePage.xaml(432) <TextBlock>
    Cal27: TWinUIBorder;               // HomePage.xaml(433) <Border>
    CalT27: TWinUITextBlock;           // HomePage.xaml(433) <TextBlock>
    Cal28: TWinUIBorder;               // HomePage.xaml(434) <Border>
    CalT28: TWinUITextBlock;           // HomePage.xaml(434) <TextBlock>
    Cal29: TWinUIBorder;               // HomePage.xaml(435) <Border>
    CalT29: TWinUITextBlock;           // HomePage.xaml(435) <TextBlock>
    Cal30: TWinUIBorder;               // HomePage.xaml(436) <Border>
    CalT30: TWinUITextBlock;           // HomePage.xaml(436) <TextBlock>
    Cal31: TWinUIBorder;               // HomePage.xaml(437) <Border>
    CalT31: TWinUITextBlock;           // HomePage.xaml(437) <TextBlock>
    Cal32: TWinUIBorder;               // HomePage.xaml(438) <Border>
    CalT32: TWinUITextBlock;           // HomePage.xaml(438) <TextBlock>
    Cal33: TWinUIBorder;               // HomePage.xaml(439) <Border>
    CalT33: TWinUITextBlock;           // HomePage.xaml(439) <TextBlock>
    Cal34: TWinUIBorder;               // HomePage.xaml(440) <Border>
    CalT34: TWinUITextBlock;           // HomePage.xaml(440) <TextBlock>
    Cal35: TWinUIBorder;               // HomePage.xaml(441) <Border>
    CalT35: TWinUITextBlock;           // HomePage.xaml(441) <TextBlock>
    Cal36: TWinUIBorder;               // HomePage.xaml(442) <Border>
    CalT36: TWinUITextBlock;           // HomePage.xaml(442) <TextBlock>
    Cal37: TWinUIBorder;               // HomePage.xaml(443) <Border>
    CalT37: TWinUITextBlock;           // HomePage.xaml(443) <TextBlock>
    Cal38: TWinUIBorder;               // HomePage.xaml(444) <Border>
    CalT38: TWinUITextBlock;           // HomePage.xaml(444) <TextBlock>
    Cal39: TWinUIBorder;               // HomePage.xaml(445) <Border>
    CalT39: TWinUITextBlock;           // HomePage.xaml(445) <TextBlock>
    Cal40: TWinUIBorder;               // HomePage.xaml(446) <Border>
    CalT40: TWinUITextBlock;           // HomePage.xaml(446) <TextBlock>
    Cal41: TWinUIBorder;               // HomePage.xaml(447) <Border>
    CalT41: TWinUITextBlock;           // HomePage.xaml(447) <TextBlock>
    DecisionsPanel: TWinUIStackPanel;  // HomePage.xaml(454) <StackPanel>
    DecisionList: TWinUIItemsControl;  // HomePage.xaml(456) <ItemsControl>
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
  // HomePage.xaml(1): the page; event attributes became the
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
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Grid x:Name="Header" Margin="4,6,0,4">' + sLineBreak +
    '        <StackPanel Spacing="4">' + sLineBreak +
    '          <TextBlock x:Name="GreetingText" Text="Nora, December is ahead of pace" Style="{StaticResource Headline}" />' + sLineBreak +
    '          <TextBlock x:Name="SubText" Text="4 decisions are waiting for you and your next activity is at 10:30." Style="{StaticResource Label}" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '        <StackPanel Orientation="Horizontal" Spacing="8" HorizontalAlignment="Right" VerticalAlignment="Center">' + sLineBreak +
    '          <Button x:Name="FocusButton" Style="{StaticResource Square}" AutomationProperties.Name="Focus mode" ToolTipService.ToolTip="Hide the amounts">' + sLineBreak +
    '            <FontIcon x:Name="FocusGlyph" Glyph="" FontSize="14" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '          <Button Style="{StaticResource Square}" AutomationProperties.Name="Export" ToolTipService.ToolTip="Export the month as CSV" x:Name="_rw1">' + sLineBreak +
    '            <FontIcon Glyph="" FontSize="14" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="PipelineCard" Style="{StaticResource Card}" Padding="22,18,22,0">' + sLineBreak +
    '        <Grid RowSpacing="14">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="150" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '          <StackPanel>' + sLineBreak +
    '            <TextBlock Text="Pipeline" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBlock Text="This month''s deals by stage" Style="{StaticResource Caption}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <Button Style="{StaticResource Ghost}" HorizontalAlignment="Right" VerticalAlignment="Top" x:Name="_rw2">' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="8"><FontIcon Glyph="" FontSize="11" /><TextBlock Text="New deal" FontSize="13" /></StackPanel>' + sLineBreak +
    '          </Button>' + sLineBreak +
    '          <Grid Grid.Row="1">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel x:Name="Stage0" Spacing="2">' + sLineBreak +
    '              <TextBlock Text="Lead" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock x:Name="Count0" Text="142" Style="{StaticResource Value}" />' + sLineBreak +
    '              <TextBlock x:Name="Money0" Text="$2.36M" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="Share0" Text="All new this month" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel x:Name="Stage1" Grid.Column="1" Spacing="2">' + sLineBreak +
    '              <TextBlock Text="Qualified" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock x:Name="Count1" Text="71" Style="{StaticResource Value}" />' + sLineBreak +
    '              <TextBlock x:Name="Money1" Text="$1.44M" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="Share1" Text="50% of Lead" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel x:Name="Stage2" Grid.Column="2" Spacing="2">' + sLineBreak +
    '              <TextBlock Text="Proposal" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock x:Name="Count2" Text="36" Style="{StaticResource Value}" />' + sLineBreak +
    '              <TextBlock x:Name="Money2" Text="$918k" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="Share2" Text="51% of Qualified" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel x:Name="Stage3" Grid.Column="3" Spacing="2">' + sLineBreak +
    '              <TextBlock Text="Negotiation" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock x:Name="Count3" Text="17" Style="{StaticResource Value}" />' + sLineBreak +
    '              <TextBlock x:Name="Money3" Text="$486k" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="Share3" Text="47% of Proposal" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel x:Name="Stage4" Grid.Column="4" Spacing="2">' + sLineBreak +
    '              <TextBlock Text="Won" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock x:Name="Count4" Text="11" Style="{StaticResource Value}" />' + sLineBreak +
    '              <TextBlock x:Name="Money4" Text="$317.5k" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="Share4" Text="65% of Negotiation" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          ' + sLineBreak +
    '          <Grid x:Name="FunnelHost" Grid.Row="2" Margin="-22,0,-22,0">' + sLineBreak +
    '            <Polygon x:Name="Funnel" Fill="{StaticResource FunnelBrush}" />' + sLineBreak +
    '            <Polyline x:Name="FunnelEdge" Stroke="{StaticResource Accent}" StrokeThickness="1.5" Opacity="0.6" />' + sLineBreak +
    '            <Rectangle x:Name="Mark1" Width="1" HorizontalAlignment="Left" Fill="{StaticResource LineBrush}" IsHitTestVisible="False" />' + sLineBreak +
    '            <Rectangle x:Name="Mark2" Width="1" HorizontalAlignment="Left" Fill="{StaticResource LineBrush}" IsHitTestVisible="False" />' + sLineBreak +
    '            <Rectangle x:Name="Mark3" Width="1" HorizontalAlignment="Left" Fill="{StaticResource LineBrush}" IsHitTestVisible="False" />' + sLineBreak +
    '            <Rectangle x:Name="Mark4" Width="1" HorizontalAlignment="Left" Fill="{StaticResource LineBrush}" IsHitTestVisible="False" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="AskCard" Style="{StaticResource Card}" Padding="10">' + sLineBreak +
    '        <StackPanel Spacing="10">' + sLineBreak +
    '          <Grid ColumnSpacing="10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Border x:Name="AskOrb" Width="34" Height="34" CornerRadius="17" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '              <FontIcon Glyph="" FontSize="14" Foreground="{StaticResource OnAccent}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '            <TextBox x:Name="AskBox" Grid.Column="1" VerticalAlignment="Center" BorderThickness="0" Background="Transparent" PlaceholderText="Ask the AI: &quot;summarize stuck deals&quot;" AutomationP' +
    'roperties.Name="Ask a question about your sales" />' + sLineBreak +
    '            <Button Grid.Column="2" Style="{StaticResource Primary}" Padding="14,8" x:Name="_rw3">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="8"><FontIcon Glyph="" FontSize="12" /><TextBlock Text="Send" /></StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <StackPanel Orientation="Horizontal" Spacing="8" Margin="2,0,0,2">' + sLineBreak +
    '            <Button Style="{StaticResource Chip}" Content="Summarize stuck deals" Tag="0" x:Name="_rw4" />' + sLineBreak +
    '            <Button Style="{StaticResource Chip}" Content="How is this month''s goal going?" Tag="1" x:Name="_rw5" />' + sLineBreak +
    '            <Button Style="{StaticResource Chip}" Content="What''s on my day?" Tag="2" x:Name="_rw6" />' + sLineBreak +
    '            <Button Style="{StaticResource Chip}" Content="Who should I call first?" Tag="3" x:Name="_rw7" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          ' + sLineBreak +
    '          <Border x:Name="AnswerPanel" Style="{StaticResource Field}" Padding="16,14" Visibility="Collapsed" Margin="2,0,2,2">' + sLineBreak +
    '            <Grid ColumnSpacing="12">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '                <ColumnDefinition Width="Auto" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <FontIcon Glyph="" FontSize="14" Foreground="{StaticResource AccentText}" VerticalAlignment="Top" Margin="0,2,0,0" />' + sLineBreak +
    '              <StackPanel Grid.Column="1" Spacing="4">' + sLineBreak +
    '                <TextBlock x:Name="AnswerQuestion" Text="Summarize stuck deals" FontSize="12" FontWeight="SemiBold" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '                <TextBlock x:Name="AnswerText" Text="" TextWrapping="Wrap" FontSize="13.5" LineHeight="21" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <Button Grid.Column="2" Style="{StaticResource Square}" Width="28" Height="28" VerticalAlignment="Top" AutomationProperties.Name="Close the answer" ToolTipService.ToolTip="Close" x:Name=' +
    '"_rw8">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="10" />' + sLineBreak +
    '              </Button>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="GoalCard" Style="{StaticResource Card}">' + sLineBreak +
    '        <Grid ColumnSpacing="28">' + sLineBreak +
    '          <Grid.ColumnDefinitions>' + sLineBreak +
    '            <ColumnDefinition Width="*" />' + sLineBreak +
    '            <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          </Grid.ColumnDefinitions>' + sLineBreak +
    '          <StackPanel Spacing="4">' + sLineBreak +
    '            <TextBlock x:Name="GoalTitle" Text="December goal" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBlock x:Name="GoalHint" Text="Invoiced through the 18th" Style="{StaticResource Caption}" />' + sLineBreak +
    '            <TextBlock x:Name="GoalValue" Text="$317,480" Style="{StaticResource Big}" Margin="0,10,0,0" />' + sLineBreak +
    '            <TextBlock x:Name="GoalShare" Text="58.8% of goal, with 13 days to go" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '            ' + sLineBreak +
    '            <Grid x:Name="GoalTrack" Height="44" Margin="0,18,0,0">' + sLineBreak +
    '              <Border Height="10" VerticalAlignment="Top" CornerRadius="5" Background="{StaticResource Ink14}" />' + sLineBreak +
    '              <Border x:Name="GoalFill" Height="10" Width="300" VerticalAlignment="Top" HorizontalAlignment="Left" CornerRadius="5" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              <Rectangle x:Name="ExpectedTick" Width="2" Height="18" Margin="0,-4,0,0" HorizontalAlignment="Left" VerticalAlignment="Top" Fill="{StaticResource TextBrush}" RadiusX="1" RadiusY="1" />' + sLineBreak +
    '              <TextBlock x:Name="ExpectedText" Text="Expected today" FontSize="11" HorizontalAlignment="Left" VerticalAlignment="Bottom" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="GoalText" Text="Goal $540k" FontSize="11" HorizontalAlignment="Right" VerticalAlignment="Bottom" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Border Height="1" Background="{StaticResource LineBrush}" Margin="0,8,0,8" />' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <TextBlock x:Name="ForecastLabel" Text="Forecast for the 31st" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="ForecastValue" Text="$560.3k" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Right" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <TextBlock x:Name="PaceLabel" Text="Best day so far, the 17th" FontSize="12" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="PaceValue" Text="$41.2k" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Right" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          ' + sLineBreak +
    '          <StackPanel Grid.Column="1" Spacing="8">' + sLineBreak +
    '            <Grid>' + sLineBreak +
    '              <TextBlock x:Name="CalMonth" Text="December 2026" FontSize="12" FontWeight="SemiBold" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Grid x:Name="CalGrid" ColumnSpacing="5" RowSpacing="5">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="32" /><ColumnDefinition Width="32" /><ColumnDefinition Width="32" /><ColumnDefinition Width="32" />' + sLineBreak +
    '                <ColumnDefinition Width="32" /><ColumnDefinition Width="32" /><ColumnDefinition Width="32" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Grid.RowDefinitions>' + sLineBreak +
    '                <RowDefinition Height="20" /><RowDefinition Height="32" /><RowDefinition Height="32" /><RowDefinition Height="32" />' + sLineBreak +
    '                <RowDefinition Height="32" /><RowDefinition Height="32" /><RowDefinition Height="32" />' + sLineBreak +
    '              </Grid.RowDefinitions>' + sLineBreak +
    '              <TextBlock Grid.Column="0" Text="M" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock Grid.Column="1" Text="T" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock Grid.Column="2" Text="W" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock Grid.Column="3" Text="T" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock Grid.Column="4" Text="F" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock Grid.Column="5" Text="S" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <TextBlock Grid.Column="6" Text="S" FontSize="11" HorizontalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '              <Border x:Name="Cal0" Grid.Row="1" Grid.Column="0" CornerRadius="9"><TextBlock x:Name="CalT0" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal1" Grid.Row="1" Grid.Column="1" CornerRadius="9"><TextBlock x:Name="CalT1" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal2" Grid.Row="1" Grid.Column="2" CornerRadius="9"><TextBlock x:Name="CalT2" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal3" Grid.Row="1" Grid.Column="3" CornerRadius="9"><TextBlock x:Name="CalT3" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal4" Grid.Row="1" Grid.Column="4" CornerRadius="9"><TextBlock x:Name="CalT4" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal5" Grid.Row="1" Grid.Column="5" CornerRadius="9"><TextBlock x:Name="CalT5" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal6" Grid.Row="1" Grid.Column="6" CornerRadius="9"><TextBlock x:Name="CalT6" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal7" Grid.Row="2" Grid.Column="0" CornerRadius="9"><TextBlock x:Name="CalT7" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal8" Grid.Row="2" Grid.Column="1" CornerRadius="9"><TextBlock x:Name="CalT8" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal9" Grid.Row="2" Grid.Column="2" CornerRadius="9"><TextBlock x:Name="CalT9" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal10" Grid.Row="2" Grid.Column="3" CornerRadius="9"><TextBlock x:Name="CalT10" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal11" Grid.Row="2" Grid.Column="4" CornerRadius="9"><TextBlock x:Name="CalT11" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal12" Grid.Row="2" Grid.Column="5" CornerRadius="9"><TextBlock x:Name="CalT12" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal13" Grid.Row="2" Grid.Column="6" CornerRadius="9"><TextBlock x:Name="CalT13" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal14" Grid.Row="3" Grid.Column="0" CornerRadius="9"><TextBlock x:Name="CalT14" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal15" Grid.Row="3" Grid.Column="1" CornerRadius="9"><TextBlock x:Name="CalT15" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal16" Grid.Row="3" Grid.Column="2" CornerRadius="9"><TextBlock x:Name="CalT16" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal17" Grid.Row="3" Grid.Column="3" CornerRadius="9"><TextBlock x:Name="CalT17" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal18" Grid.Row="3" Grid.Column="4" CornerRadius="9"><TextBlock x:Name="CalT18" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal19" Grid.Row="3" Grid.Column="5" CornerRadius="9"><TextBlock x:Name="CalT19" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal20" Grid.Row="3" Grid.Column="6" CornerRadius="9"><TextBlock x:Name="CalT20" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal21" Grid.Row="4" Grid.Column="0" CornerRadius="9"><TextBlock x:Name="CalT21" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal22" Grid.Row="4" Grid.Column="1" CornerRadius="9"><TextBlock x:Name="CalT22" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal23" Grid.Row="4" Grid.Column="2" CornerRadius="9"><TextBlock x:Name="CalT23" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal24" Grid.Row="4" Grid.Column="3" CornerRadius="9"><TextBlock x:Name="CalT24" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal25" Grid.Row="4" Grid.Column="4" CornerRadius="9"><TextBlock x:Name="CalT25" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal26" Grid.Row="4" Grid.Column="5" CornerRadius="9"><TextBlock x:Name="CalT26" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal27" Grid.Row="4" Grid.Column="6" CornerRadius="9"><TextBlock x:Name="CalT27" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal28" Grid.Row="5" Grid.Column="0" CornerRadius="9"><TextBlock x:Name="CalT28" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal29" Grid.Row="5" Grid.Column="1" CornerRadius="9"><TextBlock x:Name="CalT29" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal30" Grid.Row="5" Grid.Column="2" CornerRadius="9"><TextBlock x:Name="CalT30" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal31" Grid.Row="5" Grid.Column="3" CornerRadius="9"><TextBlock x:Name="CalT31" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal32" Grid.Row="5" Grid.Column="4" CornerRadius="9"><TextBlock x:Name="CalT32" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal33" Grid.Row="5" Grid.Column="5" CornerRadius="9"><TextBlock x:Name="CalT33" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal34" Grid.Row="5" Grid.Column="6" CornerRadius="9"><TextBlock x:Name="CalT34" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal35" Grid.Row="6" Grid.Column="0" CornerRadius="9"><TextBlock x:Name="CalT35" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal36" Grid.Row="6" Grid.Column="1" CornerRadius="9"><TextBlock x:Name="CalT36" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal37" Grid.Row="6" Grid.Column="2" CornerRadius="9"><TextBlock x:Name="CalT37" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal38" Grid.Row="6" Grid.Column="3" CornerRadius="9"><TextBlock x:Name="CalT38" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal39" Grid.Row="6" Grid.Column="4" CornerRadius="9"><TextBlock x:Name="CalT39" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal40" Grid.Row="6" Grid.Column="5" CornerRadius="9"><TextBlock x:Name="CalT40" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '              <Border x:Name="Cal41" Grid.Row="6" Grid.Column="6" CornerRadius="9"><TextBlock x:Name="CalT41" FontSize="12" HorizontalAlignment="Center" VerticalAlignment="Center" /></Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <StackPanel x:Name="DecisionsPanel" Spacing="10">' + sLineBreak +
    '        <TextBlock Text="Waiting for your decision" Style="{StaticResource CardTitle}" Margin="4,4,0,0" />' + sLineBreak +
    '        <ItemsControl x:Name="DecisionList">' + sLineBreak +
    '          <ItemsControl.ItemsPanel>' + sLineBreak +
    '            <ItemsPanelTemplate>' + sLineBreak +
    '              <ItemsWrapGrid Orientation="Horizontal" MaximumRowsOrColumns="2" ItemWidth="560" />' + sLineBreak +
    '            </ItemsPanelTemplate>' + sLineBreak +
    '          </ItemsControl.ItemsPanel>' + sLineBreak +
    '          <ItemsControl.ItemTemplate>' + sLineBreak +
    '            <DataTemplate>' + sLineBreak +
    '              <Border Style="{StaticResource Card}" Padding="14,12" Margin="0,0,12,12">' + sLineBreak +
    '                <Grid ColumnSpacing="12">' + sLineBreak +
    '                  <Grid.ColumnDefinitions>' + sLineBreak +
    '                    <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                    <ColumnDefinition Width="*" />' + sLineBreak +
    '                    <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                    <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                  </Grid.ColumnDefinitions>' + sLineBreak +
    '                  <Border Width="36" Height="36" CornerRadius="11" Background="{StaticResource AccentSoft}">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="14" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                    <TextBlock Text="{Binding Company}" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="{Binding Text}" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                  <TextBlock Grid.Column="2" Text="{Binding Amount}" FontSize="13.5" FontWeight="SemiBold" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <FontIcon Grid.Column="3" Glyph="" FontSize="11" Foreground="{StaticResource FaintBrush}" VerticalAlignment="Center" />' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </DataTemplate>' + sLineBreak +
    '          </ItemsControl.ItemTemplate>' + sLineBreak +
    '        </ItemsControl>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </StackPanel>' + sLineBreak +
    '  </ScrollViewer>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:GreetingText:TWinUITextBlock;F:SubText:TWinUITextBlock;F:FocusButton:TWinUIButton;F:FocusGlyph:TWinUIFontIcon;F:PipelineCard:TWinUIBorder;F:Stage0:TWinUIStackPanel;F:Count0:TWinU' +
    'ITextBlock;F:Money0:TWinUITextBlock;F:Share0:TWinUITextBlock;F:Stage1:TWinUIStackPanel;F:Count1:TWinUITextBlock;F:Money1:TWinUITextBlock;F:Share1:TWinUITextBlock;F:Stage2:TWinUIStackPanel;F:Count2:TWi' +
    'nUITextBlock;F:Money2:TWinUITextBlock;F:Share2:TWinUITextBlock;F:Stage3:TWinUIStackPanel;F:Count3:TWinUITextBlock;F:Money3:TWinUITextBlock;F:Share3:TWinUITextBlock;F:Stage4:TWinUIStackPanel;F:Count4:T' +
    'WinUITextBlock;F:Money4:TWinUITextBlock;F:Share4:TWinUITextBlock;F:FunnelHost:TWinUIGrid;F:Funnel:TWinUIPolygon;F:FunnelEdge:TWinUIPolyline;F:Mark1:TWinUIRectangle;F:Mark2:TWinUIRectangle;F:Mark3:TWin' +
    'UIRectangle;F:Mark4:TWinUIRectangle;F:AskCard:TWinUIBorder;F:AskOrb:TWinUIBorder;F:AskBox:TWinUITextBox;F:AnswerPanel:TWinUIBorder;F:AnswerQuestion:TWinUITextBlock;F:AnswerText:TWinUITextBlock;F:GoalC' +
    'ard:TWinUIBorder;F:GoalTitle:TWinUITextBlock;F:GoalHint:TWinUITextBlock;F:GoalValue:TWinUITextBlock;F:GoalShare:TWinUITextBlock;F:GoalTrack:TWinUIGrid;F:GoalFill:TWinUIBorder;F:ExpectedTick:TWinUIRect' +
    'angle;F:ExpectedText:TWinUITextBlock;F:GoalText:TWinUITextBlock;F:ForecastLabel:TWinUITextBlock;F:ForecastValue:TWinUITextBlock;F:PaceLabel:TWinUITextBlock;F:PaceValue:TWinUITextBlock;F:CalMonth:TWinU' +
    'ITextBlock;F:CalGrid:TWinUIGrid;F:Cal0:TWinUIBorder;F:CalT0:TWinUITextBlock;F:Cal1:TWinUIBorder;F:CalT1:TWinUITextBlock;F:Cal2:TWinUIBorder;F:CalT2:TWinUITextBlock;F:Cal3:TWinUIBorder;F:CalT3:TWinUITe' +
    'xtBlock;F:Cal4:TWinUIBorder;F:CalT4:TWinUITextBlock;F:Cal5:TWinUIBorder;F:CalT5:TWinUITextBlock;F:Cal6:TWinUIBorder;F:CalT6:TWinUITextBlock;F:Cal7:TWinUIBorder;F:CalT7:TWinUITextBlock;F:Cal8:TWinUIBor' +
    'der;F:CalT8:TWinUITextBlock;F:Cal9:TWinUIBorder;F:CalT9:TWinUITextBlock;F:Cal10:TWinUIBorder;F:CalT10:TWinUITextBlock;F:Cal11:TWinUIBorder;F:CalT11:TWinUITextBlock;F:Cal12:TWinUIBorder;F:CalT12:TWinUI' +
    'TextBlock;F:Cal13:TWinUIBorder;F:CalT13:TWinUITextBlock;F:Cal14:TWinUIBorder;F:CalT14:TWinUITextBlock;F:Cal15:TWinUIBorder;F:CalT15:TWinUITextBlock;F:Cal16:TWinUIBorder;F:CalT16:TWinUITextBlock;F:Cal1' +
    '7:TWinUIBorder;F:CalT17:TWinUITextBlock;F:Cal18:TWinUIBorder;F:CalT18:TWinUITextBlock;F:Cal19:TWinUIBorder;F:CalT19:TWinUITextBlock;F:Cal20:TWinUIBorder;F:CalT20:TWinUITextBlock;F:Cal21:TWinUIBorder;F' +
    ':CalT21:TWinUITextBlock;F:Cal22:TWinUIBorder;F:CalT22:TWinUITextBlock;F:Cal23:TWinUIBorder;F:CalT23:TWinUITextBlock;F:Cal24:TWinUIBorder;F:CalT24:TWinUITextBlock;F:Cal25:TWinUIBorder;F:CalT25:TWinUITe' +
    'xtBlock;F:Cal26:TWinUIBorder;F:CalT26:TWinUITextBlock;F:Cal27:TWinUIBorder;F:CalT27:TWinUITextBlock;F:Cal28:TWinUIBorder;F:CalT28:TWinUITextBlock;F:Cal29:TWinUIBorder;F:CalT29:TWinUITextBlock;F:Cal30:' +
    'TWinUIBorder;F:CalT30:TWinUITextBlock;F:Cal31:TWinUIBorder;F:CalT31:TWinUITextBlock;F:Cal32:TWinUIBorder;F:CalT32:TWinUITextBlock;F:Cal33:TWinUIBorder;F:CalT33:TWinUITextBlock;F:Cal34:TWinUIBorder;F:C' +
    'alT34:TWinUITextBlock;F:Cal35:TWinUIBorder;F:CalT35:TWinUITextBlock;F:Cal36:TWinUIBorder;F:CalT36:TWinUITextBlock;F:Cal37:TWinUIBorder;F:CalT37:TWinUITextBlock;F:Cal38:TWinUIBorder;F:CalT38:TWinUIText' +
    'Block;F:Cal39:TWinUIBorder;F:CalT39:TWinUITextBlock;F:Cal40:TWinUIBorder;F:CalT40:TWinUITextBlock;F:Cal41:TWinUIBorder;F:CalT41:TWinUITextBlock;F:DecisionsPanel:TWinUIStackPanel;F:DecisionList:TWinUII' +
    'temsControl;E:AskBox.KeyDown=AskKeyDown;E:FocusButton.Click=FocusClick;E:Funnel.SizeChanged=FunnelSizeChanged;E:FunnelHost.SizeChanged=FunnelSizeChanged;E:GoalTrack.SizeChanged=GoalTrackSizeChanged;E:' +
    '_rw1.Click=ExportClick;E:_rw2.Click=NewDealClick;E:_rw3.Click=AskClick;E:_rw4.Click=ChipClick;E:_rw5.Click=ChipClick;E:_rw6.Click=ChipClick;E:_rw7.Click=ChipClick;E:_rw8.Click=CloseAnswerClick';
  {$ENDIF}

constructor THomePageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'HomePage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure THomePageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  GreetingText := FindElement<TWinUITextBlock>('GreetingText');
  SubText := FindElement<TWinUITextBlock>('SubText');
  FocusButton := FindElement<TWinUIButton>('FocusButton');
  FocusGlyph := FindElement<TWinUIFontIcon>('FocusGlyph');
  PipelineCard := FindElement<TWinUIBorder>('PipelineCard');
  Stage0 := FindElement<TWinUIStackPanel>('Stage0');
  Count0 := FindElement<TWinUITextBlock>('Count0');
  Money0 := FindElement<TWinUITextBlock>('Money0');
  Share0 := FindElement<TWinUITextBlock>('Share0');
  Stage1 := FindElement<TWinUIStackPanel>('Stage1');
  Count1 := FindElement<TWinUITextBlock>('Count1');
  Money1 := FindElement<TWinUITextBlock>('Money1');
  Share1 := FindElement<TWinUITextBlock>('Share1');
  Stage2 := FindElement<TWinUIStackPanel>('Stage2');
  Count2 := FindElement<TWinUITextBlock>('Count2');
  Money2 := FindElement<TWinUITextBlock>('Money2');
  Share2 := FindElement<TWinUITextBlock>('Share2');
  Stage3 := FindElement<TWinUIStackPanel>('Stage3');
  Count3 := FindElement<TWinUITextBlock>('Count3');
  Money3 := FindElement<TWinUITextBlock>('Money3');
  Share3 := FindElement<TWinUITextBlock>('Share3');
  Stage4 := FindElement<TWinUIStackPanel>('Stage4');
  Count4 := FindElement<TWinUITextBlock>('Count4');
  Money4 := FindElement<TWinUITextBlock>('Money4');
  Share4 := FindElement<TWinUITextBlock>('Share4');
  FunnelHost := FindElement<TWinUIGrid>('FunnelHost');
  Funnel := FindElement<TWinUIPolygon>('Funnel');
  FunnelEdge := FindElement<TWinUIPolyline>('FunnelEdge');
  Mark1 := FindElement<TWinUIRectangle>('Mark1');
  Mark2 := FindElement<TWinUIRectangle>('Mark2');
  Mark3 := FindElement<TWinUIRectangle>('Mark3');
  Mark4 := FindElement<TWinUIRectangle>('Mark4');
  AskCard := FindElement<TWinUIBorder>('AskCard');
  AskOrb := FindElement<TWinUIBorder>('AskOrb');
  AskBox := FindElement<TWinUITextBox>('AskBox');
  AnswerPanel := FindElement<TWinUIBorder>('AnswerPanel');
  AnswerQuestion := FindElement<TWinUITextBlock>('AnswerQuestion');
  AnswerText := FindElement<TWinUITextBlock>('AnswerText');
  GoalCard := FindElement<TWinUIBorder>('GoalCard');
  GoalTitle := FindElement<TWinUITextBlock>('GoalTitle');
  GoalHint := FindElement<TWinUITextBlock>('GoalHint');
  GoalValue := FindElement<TWinUITextBlock>('GoalValue');
  GoalShare := FindElement<TWinUITextBlock>('GoalShare');
  GoalTrack := FindElement<TWinUIGrid>('GoalTrack');
  GoalFill := FindElement<TWinUIBorder>('GoalFill');
  ExpectedTick := FindElement<TWinUIRectangle>('ExpectedTick');
  ExpectedText := FindElement<TWinUITextBlock>('ExpectedText');
  GoalText := FindElement<TWinUITextBlock>('GoalText');
  ForecastLabel := FindElement<TWinUITextBlock>('ForecastLabel');
  ForecastValue := FindElement<TWinUITextBlock>('ForecastValue');
  PaceLabel := FindElement<TWinUITextBlock>('PaceLabel');
  PaceValue := FindElement<TWinUITextBlock>('PaceValue');
  CalMonth := FindElement<TWinUITextBlock>('CalMonth');
  CalGrid := FindElement<TWinUIGrid>('CalGrid');
  Cal0 := FindElement<TWinUIBorder>('Cal0');
  CalT0 := FindElement<TWinUITextBlock>('CalT0');
  Cal1 := FindElement<TWinUIBorder>('Cal1');
  CalT1 := FindElement<TWinUITextBlock>('CalT1');
  Cal2 := FindElement<TWinUIBorder>('Cal2');
  CalT2 := FindElement<TWinUITextBlock>('CalT2');
  Cal3 := FindElement<TWinUIBorder>('Cal3');
  CalT3 := FindElement<TWinUITextBlock>('CalT3');
  Cal4 := FindElement<TWinUIBorder>('Cal4');
  CalT4 := FindElement<TWinUITextBlock>('CalT4');
  Cal5 := FindElement<TWinUIBorder>('Cal5');
  CalT5 := FindElement<TWinUITextBlock>('CalT5');
  Cal6 := FindElement<TWinUIBorder>('Cal6');
  CalT6 := FindElement<TWinUITextBlock>('CalT6');
  Cal7 := FindElement<TWinUIBorder>('Cal7');
  CalT7 := FindElement<TWinUITextBlock>('CalT7');
  Cal8 := FindElement<TWinUIBorder>('Cal8');
  CalT8 := FindElement<TWinUITextBlock>('CalT8');
  Cal9 := FindElement<TWinUIBorder>('Cal9');
  CalT9 := FindElement<TWinUITextBlock>('CalT9');
  Cal10 := FindElement<TWinUIBorder>('Cal10');
  CalT10 := FindElement<TWinUITextBlock>('CalT10');
  Cal11 := FindElement<TWinUIBorder>('Cal11');
  CalT11 := FindElement<TWinUITextBlock>('CalT11');
  Cal12 := FindElement<TWinUIBorder>('Cal12');
  CalT12 := FindElement<TWinUITextBlock>('CalT12');
  Cal13 := FindElement<TWinUIBorder>('Cal13');
  CalT13 := FindElement<TWinUITextBlock>('CalT13');
  Cal14 := FindElement<TWinUIBorder>('Cal14');
  CalT14 := FindElement<TWinUITextBlock>('CalT14');
  Cal15 := FindElement<TWinUIBorder>('Cal15');
  CalT15 := FindElement<TWinUITextBlock>('CalT15');
  Cal16 := FindElement<TWinUIBorder>('Cal16');
  CalT16 := FindElement<TWinUITextBlock>('CalT16');
  Cal17 := FindElement<TWinUIBorder>('Cal17');
  CalT17 := FindElement<TWinUITextBlock>('CalT17');
  Cal18 := FindElement<TWinUIBorder>('Cal18');
  CalT18 := FindElement<TWinUITextBlock>('CalT18');
  Cal19 := FindElement<TWinUIBorder>('Cal19');
  CalT19 := FindElement<TWinUITextBlock>('CalT19');
  Cal20 := FindElement<TWinUIBorder>('Cal20');
  CalT20 := FindElement<TWinUITextBlock>('CalT20');
  Cal21 := FindElement<TWinUIBorder>('Cal21');
  CalT21 := FindElement<TWinUITextBlock>('CalT21');
  Cal22 := FindElement<TWinUIBorder>('Cal22');
  CalT22 := FindElement<TWinUITextBlock>('CalT22');
  Cal23 := FindElement<TWinUIBorder>('Cal23');
  CalT23 := FindElement<TWinUITextBlock>('CalT23');
  Cal24 := FindElement<TWinUIBorder>('Cal24');
  CalT24 := FindElement<TWinUITextBlock>('CalT24');
  Cal25 := FindElement<TWinUIBorder>('Cal25');
  CalT25 := FindElement<TWinUITextBlock>('CalT25');
  Cal26 := FindElement<TWinUIBorder>('Cal26');
  CalT26 := FindElement<TWinUITextBlock>('CalT26');
  Cal27 := FindElement<TWinUIBorder>('Cal27');
  CalT27 := FindElement<TWinUITextBlock>('CalT27');
  Cal28 := FindElement<TWinUIBorder>('Cal28');
  CalT28 := FindElement<TWinUITextBlock>('CalT28');
  Cal29 := FindElement<TWinUIBorder>('Cal29');
  CalT29 := FindElement<TWinUITextBlock>('CalT29');
  Cal30 := FindElement<TWinUIBorder>('Cal30');
  CalT30 := FindElement<TWinUITextBlock>('CalT30');
  Cal31 := FindElement<TWinUIBorder>('Cal31');
  CalT31 := FindElement<TWinUITextBlock>('CalT31');
  Cal32 := FindElement<TWinUIBorder>('Cal32');
  CalT32 := FindElement<TWinUITextBlock>('CalT32');
  Cal33 := FindElement<TWinUIBorder>('Cal33');
  CalT33 := FindElement<TWinUITextBlock>('CalT33');
  Cal34 := FindElement<TWinUIBorder>('Cal34');
  CalT34 := FindElement<TWinUITextBlock>('CalT34');
  Cal35 := FindElement<TWinUIBorder>('Cal35');
  CalT35 := FindElement<TWinUITextBlock>('CalT35');
  Cal36 := FindElement<TWinUIBorder>('Cal36');
  CalT36 := FindElement<TWinUITextBlock>('CalT36');
  Cal37 := FindElement<TWinUIBorder>('Cal37');
  CalT37 := FindElement<TWinUITextBlock>('CalT37');
  Cal38 := FindElement<TWinUIBorder>('Cal38');
  CalT38 := FindElement<TWinUITextBlock>('CalT38');
  Cal39 := FindElement<TWinUIBorder>('Cal39');
  CalT39 := FindElement<TWinUITextBlock>('CalT39');
  Cal40 := FindElement<TWinUIBorder>('Cal40');
  CalT40 := FindElement<TWinUITextBlock>('CalT40');
  Cal41 := FindElement<TWinUIBorder>('Cal41');
  CalT41 := FindElement<TWinUITextBlock>('CalT41');
  DecisionsPanel := FindElement<TWinUIStackPanel>('DecisionsPanel');
  DecisionList := FindElement<TWinUIItemsControl>('DecisionList');
  // Event wiring
  // HomePage.xaml(233): Click="FocusClick"
  FocusButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FocusClick'));
  // HomePage.xaml(236): Click="ExportClick"
  FindElement<TWinUIButton>('_rw1').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ExportClick'));
  // HomePage.xaml(254): Click="NewDealClick"
  FindElement<TWinUIButton>('_rw2').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NewDealClick'));
  // HomePage.xaml(297): SizeChanged="FunnelSizeChanged"
  FunnelHost.OnSizeChanged := TWinUISizeChangedEventHandler(PublishedMethod('FunnelSizeChanged'));
  // HomePage.xaml(298): FunnelSizeChanged by name
  Funnel.OnSizeChanged := TWinUISizeChangedEventHandler(PublishedMethod('FunnelSizeChanged'));
  // HomePage.xaml(320): KeyDown="AskKeyDown"
  AskBox.OnKeyDown := TWinUIKeyRoutedEventHandler(PublishedMethod('AskKeyDown'));
  // HomePage.xaml(323): Click="AskClick"
  FindElement<TWinUIButton>('_rw3').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AskClick'));
  // HomePage.xaml(328): Click="ChipClick"
  FindElement<TWinUIButton>('_rw4').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ChipClick'));
  // HomePage.xaml(329): Click="ChipClick"
  FindElement<TWinUIButton>('_rw5').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ChipClick'));
  // HomePage.xaml(330): Click="ChipClick"
  FindElement<TWinUIButton>('_rw6').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ChipClick'));
  // HomePage.xaml(331): Click="ChipClick"
  FindElement<TWinUIButton>('_rw7').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ChipClick'));
  // HomePage.xaml(346): Click="CloseAnswerClick"
  FindElement<TWinUIButton>('_rw8').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('CloseAnswerClick'));
  // HomePage.xaml(368): SizeChanged="GoalTrackSizeChanged"
  GoalTrack.OnSizeChanged := TWinUISizeChangedEventHandler(PublishedMethod('GoalTrackSizeChanged'));
end;

{$IFDEF DEBUG}
// Hot reload: HomePage.xaml edited in the IDE while the app runs
procedure THomePageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
