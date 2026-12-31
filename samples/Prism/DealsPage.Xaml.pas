unit DealsPage.Xaml;

{
  TDealsPageBase: base class of the page TDealsPage, generated from DealsPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change DealsPage.xaml or the published handlers of TDealsPage
  in DealsPage.pas; the build regenerates this unit.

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
  TDealsPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;              // DealsPage.xaml(229) <Grid>
    SummaryText: TWinUITextBlock;    // DealsPage.xaml(233) <TextBlock>
    NewButton: TWinUIButton;         // DealsPage.xaml(235) <Button>
    FilterBar: TWinUIBorder;         // DealsPage.xaml(240) <Border>
    FilterBox: TWinUITextBox;        // DealsPage.xaml(247) <TextBox>
    OwnerBox: TWinUIComboBox;        // DealsPage.xaml(249) <ComboBox>
    TemperatureBox: TWinUIComboBox;  // DealsPage.xaml(255) <ComboBox>
    Board: TWinUIGrid;               // DealsPage.xaml(265) <Grid>
    Column0: TWinUIBorder;           // DealsPage.xaml(272) <Border>
    ColumnCount0: TWinUITextBlock;   // DealsPage.xaml(283) <TextBlock>
    ColumnValue0: TWinUITextBlock;   // DealsPage.xaml(286) <TextBlock>
    List0: TWinUIItemsControl;       // DealsPage.xaml(289) <ItemsControl>
    Column1: TWinUIBorder;           // DealsPage.xaml(330) <Border>
    ColumnCount1: TWinUITextBlock;   // DealsPage.xaml(341) <TextBlock>
    ColumnValue1: TWinUITextBlock;   // DealsPage.xaml(344) <TextBlock>
    List1: TWinUIItemsControl;       // DealsPage.xaml(347) <ItemsControl>
    Column2: TWinUIBorder;           // DealsPage.xaml(388) <Border>
    ColumnCount2: TWinUITextBlock;   // DealsPage.xaml(399) <TextBlock>
    ColumnValue2: TWinUITextBlock;   // DealsPage.xaml(402) <TextBlock>
    List2: TWinUIItemsControl;       // DealsPage.xaml(405) <ItemsControl>
    Column3: TWinUIBorder;           // DealsPage.xaml(446) <Border>
    ColumnCount3: TWinUITextBlock;   // DealsPage.xaml(457) <TextBlock>
    ColumnValue3: TWinUITextBlock;   // DealsPage.xaml(460) <TextBlock>
    List3: TWinUIItemsControl;       // DealsPage.xaml(463) <ItemsControl>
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
  // DealsPage.xaml(1): the page; event attributes became the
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
    '  <Grid Padding="2,4,10,16" RowSpacing="14">' + sLineBreak +
    '    <Grid.RowDefinitions>' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '      <RowDefinition Height="*" />' + sLineBreak +
    '    </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid x:Name="Header" Margin="4,6,0,0">' + sLineBreak +
    '      <StackPanel Spacing="2">' + sLineBreak +
    '        <TextBlock Text="Sales pipeline" Style="{StaticResource Caption}" />' + sLineBreak +
    '        <TextBlock Text="Deals" Style="{StaticResource PageTitle}" />' + sLineBreak +
    '        <TextBlock x:Name="SummaryText" Text="17 open deals - $900k in the pipeline - weighted forecast $426k" Style="{StaticResource Label}" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <Button x:Name="NewButton" Style="{StaticResource Primary}" HorizontalAlignment="Right" VerticalAlignment="Center">' + sLineBreak +
    '        <StackPanel Orientation="Horizontal" Spacing="8"><FontIcon Glyph="" FontSize="12" /><TextBlock Text="New deal" /></StackPanel>' + sLineBreak +
    '      </Button>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Border x:Name="FilterBar" Grid.Row="1" Style="{StaticResource Card}" Padding="10">' + sLineBreak +
    '      <Grid ColumnSpacing="10">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="180" />' + sLineBreak +
    '          <ColumnDefinition Width="180" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        <TextBox x:Name="FilterBox" PlaceholderText="Search deal or company..." CornerRadius="10" AutomationProperties.Name="Search deal or company" />' + sLineBreak +
    '        <ComboBox x:Name="OwnerBox" Grid.Column="1" HorizontalAlignment="Stretch" CornerRadius="10" PlaceholderText="Owner">' + sLineBreak +
    '          <ComboBoxItem Content="Every owner" />' + sLineBreak +
    '          <ComboBoxItem Content="Nora Duarte (ND)" />' + sLineBreak +
    '          <ComboBoxItem Content="Chris Moreau (CM)" />' + sLineBreak +
    '          <ComboBoxItem Content="Jonas Kade (JK)" />' + sLineBreak +
    '        </ComboBox>' + sLineBreak +
    '        <ComboBox x:Name="TemperatureBox" Grid.Column="2" HorizontalAlignment="Stretch" CornerRadius="10" PlaceholderText="Temperature">' + sLineBreak +
    '          <ComboBoxItem Content="Any temperature" />' + sLineBreak +
    '          <ComboBoxItem Content="Hot" />' + sLineBreak +
    '          <ComboBoxItem Content="Warm" />' + sLineBreak +
    '          <ComboBoxItem Content="Cold" />' + sLineBreak +
    '        </ComboBox>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '' + sLineBreak +
    '    <ScrollViewer Grid.Row="2" HorizontalScrollMode="Auto" HorizontalScrollBarVisibility="Auto" VerticalScrollMode="Disabled" VerticalScrollBarVisibility="Disabled">' + sLineBreak +
    '      <Grid x:Name="Board" ColumnSpacing="12" MinWidth="980">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        <Border x:Name="Column0" Grid.Column="0" Style="{StaticResource Card}" Padding="12,0,12,0">' + sLineBreak +
    '          <Grid RowSpacing="10">' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="*" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2">' + sLineBreak +
    '              <Border Height="3" CornerRadius="2" Margin="0,0,0,12" Background="{StaticResource ColdBrush}" />' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Lead" FontSize="15" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <Border HorizontalAlignment="Right" MinWidth="22" Height="20" CornerRadius="10" Padding="6,0" Background="{StaticResource Ink0D}">' + sLineBreak +
    '                  <TextBlock x:Name="ColumnCount0" Text="0" FontSize="11" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <TextBlock x:Name="ColumnValue0" Text="$0 - 0% chance" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Hidden" Margin="-4,0,-4,0" Padding="4,0,4,0">' + sLineBreak +
    '              <ItemsControl x:Name="List0" Margin="0,0,0,12">' + sLineBreak +
    '                <ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                  <TransitionCollection>' + sLineBreak +
    '                    <EntranceThemeTransition FromVerticalOffset="24" IsStaggeringEnabled="True" />' + sLineBreak +
    '                    <AddDeleteThemeTransition />' + sLineBreak +
    '                    <RepositionThemeTransition />' + sLineBreak +
    '                  </TransitionCollection>' + sLineBreak +
    '                </ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                <ItemsControl.ItemTemplate>' + sLineBreak +
    '                  <DataTemplate>' + sLineBreak +
    '                    <Border Style="{StaticResource Card}" Padding="14,12" CornerRadius="14" Margin="0,0,0,10" Background="{StaticResource FieldBrush}">' + sLineBreak +
    '                      <StackPanel Spacing="6">' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource HotBrush}" VerticalAlignment="Center" Visibility="{Binding IsHot, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource WarmBrush}" VerticalAlignment="Center" Visibility="{Binding IsWarm, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource ColdBrush}" VerticalAlignment="Center" Visibility="{Binding IsCold, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <TextBlock Text="{Binding TemperatureText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                          </StackPanel>' + sLineBreak +
    '                          <TextBlock Text="{Binding CloseText}" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <TextBlock Text="{Binding Title}" FontSize="14" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock Text="{Binding Company}" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        <Grid Height="4" Margin="0,4,0,2" Width="180" HorizontalAlignment="Left">' + sLineBreak +
    '                          <Border CornerRadius="2" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                          <Border CornerRadius="2" HorizontalAlignment="Left" Width="{Binding ProgressWidth}" Background="{StaticResource Accent}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <TextBlock Text="{Binding AmountText}" FontSize="15" FontWeight="SemiBold" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                          <Border Width="26" Height="26" CornerRadius="13" HorizontalAlignment="Right" Background="{StaticResource AccentSoft}">' + sLineBreak +
    '                            <TextBlock Text="{Binding Owner}" FontSize="9.5" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '                          </Border>' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                  </DataTemplate>' + sLineBreak +
    '                </ItemsControl.ItemTemplate>' + sLineBreak +
    '              </ItemsControl>' + sLineBreak +
    '            </ScrollViewer>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <Border x:Name="Column1" Grid.Column="1" Style="{StaticResource Card}" Padding="12,0,12,0">' + sLineBreak +
    '          <Grid RowSpacing="10">' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="*" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2">' + sLineBreak +
    '              <Border Height="3" CornerRadius="2" Margin="0,0,0,12" Background="{StaticResource WarmBrush}" />' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Qualified" FontSize="15" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <Border HorizontalAlignment="Right" MinWidth="22" Height="20" CornerRadius="10" Padding="6,0" Background="{StaticResource Ink0D}">' + sLineBreak +
    '                  <TextBlock x:Name="ColumnCount1" Text="0" FontSize="11" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <TextBlock x:Name="ColumnValue1" Text="$0 - 0% chance" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Hidden" Margin="-4,0,-4,0" Padding="4,0,4,0">' + sLineBreak +
    '              <ItemsControl x:Name="List1" Margin="0,0,0,12">' + sLineBreak +
    '                <ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                  <TransitionCollection>' + sLineBreak +
    '                    <EntranceThemeTransition FromVerticalOffset="24" IsStaggeringEnabled="True" />' + sLineBreak +
    '                    <AddDeleteThemeTransition />' + sLineBreak +
    '                    <RepositionThemeTransition />' + sLineBreak +
    '                  </TransitionCollection>' + sLineBreak +
    '                </ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                <ItemsControl.ItemTemplate>' + sLineBreak +
    '                  <DataTemplate>' + sLineBreak +
    '                    <Border Style="{StaticResource Card}" Padding="14,12" CornerRadius="14" Margin="0,0,0,10" Background="{StaticResource FieldBrush}">' + sLineBreak +
    '                      <StackPanel Spacing="6">' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource HotBrush}" VerticalAlignment="Center" Visibility="{Binding IsHot, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource WarmBrush}" VerticalAlignment="Center" Visibility="{Binding IsWarm, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource ColdBrush}" VerticalAlignment="Center" Visibility="{Binding IsCold, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <TextBlock Text="{Binding TemperatureText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                          </StackPanel>' + sLineBreak +
    '                          <TextBlock Text="{Binding CloseText}" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <TextBlock Text="{Binding Title}" FontSize="14" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock Text="{Binding Company}" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        <Grid Height="4" Margin="0,4,0,2" Width="180" HorizontalAlignment="Left">' + sLineBreak +
    '                          <Border CornerRadius="2" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                          <Border CornerRadius="2" HorizontalAlignment="Left" Width="{Binding ProgressWidth}" Background="{StaticResource Accent}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <TextBlock Text="{Binding AmountText}" FontSize="15" FontWeight="SemiBold" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                          <Border Width="26" Height="26" CornerRadius="13" HorizontalAlignment="Right" Background="{StaticResource AccentSoft}">' + sLineBreak +
    '                            <TextBlock Text="{Binding Owner}" FontSize="9.5" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '                          </Border>' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                  </DataTemplate>' + sLineBreak +
    '                </ItemsControl.ItemTemplate>' + sLineBreak +
    '              </ItemsControl>' + sLineBreak +
    '            </ScrollViewer>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <Border x:Name="Column2" Grid.Column="2" Style="{StaticResource Card}" Padding="12,0,12,0">' + sLineBreak +
    '          <Grid RowSpacing="10">' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="*" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2">' + sLineBreak +
    '              <Border Height="3" CornerRadius="2" Margin="0,0,0,12" Background="{StaticResource AccentText}" />' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Proposal" FontSize="15" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <Border HorizontalAlignment="Right" MinWidth="22" Height="20" CornerRadius="10" Padding="6,0" Background="{StaticResource Ink0D}">' + sLineBreak +
    '                  <TextBlock x:Name="ColumnCount2" Text="0" FontSize="11" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <TextBlock x:Name="ColumnValue2" Text="$0 - 0% chance" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Hidden" Margin="-4,0,-4,0" Padding="4,0,4,0">' + sLineBreak +
    '              <ItemsControl x:Name="List2" Margin="0,0,0,12">' + sLineBreak +
    '                <ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                  <TransitionCollection>' + sLineBreak +
    '                    <EntranceThemeTransition FromVerticalOffset="24" IsStaggeringEnabled="True" />' + sLineBreak +
    '                    <AddDeleteThemeTransition />' + sLineBreak +
    '                    <RepositionThemeTransition />' + sLineBreak +
    '                  </TransitionCollection>' + sLineBreak +
    '                </ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                <ItemsControl.ItemTemplate>' + sLineBreak +
    '                  <DataTemplate>' + sLineBreak +
    '                    <Border Style="{StaticResource Card}" Padding="14,12" CornerRadius="14" Margin="0,0,0,10" Background="{StaticResource FieldBrush}">' + sLineBreak +
    '                      <StackPanel Spacing="6">' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource HotBrush}" VerticalAlignment="Center" Visibility="{Binding IsHot, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource WarmBrush}" VerticalAlignment="Center" Visibility="{Binding IsWarm, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource ColdBrush}" VerticalAlignment="Center" Visibility="{Binding IsCold, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <TextBlock Text="{Binding TemperatureText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                          </StackPanel>' + sLineBreak +
    '                          <TextBlock Text="{Binding CloseText}" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <TextBlock Text="{Binding Title}" FontSize="14" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock Text="{Binding Company}" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        <Grid Height="4" Margin="0,4,0,2" Width="180" HorizontalAlignment="Left">' + sLineBreak +
    '                          <Border CornerRadius="2" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                          <Border CornerRadius="2" HorizontalAlignment="Left" Width="{Binding ProgressWidth}" Background="{StaticResource Accent}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <TextBlock Text="{Binding AmountText}" FontSize="15" FontWeight="SemiBold" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                          <Border Width="26" Height="26" CornerRadius="13" HorizontalAlignment="Right" Background="{StaticResource AccentSoft}">' + sLineBreak +
    '                            <TextBlock Text="{Binding Owner}" FontSize="9.5" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '                          </Border>' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                  </DataTemplate>' + sLineBreak +
    '                </ItemsControl.ItemTemplate>' + sLineBreak +
    '              </ItemsControl>' + sLineBreak +
    '            </ScrollViewer>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <Border x:Name="Column3" Grid.Column="3" Style="{StaticResource Card}" Padding="12,0,12,0">' + sLineBreak +
    '          <Grid RowSpacing="10">' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="*" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2">' + sLineBreak +
    '              <Border Height="3" CornerRadius="2" Margin="0,0,0,12" Background="{StaticResource Accent}" />' + sLineBreak +
    '              <Grid>' + sLineBreak +
    '                <TextBlock Text="Negotiation" FontSize="15" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <Border HorizontalAlignment="Right" MinWidth="22" Height="20" CornerRadius="10" Padding="6,0" Background="{StaticResource Ink0D}">' + sLineBreak +
    '                  <TextBlock x:Name="ColumnCount3" Text="0" FontSize="11" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '              <TextBlock x:Name="ColumnValue3" Text="$0 - 0% chance" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Hidden" Margin="-4,0,-4,0" Padding="4,0,4,0">' + sLineBreak +
    '              <ItemsControl x:Name="List3" Margin="0,0,0,12">' + sLineBreak +
    '                <ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                  <TransitionCollection>' + sLineBreak +
    '                    <EntranceThemeTransition FromVerticalOffset="24" IsStaggeringEnabled="True" />' + sLineBreak +
    '                    <AddDeleteThemeTransition />' + sLineBreak +
    '                    <RepositionThemeTransition />' + sLineBreak +
    '                  </TransitionCollection>' + sLineBreak +
    '                </ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                <ItemsControl.ItemTemplate>' + sLineBreak +
    '                  <DataTemplate>' + sLineBreak +
    '                    <Border Style="{StaticResource Card}" Padding="14,12" CornerRadius="14" Margin="0,0,0,10" Background="{StaticResource FieldBrush}">' + sLineBreak +
    '                      <StackPanel Spacing="6">' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource HotBrush}" VerticalAlignment="Center" Visibility="{Binding IsHot, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource WarmBrush}" VerticalAlignment="Center" Visibility="{Binding IsWarm, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <Ellipse Width="7" Height="7" Fill="{StaticResource ColdBrush}" VerticalAlignment="Center" Visibility="{Binding IsCold, Converter={StaticResource BoolToVisibility}}" />' + sLineBreak +
    '                            <TextBlock Text="{Binding TemperatureText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                          </StackPanel>' + sLineBreak +
    '                          <TextBlock Text="{Binding CloseText}" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <TextBlock Text="{Binding Title}" FontSize="14" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        <TextBlock Text="{Binding Company}" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                        <Grid Height="4" Margin="0,4,0,2" Width="180" HorizontalAlignment="Left">' + sLineBreak +
    '                          <Border CornerRadius="2" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                          <Border CornerRadius="2" HorizontalAlignment="Left" Width="{Binding ProgressWidth}" Background="{StaticResource Accent}" />' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                        <Grid>' + sLineBreak +
    '                          <TextBlock Text="{Binding AmountText}" FontSize="15" FontWeight="SemiBold" VerticalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                          <Border Width="26" Height="26" CornerRadius="13" HorizontalAlignment="Right" Background="{StaticResource AccentSoft}">' + sLineBreak +
    '                            <TextBlock Text="{Binding Owner}" FontSize="9.5" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '                          </Border>' + sLineBreak +
    '                        </Grid>' + sLineBreak +
    '                      </StackPanel>' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                  </DataTemplate>' + sLineBreak +
    '                </ItemsControl.ItemTemplate>' + sLineBreak +
    '              </ItemsControl>' + sLineBreak +
    '            </ScrollViewer>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </ScrollViewer>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:SummaryText:TWinUITextBlock;F:NewButton:TWinUIButton;F:FilterBar:TWinUIBorder;F:FilterBox:TWinUITextBox;F:OwnerBox:TWinUIComboBox;F:TemperatureBox:TWinUIComboBox;F:Board:TWinUIGr' +
    'id;F:Column0:TWinUIBorder;F:ColumnCount0:TWinUITextBlock;F:ColumnValue0:TWinUITextBlock;F:List0:TWinUIItemsControl;F:Column1:TWinUIBorder;F:ColumnCount1:TWinUITextBlock;F:ColumnValue1:TWinUITextBlock;' +
    'F:List1:TWinUIItemsControl;F:Column2:TWinUIBorder;F:ColumnCount2:TWinUITextBlock;F:ColumnValue2:TWinUITextBlock;F:List2:TWinUIItemsControl;F:Column3:TWinUIBorder;F:ColumnCount3:TWinUITextBlock;F:Colum' +
    'nValue3:TWinUITextBlock;F:List3:TWinUIItemsControl;E:FilterBox.TextChanged=FilterChanged;E:NewButton.Click=NewDealClick;E:OwnerBox.SelectionChanged=OwnerChanged;E:TemperatureBox.SelectionChanged=Owner' +
    'Changed';
  {$ENDIF}

constructor TDealsPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'DealsPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TDealsPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  SummaryText := FindElement<TWinUITextBlock>('SummaryText');
  NewButton := FindElement<TWinUIButton>('NewButton');
  FilterBar := FindElement<TWinUIBorder>('FilterBar');
  FilterBox := FindElement<TWinUITextBox>('FilterBox');
  OwnerBox := FindElement<TWinUIComboBox>('OwnerBox');
  TemperatureBox := FindElement<TWinUIComboBox>('TemperatureBox');
  Board := FindElement<TWinUIGrid>('Board');
  Column0 := FindElement<TWinUIBorder>('Column0');
  ColumnCount0 := FindElement<TWinUITextBlock>('ColumnCount0');
  ColumnValue0 := FindElement<TWinUITextBlock>('ColumnValue0');
  List0 := FindElement<TWinUIItemsControl>('List0');
  Column1 := FindElement<TWinUIBorder>('Column1');
  ColumnCount1 := FindElement<TWinUITextBlock>('ColumnCount1');
  ColumnValue1 := FindElement<TWinUITextBlock>('ColumnValue1');
  List1 := FindElement<TWinUIItemsControl>('List1');
  Column2 := FindElement<TWinUIBorder>('Column2');
  ColumnCount2 := FindElement<TWinUITextBlock>('ColumnCount2');
  ColumnValue2 := FindElement<TWinUITextBlock>('ColumnValue2');
  List2 := FindElement<TWinUIItemsControl>('List2');
  Column3 := FindElement<TWinUIBorder>('Column3');
  ColumnCount3 := FindElement<TWinUITextBlock>('ColumnCount3');
  ColumnValue3 := FindElement<TWinUITextBlock>('ColumnValue3');
  List3 := FindElement<TWinUIItemsControl>('List3');
  // Event wiring
  // DealsPage.xaml(235): Click="NewDealClick"
  NewButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NewDealClick'));
  // DealsPage.xaml(247): TextChanged="FilterChanged"
  FilterBox.OnTextChanged := TWinUITextChangedEventHandler(PublishedMethod('FilterChanged'));
  // DealsPage.xaml(249): SelectionChanged="OwnerChanged"
  OwnerBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('OwnerChanged'));
  // DealsPage.xaml(255): SelectionChanged="OwnerChanged"
  TemperatureBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('OwnerChanged'));
end;

{$IFDEF DEBUG}
// Hot reload: DealsPage.xaml edited in the IDE while the app runs
procedure TDealsPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
