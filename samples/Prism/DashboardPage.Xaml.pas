unit DashboardPage.Xaml;

{
  TDashboardPageBase: base class of the page TDashboardPage, generated from DashboardPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change DashboardPage.xaml or the published handlers of TDashboardPage
  in DashboardPage.pas; the build regenerates this unit.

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
  TDashboardPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;                // DashboardPage.xaml(228) <Grid>
    RangeYear: TWinUIToggleButton;     // DashboardPage.xaml(235) <ToggleButton>
    RangeHalf: TWinUIToggleButton;     // DashboardPage.xaml(236) <ToggleButton>
    RangeQuarter: TWinUIToggleButton;  // DashboardPage.xaml(237) <ToggleButton>
    RevenueCard: TWinUIBorder;         // DashboardPage.xaml(243) <Border>
    MrrValue: TWinUITextBlock;         // DashboardPage.xaml(254) <TextBlock>
    MrrDelta: TWinUITextBlock;         // DashboardPage.xaml(256) <TextBlock>
    ChartHost: TWinUIGrid;             // DashboardPage.xaml(260) <Grid>
    Area: TWinUIPolygon;               // DashboardPage.xaml(264) <Polygon>
    Line: TWinUIPolyline;              // DashboardPage.xaml(265) <Polyline>
    LastDot: TWinUIEllipse;            // DashboardPage.xaml(266) <Ellipse>
    FirstMonth: TWinUITextBlock;       // DashboardPage.xaml(269) <TextBlock>
    LastMonth: TWinUITextBlock;        // DashboardPage.xaml(270) <TextBlock>
    CustomersValue: TWinUITextBlock;   // DashboardPage.xaml(281) <TextBlock>
    ArpuValue: TWinUITextBlock;        // DashboardPage.xaml(286) <TextBlock>
    ChurnValue: TWinUITextBlock;       // DashboardPage.xaml(291) <TextBlock>
    GoalsCard: TWinUIBorder;           // DashboardPage.xaml(303) <Border>
    GoalList: TWinUIItemsControl;      // DashboardPage.xaml(307) <ItemsControl>
    SourceCard: TWinUIBorder;          // DashboardPage.xaml(326) <Border>
    SourceBar0: TWinUIBorder;          // DashboardPage.xaml(341) <Border>
    SourceBar1: TWinUIBorder;          // DashboardPage.xaml(355) <Border>
    SourceBar2: TWinUIBorder;          // DashboardPage.xaml(369) <Border>
    SourceBar3: TWinUIBorder;          // DashboardPage.xaml(383) <Border>
    SourceBar4: TWinUIBorder;          // DashboardPage.xaml(397) <Border>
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
  // DashboardPage.xaml(1): the page; event attributes became the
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
    '      <LinearGradientBrush x:Key="AreaBrush" StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '        <GradientStop Color="#594F5BF5" Offset="0" />' + sLineBreak +
    '        <GradientStop Color="#004F5BF5" Offset="1" />' + sLineBreak +
    '      </LinearGradientBrush>' + sLineBreak +
    '    </ResourceDictionary>' + sLineBreak +
    '  </Page.Resources>' + sLineBreak +
    '  <ScrollViewer HorizontalScrollMode="Disabled" VerticalScrollBarVisibility="Auto">' + sLineBreak +
    '    <StackPanel Spacing="14" Padding="2,4,10,24" MaxWidth="1500">' + sLineBreak +
    '      <Grid x:Name="Header" Margin="4,6,0,0">' + sLineBreak +
    '        <StackPanel Spacing="2">' + sLineBreak +
    '          <TextBlock Text="Dashboard" Style="{StaticResource Caption}" />' + sLineBreak +
    '          <TextBlock Text="Performance" Style="{StaticResource PageTitle}" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '        <Border Background="{StaticResource FieldBrush}" CornerRadius="11" Padding="3" HorizontalAlignment="Right" VerticalAlignment="Center">' + sLineBreak +
    '          <StackPanel Orientation="Horizontal" Spacing="2">' + sLineBreak +
    '            <ToggleButton x:Name="RangeYear" Content="12 months" Style="{StaticResource Segment}" Tag="12" IsChecked="True" />' + sLineBreak +
    '            <ToggleButton x:Name="RangeHalf" Content="6 months" Style="{StaticResource Segment}" Tag="6" />' + sLineBreak +
    '            <ToggleButton x:Name="RangeQuarter" Content="3 months" Style="{StaticResource Segment}" Tag="3" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="RevenueCard" Style="{StaticResource Card}" Padding="0">' + sLineBreak +
    '        <Grid>' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="230" />' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '          <StackPanel Padding="22,18,22,0" Spacing="4">' + sLineBreak +
    '            <TextBlock Text="Monthly recurring revenue" Style="{StaticResource Label}" />' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="12">' + sLineBreak +
    '              <TextBlock x:Name="MrrValue" Text="$177,942" Style="{StaticResource Big}" />' + sLineBreak +
    '              <Border Style="{StaticResource Pill}" Background="{StaticResource GoodSoftBrush}" Padding="10,4">' + sLineBreak +
    '                <TextBlock x:Name="MrrDelta" Text="+4.4% this month" Style="{StaticResource PillText}" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <Grid x:Name="ChartHost" Grid.Row="1" Margin="22,12,22,0">' + sLineBreak +
    '            <Rectangle Height="1" VerticalAlignment="Top" Margin="0,40,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Rectangle Height="1" VerticalAlignment="Top" Margin="0,100,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Rectangle Height="1" VerticalAlignment="Top" Margin="0,160,0,0" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Polygon x:Name="Area" Fill="{StaticResource AreaBrush}" />' + sLineBreak +
    '            <Polyline x:Name="Line" Stroke="{StaticResource Accent}" StrokeThickness="2.5" StrokeLineJoin="Round" />' + sLineBreak +
    '            <Ellipse x:Name="LastDot" Width="12" Height="12" HorizontalAlignment="Left" VerticalAlignment="Top" Fill="{StaticResource Accent}" Stroke="{StaticResource CardBrush}" StrokeThickness="3" /' +
    '>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Grid Grid.Row="2" Margin="22,8,22,14">' + sLineBreak +
    '            <TextBlock x:Name="FirstMonth" Text="December - $110.8k" Style="{StaticResource Caption}" />' + sLineBreak +
    '            <TextBlock x:Name="LastMonth" Text="November" Style="{StaticResource Caption}" HorizontalAlignment="Right" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Grid Grid.Row="3" BorderBrush="{StaticResource LineBrush}" BorderThickness="0,1,0,0">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Padding="22,16" Spacing="2">' + sLineBreak +
    '              <TextBlock Text="Active customers" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock Text="6 new this month" Style="{StaticResource Caption}" />' + sLineBreak +
    '              <TextBlock x:Name="CustomersValue" Text="127" Style="{StaticResource Value}" Margin="0,8,0,0" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="1" Padding="22,16" Spacing="2" BorderBrush="{StaticResource LineBrush}" BorderThickness="1,0,1,0">' + sLineBreak +
    '              <TextBlock Text="Revenue per customer" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock Text="monthly average" Style="{StaticResource Caption}" />' + sLineBreak +
    '              <TextBlock x:Name="ArpuValue" Text="$1,338" Style="{StaticResource Value}" Margin="0,8,0,0" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="2" Padding="22,16" Spacing="2">' + sLineBreak +
    '              <TextBlock Text="Churn" Style="{StaticResource Label}" />' + sLineBreak +
    '              <TextBlock Text="within the 2.5% limit" Style="{StaticResource Caption}" />' + sLineBreak +
    '              <TextBlock x:Name="ChurnValue" Text="1.9%" Style="{StaticResource Value}" Margin="0,8,0,0" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      <Grid ColumnSpacing="14">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="GoalsCard" Style="{StaticResource Card}">' + sLineBreak +
    '          <StackPanel Spacing="4">' + sLineBreak +
    '            <TextBlock Text="Team goals" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBlock Text="Four of four on track" Style="{StaticResource Caption}" />' + sLineBreak +
    '            <ItemsControl x:Name="GoalList" Margin="0,8,0,0">' + sLineBreak +
    '              <ItemsControl.ItemTemplate>' + sLineBreak +
    '                <DataTemplate>' + sLineBreak +
    '                  <StackPanel Spacing="6" Margin="0,8,0,8">' + sLineBreak +
    '                    <Grid>' + sLineBreak +
    '                      <StackPanel>' + sLineBreak +
    '                        <TextBlock Text="{Binding Name}" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock Text="{Binding Detail}" FontSize="11.5" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                      <TextBlock Text="{Binding PercentText}" FontSize="13" FontWeight="SemiBold" HorizontalAlignment="Right" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    </Grid>' + sLineBreak +
    '                    <ProgressBar Value="{Binding Percent}" Maximum="100" Height="6" CornerRadius="3" Background="{StaticResource Ink14}" Foreground="{StaticResource Accent}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </DataTemplate>' + sLineBreak +
    '              </ItemsControl.ItemTemplate>' + sLineBreak +
    '            </ItemsControl>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="SourceCard" Grid.Column="1" Style="{StaticResource Card}">' + sLineBreak +
    '          <StackPanel Spacing="4">' + sLineBreak +
    '            <TextBlock Text="Where the revenue came from" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBlock Text="Won deals this quarter, by source" Style="{StaticResource Caption}" />' + sLineBreak +
    '            <StackPanel Spacing="6" Margin="0,10,0,4">' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Referrals" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="$408k  -  34%" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <Grid Height="10">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="34*" />' + sLineBreak +
    '                  <ColumnDefinition Width="6*" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="5" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="SourceBar0" CornerRadius="5" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Spacing="6" Margin="0,10,0,4">' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Website" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="$312k  -  26%" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <Grid Height="10">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="26*" />' + sLineBreak +
    '                  <ColumnDefinition Width="14*" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="5" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="SourceBar1" CornerRadius="5" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Spacing="6" Margin="0,10,0,4">' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Outbound" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="$216k  -  18%" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <Grid Height="10">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="18*" />' + sLineBreak +
    '                  <ColumnDefinition Width="22*" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="5" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="SourceBar2" CornerRadius="5" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Spacing="6" Margin="0,10,0,4">' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Partners" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="$168k  -  14%" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <Grid Height="10">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="14*" />' + sLineBreak +
    '                  <ColumnDefinition Width="26*" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="5" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="SourceBar3" CornerRadius="5" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Spacing="6" Margin="0,10,0,4">' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Events" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="$96k  -  8%" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <Grid Height="10">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="8*" />' + sLineBreak +
    '                  <ColumnDefinition Width="32*" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Grid.ColumnSpan="2" CornerRadius="5" Background="{StaticResource Ink0D}" />' + sLineBreak +
    '                <Border x:Name="SourceBar4" CornerRadius="5" Background="{StaticResource BarBrush}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </StackPanel>' + sLineBreak +
    '  </ScrollViewer>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:RangeYear:TWinUIToggleButton;F:RangeHalf:TWinUIToggleButton;F:RangeQuarter:TWinUIToggleButton;F:RevenueCard:TWinUIBorder;F:MrrValue:TWinUITextBlock;F:MrrDelta:TWinUITextBlock;F:C' +
    'hartHost:TWinUIGrid;F:Area:TWinUIPolygon;F:Line:TWinUIPolyline;F:LastDot:TWinUIEllipse;F:FirstMonth:TWinUITextBlock;F:LastMonth:TWinUITextBlock;F:CustomersValue:TWinUITextBlock;F:ArpuValue:TWinUITextB' +
    'lock;F:ChurnValue:TWinUITextBlock;F:GoalsCard:TWinUIBorder;F:GoalList:TWinUIItemsControl;F:SourceCard:TWinUIBorder;F:SourceBar0:TWinUIBorder;F:SourceBar1:TWinUIBorder;F:SourceBar2:TWinUIBorder;F:Sourc' +
    'eBar3:TWinUIBorder;F:SourceBar4:TWinUIBorder;E:ChartHost.SizeChanged=ChartSizeChanged;E:RangeHalf.Click=RangeClick;E:RangeQuarter.Click=RangeClick;E:RangeYear.Click=RangeClick';
  {$ENDIF}

constructor TDashboardPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'DashboardPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TDashboardPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  RangeYear := FindElement<TWinUIToggleButton>('RangeYear');
  RangeHalf := FindElement<TWinUIToggleButton>('RangeHalf');
  RangeQuarter := FindElement<TWinUIToggleButton>('RangeQuarter');
  RevenueCard := FindElement<TWinUIBorder>('RevenueCard');
  MrrValue := FindElement<TWinUITextBlock>('MrrValue');
  MrrDelta := FindElement<TWinUITextBlock>('MrrDelta');
  ChartHost := FindElement<TWinUIGrid>('ChartHost');
  Area := FindElement<TWinUIPolygon>('Area');
  Line := FindElement<TWinUIPolyline>('Line');
  LastDot := FindElement<TWinUIEllipse>('LastDot');
  FirstMonth := FindElement<TWinUITextBlock>('FirstMonth');
  LastMonth := FindElement<TWinUITextBlock>('LastMonth');
  CustomersValue := FindElement<TWinUITextBlock>('CustomersValue');
  ArpuValue := FindElement<TWinUITextBlock>('ArpuValue');
  ChurnValue := FindElement<TWinUITextBlock>('ChurnValue');
  GoalsCard := FindElement<TWinUIBorder>('GoalsCard');
  GoalList := FindElement<TWinUIItemsControl>('GoalList');
  SourceCard := FindElement<TWinUIBorder>('SourceCard');
  SourceBar0 := FindElement<TWinUIBorder>('SourceBar0');
  SourceBar1 := FindElement<TWinUIBorder>('SourceBar1');
  SourceBar2 := FindElement<TWinUIBorder>('SourceBar2');
  SourceBar3 := FindElement<TWinUIBorder>('SourceBar3');
  SourceBar4 := FindElement<TWinUIBorder>('SourceBar4');
  // Event wiring
  // DashboardPage.xaml(235): Click="RangeClick"
  RangeYear.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('RangeClick'));
  // DashboardPage.xaml(236): Click="RangeClick"
  RangeHalf.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('RangeClick'));
  // DashboardPage.xaml(237): Click="RangeClick"
  RangeQuarter.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('RangeClick'));
  // DashboardPage.xaml(260): SizeChanged="ChartSizeChanged"
  ChartHost.OnSizeChanged := TWinUISizeChangedEventHandler(PublishedMethod('ChartSizeChanged'));
end;

{$IFDEF DEBUG}
// Hot reload: DashboardPage.xaml edited in the IDE while the app runs
procedure TDashboardPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
