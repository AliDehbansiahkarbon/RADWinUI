unit BillingPage.Xaml;

{
  TBillingPageBase: base class of the page TBillingPage, generated from BillingPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change BillingPage.xaml or the published handlers of TBillingPage
  in BillingPage.pas; the build regenerates this unit.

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
  TBillingPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;              // BillingPage.xaml(218) <Grid>
    SummaryText: TWinUITextBlock;    // BillingPage.xaml(225) <TextBlock>
    ExportButton: TWinUIButton;      // BillingPage.xaml(227) <Button>
    InvoicedCard: TWinUIBorder;      // BillingPage.xaml(242) <Border>
    InvoicedValue: TWinUITextBlock;  // BillingPage.xaml(246) <TextBlock>
    OpenCard: TWinUIBorder;          // BillingPage.xaml(249) <Border>
    OpenValue: TWinUITextBlock;      // BillingPage.xaml(253) <TextBlock>
    MonthsCard: TWinUIBorder;        // BillingPage.xaml(257) <Border>
    MonthsHint: TWinUITextBlock;     // BillingPage.xaml(266) <TextBlock>
    GrowthText: TWinUITextBlock;     // BillingPage.xaml(271) <TextBlock>
    MVal0: TWinUITextBlock;          // BillingPage.xaml(280) <TextBlock>
    MBar0: TWinUIBorder;             // BillingPage.xaml(281) <Border>
    MDay0: TWinUITextBlock;          // BillingPage.xaml(282) <TextBlock>
    MVal1: TWinUITextBlock;          // BillingPage.xaml(285) <TextBlock>
    MBar1: TWinUIBorder;             // BillingPage.xaml(286) <Border>
    MDay1: TWinUITextBlock;          // BillingPage.xaml(287) <TextBlock>
    MVal2: TWinUITextBlock;          // BillingPage.xaml(290) <TextBlock>
    MBar2: TWinUIBorder;             // BillingPage.xaml(291) <Border>
    MDay2: TWinUITextBlock;          // BillingPage.xaml(292) <TextBlock>
    MVal3: TWinUITextBlock;          // BillingPage.xaml(295) <TextBlock>
    MBar3: TWinUIBorder;             // BillingPage.xaml(296) <Border>
    MDay3: TWinUITextBlock;          // BillingPage.xaml(297) <TextBlock>
    MVal4: TWinUITextBlock;          // BillingPage.xaml(300) <TextBlock>
    MBar4: TWinUIBorder;             // BillingPage.xaml(301) <Border>
    MDay4: TWinUITextBlock;          // BillingPage.xaml(302) <TextBlock>
    MVal5: TWinUITextBlock;          // BillingPage.xaml(305) <TextBlock>
    MBar5: TWinUIBorder;             // BillingPage.xaml(306) <Border>
    MDay5: TWinUITextBlock;          // BillingPage.xaml(307) <TextBlock>
    PayersCard: TWinUIBorder;        // BillingPage.xaml(312) <Border>
    PayerList: TWinUIItemsControl;   // BillingPage.xaml(316) <ItemsControl>
    ListCard: TWinUIBorder;          // BillingPage.xaml(333) <Border>
    Filter0: TWinUIToggleButton;     // BillingPage.xaml(343) <ToggleButton>
    Filter1: TWinUIToggleButton;     // BillingPage.xaml(344) <ToggleButton>
    Filter2: TWinUIToggleButton;     // BillingPage.xaml(345) <ToggleButton>
    Filter3: TWinUIToggleButton;     // BillingPage.xaml(346) <ToggleButton>
    InvoiceList: TWinUIListView;     // BillingPage.xaml(365) <ListView>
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
  // BillingPage.xaml(1): the page; event attributes became the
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
    '  <Grid RowSpacing="16" Padding="0,2,0,0">' + sLineBreak +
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
    '        <TextBlock Style="{StaticResource PageTitle}" Text="Billing" />' + sLineBreak +
    '        <TextBlock x:Name="SummaryText" Style="{StaticResource Label}" FontSize="14" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <Button x:Name="ExportButton" Grid.Column="1" Style="{StaticResource Ghost}" VerticalAlignment="Center">' + sLineBreak +
    '        <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '          <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '          <TextBlock Text="Export to CSV" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Button>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid Grid.Row="1" ColumnSpacing="16">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="0.8*" />' + sLineBreak +
    '        <ColumnDefinition Width="1.6*" />' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '      <StackPanel Spacing="16">' + sLineBreak +
    '        <Border x:Name="InvoicedCard" Grid.Column="0" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="8">' + sLineBreak +
    '            <Border Style="{StaticResource Disc}" HorizontalAlignment="Left"><FontIcon Style="{StaticResource DiscIcon}" Glyph="" /></Border>' + sLineBreak +
    '            <TextBlock Style="{StaticResource Label}" Text="Invoiced this month" />' + sLineBreak +
    '            <TextBlock x:Name="InvoicedValue" Style="{StaticResource Value}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <Border x:Name="OpenCard" Grid.Column="0" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="8">' + sLineBreak +
    '            <Border Style="{StaticResource Disc}" HorizontalAlignment="Left"><FontIcon Style="{StaticResource DiscIcon}" Glyph="" /></Border>' + sLineBreak +
    '            <TextBlock Style="{StaticResource Label}" Text="Open, incl. overdue" />' + sLineBreak +
    '            <TextBlock x:Name="OpenValue" Style="{StaticResource Value}" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <Border x:Name="MonthsCard" Grid.Column="1" Style="{StaticResource Glass}">' + sLineBreak +
    '        <Grid RowSpacing="12">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="*" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock Style="{StaticResource CardTitle}" Text="Revenue by month" />' + sLineBreak +
    '              <TextBlock x:Name="MonthsHint" Style="{StaticResource Caption}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <Border Style="{StaticResource Pill}" Background="{StaticResource GoodSoftBrush}" HorizontalAlignment="Right" VerticalAlignment="Top" Padding="10,4">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="11" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                <TextBlock x:Name="GrowthText" Style="{StaticResource PillText}" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Grid Grid.Row="1" Height="196" ColumnSpacing="10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel Grid.Column="0" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="MVal0" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="MBar0" Width="46" Height="60" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="MDay0" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="1" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="MVal1" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="MBar1" Width="46" Height="76" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="MDay1" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="2" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="MVal2" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="MBar2" Width="46" Height="92" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="MDay2" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="3" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="MVal3" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="MBar3" Width="46" Height="108" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="MDay3" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="4" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="MVal4" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="MBar4" Width="46" Height="124" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="MDay4" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="5" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="MVal5" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="MBar5" Width="46" Height="140" CornerRadius="10,10,5,5" Background="{StaticResource HotBarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="MDay5" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '      <Border x:Name="PayersCard" Grid.Column="2" Style="{StaticResource Glass}">' + sLineBreak +
    '        <StackPanel Spacing="10">' + sLineBreak +
    '          <TextBlock Style="{StaticResource CardTitle}" Text="Who pays" />' + sLineBreak +
    '          <TextBlock Style="{StaticResource Caption}" Text="This month, by payer" />' + sLineBreak +
    '          <ItemsControl x:Name="PayerList">' + sLineBreak +
    '            <ItemsControl.ItemTemplate>' + sLineBreak +
    '              <DataTemplate>' + sLineBreak +
    '                <StackPanel Spacing="6" Padding="0,7">' + sLineBreak +
    '                  <Grid>' + sLineBreak +
    '                    <TextBlock Text="{Binding Name}" Foreground="{StaticResource InkE6}" />' + sLineBreak +
    '                    <TextBlock Text="{Binding ValueText}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" HorizontalAlignment="Right" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <ProgressBar Value="{Binding Share}" Maximum="100" Foreground="{StaticResource Accent}" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </DataTemplate>' + sLineBreak +
    '            </ItemsControl.ItemTemplate>' + sLineBreak +
    '          </ItemsControl>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Border x:Name="ListCard" Grid.Row="2" Style="{StaticResource Glass}" Padding="14,14,14,8">' + sLineBreak +
    '      <Grid RowSpacing="8">' + sLineBreak +
    '        <Grid.RowDefinitions>' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="*" />' + sLineBreak +
    '        </Grid.RowDefinitions>' + sLineBreak +
    '        <Grid Padding="6,0">' + sLineBreak +
    '          <TextBlock Style="{StaticResource CardTitle}" Text="Invoices" VerticalAlignment="Center" />' + sLineBreak +
    '          <StackPanel Orientation="Horizontal" Spacing="8" HorizontalAlignment="Right">' + sLineBreak +
    '            <ToggleButton x:Name="Filter0" Style="{StaticResource Chip}" Tag="all" Content="All" />' + sLineBreak +
    '            <ToggleButton x:Name="Filter1" Style="{StaticResource Chip}" Tag="pending" Content="Pending" />' + sLineBreak +
    '            <ToggleButton x:Name="Filter2" Style="{StaticResource Chip}" Tag="overdue" Content="Overdue" />' + sLineBreak +
    '            <ToggleButton x:Name="Filter3" Style="{StaticResource Chip}" Tag="paid" Content="Paid" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '        <Grid Grid.Row="1" Padding="18,4,18,0" ColumnSpacing="14">' + sLineBreak +
    '          <Grid.ColumnDefinitions>' + sLineBreak +
    '            <ColumnDefinition Width="1.8*" />' + sLineBreak +
    '            <ColumnDefinition Width="1.7*" />' + sLineBreak +
    '            <ColumnDefinition Width="1.3*" />' + sLineBreak +
    '            <ColumnDefinition Width="*" />' + sLineBreak +
    '            <ColumnDefinition Width="0.8*" />' + sLineBreak +
    '            <ColumnDefinition Width="100" />' + sLineBreak +
    '          </Grid.ColumnDefinitions>' + sLineBreak +
    '          <TextBlock Style="{StaticResource Caption}" Text="PATIENT" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="1" Style="{StaticResource Caption}" Text="TREATMENT" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="2" Style="{StaticResource Caption}" Text="PAYER" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="3" Style="{StaticResource Caption}" Text="DATE" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="4" Style="{StaticResource Caption}" Text="AMOUNT" CharacterSpacing="80" HorizontalAlignment="Right" />' + sLineBreak +
    '          <TextBlock Grid.Column="5" Style="{StaticResource Caption}" Text="STATUS" CharacterSpacing="80" />' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '        <ListView x:Name="InvoiceList" Grid.Row="2" SelectionMode="None" IsItemClickEnabled="True" AutomationProperties.Name="Invoices">' + sLineBreak +
    '          <ListView.ItemTemplate>' + sLineBreak +
    '            <DataTemplate>' + sLineBreak +
    '              <Grid ColumnSpacing="14" Padding="4,9">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="1.8*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1.7*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1.3*" />' + sLineBreak +
    '                  <ColumnDefinition Width="*" />' + sLineBreak +
    '                  <ColumnDefinition Width="0.8*" />' + sLineBreak +
    '                  <ColumnDefinition Width="100" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                  <TextBlock Text="{Binding PatientName}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                  <TextBlock Text="{Binding NumberText}" FontSize="12" Foreground="{StaticResource Ink73}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <TextBlock Grid.Column="1" Text="{Binding What}" VerticalAlignment="Center" Foreground="{StaticResource InkCC}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                <TextBlock Grid.Column="2" Text="{Binding Payer}" VerticalAlignment="Center" Foreground="{StaticResource InkCC}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                <TextBlock Grid.Column="3" Text="{Binding DateText}" VerticalAlignment="Center" Foreground="{StaticResource InkA6}" />' + sLineBreak +
    '                <TextBlock Grid.Column="4" Text="{Binding AmountText}" VerticalAlignment="Center" HorizontalAlignment="Right" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '                <Grid Grid.Column="5" VerticalAlignment="Center">' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" HorizontalAlignment="Left" Background="{StaticResource GoodSoftBrush}" Visibility="{Binding IsPaid, Converter={StaticResource BoolToVisibility' +
    '}}">' + sLineBreak +
    '                    <TextBlock Text="{Binding StatusText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" HorizontalAlignment="Left" Background="{StaticResource WarnSoftBrush}" Visibility="{Binding IsPending, Converter={StaticResource BoolToVisibil' +
    'ity}}">' + sLineBreak +
    '                    <TextBlock Text="{Binding StatusText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource WarnBrush}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" HorizontalAlignment="Left" Background="{StaticResource AccentSoft}" Visibility="{Binding IsOverdue, Converter={StaticResource BoolToVisibility' +
    '}}">' + sLineBreak +
    '                    <TextBlock Text="{Binding StatusText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </DataTemplate>' + sLineBreak +
    '          </ListView.ItemTemplate>' + sLineBreak +
    '        </ListView>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:SummaryText:TWinUITextBlock;F:ExportButton:TWinUIButton;F:InvoicedCard:TWinUIBorder;F:InvoicedValue:TWinUITextBlock;F:OpenCard:TWinUIBorder;F:OpenValue:TWinUITextBlock;F:MonthsCa' +
    'rd:TWinUIBorder;F:MonthsHint:TWinUITextBlock;F:GrowthText:TWinUITextBlock;F:MVal0:TWinUITextBlock;F:MBar0:TWinUIBorder;F:MDay0:TWinUITextBlock;F:MVal1:TWinUITextBlock;F:MBar1:TWinUIBorder;F:MDay1:TWin' +
    'UITextBlock;F:MVal2:TWinUITextBlock;F:MBar2:TWinUIBorder;F:MDay2:TWinUITextBlock;F:MVal3:TWinUITextBlock;F:MBar3:TWinUIBorder;F:MDay3:TWinUITextBlock;F:MVal4:TWinUITextBlock;F:MBar4:TWinUIBorder;F:MDa' +
    'y4:TWinUITextBlock;F:MVal5:TWinUITextBlock;F:MBar5:TWinUIBorder;F:MDay5:TWinUITextBlock;F:PayersCard:TWinUIBorder;F:PayerList:TWinUIItemsControl;F:ListCard:TWinUIBorder;F:Filter0:TWinUIToggleButton;F:' +
    'Filter1:TWinUIToggleButton;F:Filter2:TWinUIToggleButton;F:Filter3:TWinUIToggleButton;F:InvoiceList:TWinUIListView;E:ExportButton.Click=ExportClick;E:Filter0.Click=FilterClick;E:Filter1.Click=FilterCli' +
    'ck;E:Filter2.Click=FilterClick;E:Filter3.Click=FilterClick;E:InvoiceList.ItemClick=InvoiceClick';
  {$ENDIF}

constructor TBillingPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'BillingPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TBillingPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  SummaryText := FindElement<TWinUITextBlock>('SummaryText');
  ExportButton := FindElement<TWinUIButton>('ExportButton');
  InvoicedCard := FindElement<TWinUIBorder>('InvoicedCard');
  InvoicedValue := FindElement<TWinUITextBlock>('InvoicedValue');
  OpenCard := FindElement<TWinUIBorder>('OpenCard');
  OpenValue := FindElement<TWinUITextBlock>('OpenValue');
  MonthsCard := FindElement<TWinUIBorder>('MonthsCard');
  MonthsHint := FindElement<TWinUITextBlock>('MonthsHint');
  GrowthText := FindElement<TWinUITextBlock>('GrowthText');
  MVal0 := FindElement<TWinUITextBlock>('MVal0');
  MBar0 := FindElement<TWinUIBorder>('MBar0');
  MDay0 := FindElement<TWinUITextBlock>('MDay0');
  MVal1 := FindElement<TWinUITextBlock>('MVal1');
  MBar1 := FindElement<TWinUIBorder>('MBar1');
  MDay1 := FindElement<TWinUITextBlock>('MDay1');
  MVal2 := FindElement<TWinUITextBlock>('MVal2');
  MBar2 := FindElement<TWinUIBorder>('MBar2');
  MDay2 := FindElement<TWinUITextBlock>('MDay2');
  MVal3 := FindElement<TWinUITextBlock>('MVal3');
  MBar3 := FindElement<TWinUIBorder>('MBar3');
  MDay3 := FindElement<TWinUITextBlock>('MDay3');
  MVal4 := FindElement<TWinUITextBlock>('MVal4');
  MBar4 := FindElement<TWinUIBorder>('MBar4');
  MDay4 := FindElement<TWinUITextBlock>('MDay4');
  MVal5 := FindElement<TWinUITextBlock>('MVal5');
  MBar5 := FindElement<TWinUIBorder>('MBar5');
  MDay5 := FindElement<TWinUITextBlock>('MDay5');
  PayersCard := FindElement<TWinUIBorder>('PayersCard');
  PayerList := FindElement<TWinUIItemsControl>('PayerList');
  ListCard := FindElement<TWinUIBorder>('ListCard');
  Filter0 := FindElement<TWinUIToggleButton>('Filter0');
  Filter1 := FindElement<TWinUIToggleButton>('Filter1');
  Filter2 := FindElement<TWinUIToggleButton>('Filter2');
  Filter3 := FindElement<TWinUIToggleButton>('Filter3');
  InvoiceList := FindElement<TWinUIListView>('InvoiceList');
  // Event wiring
  // BillingPage.xaml(227): Click="ExportClick"
  ExportButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ExportClick'));
  // BillingPage.xaml(343): Click="FilterClick"
  Filter0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // BillingPage.xaml(344): Click="FilterClick"
  Filter1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // BillingPage.xaml(345): Click="FilterClick"
  Filter2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // BillingPage.xaml(346): Click="FilterClick"
  Filter3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // BillingPage.xaml(365): ItemClick="InvoiceClick"
  InvoiceList.OnItemClick := TWinUIItemClickEventHandler(PublishedMethod('InvoiceClick'));
end;

{$IFDEF DEBUG}
// Hot reload: BillingPage.xaml edited in the IDE while the app runs
procedure TBillingPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
