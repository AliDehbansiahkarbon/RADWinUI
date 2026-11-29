unit AuthorizationsPage.Xaml;

{
  TAuthorizationsPageBase: base class of the page TAuthorizationsPage, generated from AuthorizationsPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change AuthorizationsPage.xaml or the published handlers of TAuthorizationsPage
  in AuthorizationsPage.pas; the build regenerates this unit.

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
  TAuthorizationsPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;               // AuthorizationsPage.xaml(218) <Grid>
    SummaryText: TWinUITextBlock;     // AuthorizationsPage.xaml(225) <TextBlock>
    RenewAllButton: TWinUIButton;     // AuthorizationsPage.xaml(227) <Button>
    RenewAllText: TWinUITextBlock;    // AuthorizationsPage.xaml(230) <TextBlock>
    WeeksCard: TWinUIBorder;          // AuthorizationsPage.xaml(240) <Border>
    WeeksTitle: TWinUITextBlock;      // AuthorizationsPage.xaml(248) <TextBlock>
    SoonText: TWinUITextBlock;        // AuthorizationsPage.xaml(252) <TextBlock>
    WVal0: TWinUITextBlock;           // AuthorizationsPage.xaml(260) <TextBlock>
    WBar0: TWinUIBorder;              // AuthorizationsPage.xaml(261) <Border>
    WDay0: TWinUITextBlock;           // AuthorizationsPage.xaml(262) <TextBlock>
    WVal1: TWinUITextBlock;           // AuthorizationsPage.xaml(265) <TextBlock>
    WBar1: TWinUIBorder;              // AuthorizationsPage.xaml(266) <Border>
    WDay1: TWinUITextBlock;           // AuthorizationsPage.xaml(267) <TextBlock>
    WVal2: TWinUITextBlock;           // AuthorizationsPage.xaml(270) <TextBlock>
    WBar2: TWinUIBorder;              // AuthorizationsPage.xaml(271) <Border>
    WDay2: TWinUITextBlock;           // AuthorizationsPage.xaml(272) <TextBlock>
    WVal3: TWinUITextBlock;           // AuthorizationsPage.xaml(275) <TextBlock>
    WBar3: TWinUIBorder;              // AuthorizationsPage.xaml(276) <Border>
    WDay3: TWinUITextBlock;           // AuthorizationsPage.xaml(277) <TextBlock>
    WVal4: TWinUITextBlock;           // AuthorizationsPage.xaml(280) <TextBlock>
    WBar4: TWinUIBorder;              // AuthorizationsPage.xaml(281) <Border>
    WDay4: TWinUITextBlock;           // AuthorizationsPage.xaml(282) <TextBlock>
    WVal5: TWinUITextBlock;           // AuthorizationsPage.xaml(285) <TextBlock>
    WBar5: TWinUIBorder;              // AuthorizationsPage.xaml(286) <Border>
    WDay5: TWinUITextBlock;           // AuthorizationsPage.xaml(287) <TextBlock>
    RenewedCard: TWinUIBorder;        // AuthorizationsPage.xaml(292) <Border>
    Ring: TWinUICanvas;               // AuthorizationsPage.xaml(300) <Canvas>
    RingTrack: TWinUIPolyline;        // AuthorizationsPage.xaml(301) <Polyline>
    RingArc: TWinUIPolyline;          // AuthorizationsPage.xaml(302) <Polyline>
    RenewedPercent: TWinUITextBlock;  // AuthorizationsPage.xaml(305) <TextBlock>
    RenewedText: TWinUITextBlock;     // AuthorizationsPage.xaml(306) <TextBlock>
    ListCard: TWinUIBorder;           // AuthorizationsPage.xaml(313) <Border>
    Filter0: TWinUIToggleButton;      // AuthorizationsPage.xaml(323) <ToggleButton>
    Filter1: TWinUIToggleButton;      // AuthorizationsPage.xaml(324) <ToggleButton>
    Filter2: TWinUIToggleButton;      // AuthorizationsPage.xaml(325) <ToggleButton>
    Filter3: TWinUIToggleButton;      // AuthorizationsPage.xaml(326) <ToggleButton>
    AuthList: TWinUIListView;         // AuthorizationsPage.xaml(343) <ListView>
    EmptyText: TWinUITextBlock;       // AuthorizationsPage.xaml(390) <TextBlock>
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
  // AuthorizationsPage.xaml(1): the page; event attributes became the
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
    '        <TextBlock Style="{StaticResource PageTitle}" Text="Authorizations" />' + sLineBreak +
    '        <TextBlock x:Name="SummaryText" Style="{StaticResource Label}" FontSize="14" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <Button x:Name="RenewAllButton" Grid.Column="1" Style="{StaticResource Primary}" VerticalAlignment="Center">' + sLineBreak +
    '        <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '          <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '          <TextBlock x:Name="RenewAllText" Text="Request all renewals" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Button>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid Grid.Row="1" ColumnSpacing="16">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="2*" />' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '      <Border x:Name="WeeksCard" Style="{StaticResource Glass}">' + sLineBreak +
    '        <Grid RowSpacing="12">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="*" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <StackPanel>' + sLineBreak +
    '              <TextBlock x:Name="WeeksTitle" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '              <TextBlock Style="{StaticResource Caption}" Text="Still to request, by the week they end" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <Border Style="{StaticResource Pill}" Background="{StaticResource AccentSoft}" HorizontalAlignment="Right" VerticalAlignment="Top" Padding="10,4">' + sLineBreak +
    '              <TextBlock x:Name="SoonText" Style="{StaticResource PillText}" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Grid Grid.Row="1" Height="200" ColumnSpacing="10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel Grid.Column="0" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="WVal0" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="WBar0" Width="44" Height="50" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="WDay0" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="1" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="WVal1" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="WBar1" Width="44" Height="68" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="WDay1" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="2" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="WVal2" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="WBar2" Width="44" Height="86" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="WDay2" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="3" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="WVal3" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="WBar3" Width="44" Height="104" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="WDay3" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="4" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="WVal4" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="WBar4" Width="44" Height="122" CornerRadius="10,10,5,5" Background="{StaticResource BarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="WDay4" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <StackPanel Grid.Column="5" VerticalAlignment="Bottom" Spacing="6">' + sLineBreak +
    '                <TextBlock x:Name="WVal5" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <Border x:Name="WBar5" Width="44" Height="140" CornerRadius="10,10,5,5" Background="{StaticResource HotBarBrush}" HorizontalAlignment="Center" />' + sLineBreak +
    '                <TextBlock x:Name="WDay5" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '      <Border x:Name="RenewedCard" Grid.Column="1" Style="{StaticResource Glass}">' + sLineBreak +
    '        <Grid RowSpacing="10">' + sLineBreak +
    '          <Grid.RowDefinitions>' + sLineBreak +
    '            <RowDefinition Height="Auto" />' + sLineBreak +
    '            <RowDefinition Height="*" />' + sLineBreak +
    '          </Grid.RowDefinitions>' + sLineBreak +
    '          <TextBlock Style="{StaticResource CardTitle}" Text="Renewed" />' + sLineBreak +
    '          <Grid Grid.Row="1" Width="176" Height="176" HorizontalAlignment="Center" VerticalAlignment="Center">' + sLineBreak +
    '            <Canvas x:Name="Ring" Width="176" Height="176">' + sLineBreak +
    '              <Polyline x:Name="RingTrack" Stroke="{StaticResource Ink1A}" StrokeThickness="16" />' + sLineBreak +
    '              <Polyline x:Name="RingArc" Stroke="{StaticResource RingBrush}" StrokeThickness="16" StrokeStartLineCap="Round" StrokeEndLineCap="Round" StrokeLineJoin="Round" />' + sLineBreak +
    '            </Canvas>' + sLineBreak +
    '            <StackPanel HorizontalAlignment="Center" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock x:Name="RenewedPercent" FontSize="38" FontWeight="SemiBold" HorizontalAlignment="Center" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '              <TextBlock x:Name="RenewedText" Style="{StaticResource Caption}" HorizontalAlignment="Center" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Grid>' + sLineBreak +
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
    '          <TextBlock Style="{StaticResource CardTitle}" Text="Authorizations" VerticalAlignment="Center" />' + sLineBreak +
    '          <StackPanel Orientation="Horizontal" Spacing="8" HorizontalAlignment="Right">' + sLineBreak +
    '        <ToggleButton x:Name="Filter0" Style="{StaticResource Chip}" Tag="expiring" Content="To renew" />' + sLineBreak +
    '        <ToggleButton x:Name="Filter1" Style="{StaticResource Chip}" Tag="sent" Content="Renewal sent" />' + sLineBreak +
    '        <ToggleButton x:Name="Filter2" Style="{StaticResource Chip}" Tag="renewed" Content="Renewed" />' + sLineBreak +
    '        <ToggleButton x:Name="Filter3" Style="{StaticResource Chip}" Tag="all" Content="All" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '        <Grid Grid.Row="1" Padding="18,4,18,0" ColumnSpacing="14">' + sLineBreak +
    '          <Grid.ColumnDefinitions>' + sLineBreak +
    '            <ColumnDefinition Width="2*" />' + sLineBreak +
    '            <ColumnDefinition Width="1.3*" />' + sLineBreak +
    '            <ColumnDefinition Width="1.6*" />' + sLineBreak +
    '            <ColumnDefinition Width="1.3*" />' + sLineBreak +
    '            <ColumnDefinition Width="120" />' + sLineBreak +
    '          </Grid.ColumnDefinitions>' + sLineBreak +
    '          <TextBlock Style="{StaticResource Caption}" Text="PATIENT" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="1" Style="{StaticResource Caption}" Text="INSURER" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="2" Style="{StaticResource Caption}" Text="SESSIONS USED" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="3" Style="{StaticResource Caption}" Text="ENDS" CharacterSpacing="80" />' + sLineBreak +
    '          <TextBlock Grid.Column="4" Style="{StaticResource Caption}" Text="STATUS" CharacterSpacing="80" />' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '        <ListView x:Name="AuthList" Grid.Row="2" SelectionMode="None" IsItemClickEnabled="True" AutomationProperties.Name="Authorizations">' + sLineBreak +
    '          <ListView.ItemTemplate>' + sLineBreak +
    '            <DataTemplate>' + sLineBreak +
    '              <Grid ColumnSpacing="14" Padding="4,10">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="2*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1.3*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1.6*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1.3*" />' + sLineBreak +
    '                  <ColumnDefinition Width="120" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="12">' + sLineBreak +
    '                  <Border Width="34" Height="34" CornerRadius="17" Background="{StaticResource Ink1A}">' + sLineBreak +
    '                    <TextBlock Text="{Binding Initials}" FontSize="12" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                    <TextBlock Text="{Binding PatientName}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '                    <TextBlock Text="{Binding Code}" FontSize="12" Foreground="{StaticResource Ink73}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <TextBlock Grid.Column="1" Text="{Binding Insurer}" VerticalAlignment="Center" Foreground="{StaticResource InkCC}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                <StackPanel Grid.Column="2" VerticalAlignment="Center" Spacing="5">' + sLineBreak +
    '                  <TextBlock Text="{Binding UsageText}" FontSize="12" Foreground="{StaticResource InkA6}" />' + sLineBreak +
    '                  <ProgressBar Value="{Binding Usage}" Maximum="100" Foreground="{StaticResource Accent}" Background="{StaticResource Ink14}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <StackPanel Grid.Column="3" VerticalAlignment="Center">' + sLineBreak +
    '                  <TextBlock Text="{Binding ExpiresText}" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '                  <TextBlock Text="{Binding DaysText}" FontSize="12" Foreground="{StaticResource Ink80}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <Grid Grid.Column="4" VerticalAlignment="Center">' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" HorizontalAlignment="Left" Background="{StaticResource AccentSoft}" Visibility="{Binding IsUrgent, Converter={StaticResource BoolToVisibility}' +
    '}">' + sLineBreak +
    '                    <TextBlock Text="{Binding StateText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" HorizontalAlignment="Left" Background="{StaticResource InfoSoftBrush}" Visibility="{Binding IsSent, Converter={StaticResource BoolToVisibility' +
    '}}">' + sLineBreak +
    '                    <TextBlock Text="{Binding StateText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource InfoBrush}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" HorizontalAlignment="Left" Background="{StaticResource GoodSoftBrush}" Visibility="{Binding IsRenewed, Converter={StaticResource BoolToVisibil' +
    'ity}}">' + sLineBreak +
    '                    <TextBlock Text="{Binding StateText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" HorizontalAlignment="Left" Background="{StaticResource Ink14}" Visibility="{Binding IsOpen, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                    <TextBlock Text="{Binding StateText}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource InkA6}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </DataTemplate>' + sLineBreak +
    '          </ListView.ItemTemplate>' + sLineBreak +
    '        </ListView>' + sLineBreak +
    '        <TextBlock x:Name="EmptyText" Grid.Row="2" Style="{StaticResource Label}" Margin="18,8" Text="Nothing here right now." Visibility="Collapsed" />' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:SummaryText:TWinUITextBlock;F:RenewAllButton:TWinUIButton;F:RenewAllText:TWinUITextBlock;F:WeeksCard:TWinUIBorder;F:WeeksTitle:TWinUITextBlock;F:SoonText:TWinUITextBlock;F:WVal0:' +
    'TWinUITextBlock;F:WBar0:TWinUIBorder;F:WDay0:TWinUITextBlock;F:WVal1:TWinUITextBlock;F:WBar1:TWinUIBorder;F:WDay1:TWinUITextBlock;F:WVal2:TWinUITextBlock;F:WBar2:TWinUIBorder;F:WDay2:TWinUITextBlock;F' +
    ':WVal3:TWinUITextBlock;F:WBar3:TWinUIBorder;F:WDay3:TWinUITextBlock;F:WVal4:TWinUITextBlock;F:WBar4:TWinUIBorder;F:WDay4:TWinUITextBlock;F:WVal5:TWinUITextBlock;F:WBar5:TWinUIBorder;F:WDay5:TWinUIText' +
    'Block;F:RenewedCard:TWinUIBorder;F:Ring:TWinUICanvas;F:RingTrack:TWinUIPolyline;F:RingArc:TWinUIPolyline;F:RenewedPercent:TWinUITextBlock;F:RenewedText:TWinUITextBlock;F:ListCard:TWinUIBorder;F:Filter' +
    '0:TWinUIToggleButton;F:Filter1:TWinUIToggleButton;F:Filter2:TWinUIToggleButton;F:Filter3:TWinUIToggleButton;F:AuthList:TWinUIListView;F:EmptyText:TWinUITextBlock;E:AuthList.ItemClick=AuthClick;E:Filte' +
    'r0.Click=FilterClick;E:Filter1.Click=FilterClick;E:Filter2.Click=FilterClick;E:Filter3.Click=FilterClick;E:RenewAllButton.Click=RenewAllClick';
  {$ENDIF}

constructor TAuthorizationsPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'AuthorizationsPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TAuthorizationsPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  SummaryText := FindElement<TWinUITextBlock>('SummaryText');
  RenewAllButton := FindElement<TWinUIButton>('RenewAllButton');
  RenewAllText := FindElement<TWinUITextBlock>('RenewAllText');
  WeeksCard := FindElement<TWinUIBorder>('WeeksCard');
  WeeksTitle := FindElement<TWinUITextBlock>('WeeksTitle');
  SoonText := FindElement<TWinUITextBlock>('SoonText');
  WVal0 := FindElement<TWinUITextBlock>('WVal0');
  WBar0 := FindElement<TWinUIBorder>('WBar0');
  WDay0 := FindElement<TWinUITextBlock>('WDay0');
  WVal1 := FindElement<TWinUITextBlock>('WVal1');
  WBar1 := FindElement<TWinUIBorder>('WBar1');
  WDay1 := FindElement<TWinUITextBlock>('WDay1');
  WVal2 := FindElement<TWinUITextBlock>('WVal2');
  WBar2 := FindElement<TWinUIBorder>('WBar2');
  WDay2 := FindElement<TWinUITextBlock>('WDay2');
  WVal3 := FindElement<TWinUITextBlock>('WVal3');
  WBar3 := FindElement<TWinUIBorder>('WBar3');
  WDay3 := FindElement<TWinUITextBlock>('WDay3');
  WVal4 := FindElement<TWinUITextBlock>('WVal4');
  WBar4 := FindElement<TWinUIBorder>('WBar4');
  WDay4 := FindElement<TWinUITextBlock>('WDay4');
  WVal5 := FindElement<TWinUITextBlock>('WVal5');
  WBar5 := FindElement<TWinUIBorder>('WBar5');
  WDay5 := FindElement<TWinUITextBlock>('WDay5');
  RenewedCard := FindElement<TWinUIBorder>('RenewedCard');
  Ring := FindElement<TWinUICanvas>('Ring');
  RingTrack := FindElement<TWinUIPolyline>('RingTrack');
  RingArc := FindElement<TWinUIPolyline>('RingArc');
  RenewedPercent := FindElement<TWinUITextBlock>('RenewedPercent');
  RenewedText := FindElement<TWinUITextBlock>('RenewedText');
  ListCard := FindElement<TWinUIBorder>('ListCard');
  Filter0 := FindElement<TWinUIToggleButton>('Filter0');
  Filter1 := FindElement<TWinUIToggleButton>('Filter1');
  Filter2 := FindElement<TWinUIToggleButton>('Filter2');
  Filter3 := FindElement<TWinUIToggleButton>('Filter3');
  AuthList := FindElement<TWinUIListView>('AuthList');
  EmptyText := FindElement<TWinUITextBlock>('EmptyText');
  // Event wiring
  // AuthorizationsPage.xaml(227): Click="RenewAllClick"
  RenewAllButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('RenewAllClick'));
  // AuthorizationsPage.xaml(323): Click="FilterClick"
  Filter0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // AuthorizationsPage.xaml(324): Click="FilterClick"
  Filter1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // AuthorizationsPage.xaml(325): Click="FilterClick"
  Filter2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // AuthorizationsPage.xaml(326): Click="FilterClick"
  Filter3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FilterClick'));
  // AuthorizationsPage.xaml(343): ItemClick="AuthClick"
  AuthList.OnItemClick := TWinUIItemClickEventHandler(PublishedMethod('AuthClick'));
end;

{$IFDEF DEBUG}
// Hot reload: AuthorizationsPage.xaml edited in the IDE while the app runs
procedure TAuthorizationsPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
