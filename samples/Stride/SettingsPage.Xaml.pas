unit SettingsPage.Xaml;

{
  TSettingsPageBase: base class of the page TSettingsPage, generated from SettingsPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change SettingsPage.xaml or the published handlers of TSettingsPage
  in SettingsPage.pas; the build regenerates this unit.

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
  TSettingsPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIStackPanel;           // SettingsPage.xaml(219) <StackPanel>
    LookCard: TWinUIBorder;             // SettingsPage.xaml(224) <Border>
    ThemeBox: TWinUIComboBox;           // SettingsPage.xaml(235) <ComboBox>
    Scene0: TWinUIButton;               // SettingsPage.xaml(250) <Button>
    SceneMark0: TWinUIBorder;           // SettingsPage.xaml(263) <Border>
    Scene1: TWinUIButton;               // SettingsPage.xaml(270) <Button>
    SceneMark1: TWinUIBorder;           // SettingsPage.xaml(283) <Border>
    Scene2: TWinUIButton;               // SettingsPage.xaml(290) <Button>
    SceneMark2: TWinUIBorder;           // SettingsPage.xaml(303) <Border>
    Scene3: TWinUIButton;               // SettingsPage.xaml(310) <Button>
    SceneMark3: TWinUIBorder;           // SettingsPage.xaml(323) <Border>
    Scene4: TWinUIButton;               // SettingsPage.xaml(330) <Button>
    SceneMark4: TWinUIBorder;           // SettingsPage.xaml(343) <Border>
    GlassSlider: TWinUISlider;          // SettingsPage.xaml(361) <Slider>
    GlassValue: TWinUITextBlock;        // SettingsPage.xaml(362) <TextBlock>
    AppCard: TWinUIBorder;              // SettingsPage.xaml(373) <Border>
    DesktopSwitch: TWinUIToggleSwitch;  // SettingsPage.xaml(385) <ToggleSwitch>
    MotionSwitch: TWinUIToggleSwitch;   // SettingsPage.xaml(397) <ToggleSwitch>
    LiveSwitch: TWinUIToggleSwitch;     // SettingsPage.xaml(409) <ToggleSwitch>
    ResetButton: TWinUIButton;          // SettingsPage.xaml(417) <Button>
    ClinicCard: TWinUIBorder;           // SettingsPage.xaml(422) <Border>
    RoomsText: TWinUITextBlock;         // SettingsPage.xaml(453) <TextBlock>
    InsurersText: TWinUITextBlock;      // SettingsPage.xaml(459) <TextBlock>
    TeamList: TWinUIItemsControl;       // SettingsPage.xaml(470) <ItemsControl>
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
  // SettingsPage.xaml(1): the page; event attributes became the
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
    '  <ScrollViewer VerticalScrollBarVisibility="Auto">' + sLineBreak +
    '    <Grid RowSpacing="16" Padding="0,2,0,8">' + sLineBreak +
    '      <Grid.RowDefinitions>' + sLineBreak +
    '        <RowDefinition Height="Auto" />' + sLineBreak +
    '        <RowDefinition Height="Auto" />' + sLineBreak +
    '        <RowDefinition Height="Auto" />' + sLineBreak +
    '      </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '      <StackPanel x:Name="Header" Spacing="2">' + sLineBreak +
    '        <TextBlock Style="{StaticResource PageTitle}" Text="Settings" />' + sLineBreak +
    '        <TextBlock Style="{StaticResource Label}" FontSize="14" Text="Look and feel, the front desk and your clinic" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '' + sLineBreak +
    '      <Border x:Name="LookCard" Grid.Row="1" Style="{StaticResource Glass}">' + sLineBreak +
    '        <StackPanel Spacing="14">' + sLineBreak +
    '          <Grid ColumnSpacing="16">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Style="{StaticResource CardTitle}" Text="Theme" />' + sLineBreak +
    '              <TextBlock Style="{StaticResource Caption}" Text="Light or dark glass, or the same as Windows" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ComboBox x:Name="ThemeBox" Grid.Column="1" Width="200" VerticalAlignment="Center" AutomationProperties.Name="Theme">' + sLineBreak +
    '              <ComboBoxItem Content="System default" />' + sLineBreak +
    '              <ComboBoxItem Content="Dark" />' + sLineBreak +
    '              <ComboBoxItem Content="Light" />' + sLineBreak +
    '            </ComboBox>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Rectangle Height="1" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '          <StackPanel>' + sLineBreak +
    '            <TextBlock Style="{StaticResource CardTitle}" Text="Accent colour" />' + sLineBreak +
    '            <TextBlock Style="{StaticResource Caption}" Text="The colour of the highlights and of the light behind the glass" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <Grid ColumnSpacing="14">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Button x:Name="Scene0" Grid.Column="0" Tag="0" Style="{StaticResource Ghost}" Padding="10" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" AutomationProperties.Name="Wi' +
    'ndows accent">' + sLineBreak +
    '              <StackPanel Spacing="10">' + sLineBreak +
    '                <Grid Height="86" CornerRadius="12">' + sLineBreak +
    '                  <Rectangle>' + sLineBreak +
    '                    <Rectangle.Fill>' + sLineBreak +
    '                      <LinearGradientBrush StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '                        <GradientStop Color="{ThemeResource SystemAccentColorDark2}" Offset="0" />' + sLineBreak +
    '                        <GradientStop Color="{ThemeResource SystemAccentColor}" Offset="0.62" />' + sLineBreak +
    '                        <GradientStop Color="{ThemeResource SystemAccentColorLight2}" Offset="1" />' + sLineBreak +
    '                      </LinearGradientBrush>' + sLineBreak +
    '                    </Rectangle.Fill>' + sLineBreak +
    '                  </Rectangle>' + sLineBreak +
    '                  <Border Margin="12" Height="26" VerticalAlignment="Bottom" CornerRadius="8" Background="#33FFFFFF" BorderBrush="#40FFFFFF" BorderThickness="1" />' + sLineBreak +
    '                  <Border x:Name="SceneMark0" Width="26" Height="26" CornerRadius="13" Background="#F2FFFFFF" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="8" Visibility="Collapsed">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="12" Foreground="#E6101018" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <TextBlock Text="Windows accent" HorizontalAlignment="Center" FontWeight="SemiBold" Foreground="{StaticResource InkE6}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '            <Button x:Name="Scene1" Grid.Column="1" Tag="1" Style="{StaticResource Ghost}" Padding="10" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" AutomationProperties.Name="Co' +
    'ral scene">' + sLineBreak +
    '              <StackPanel Spacing="10">' + sLineBreak +
    '                <Grid Height="86" CornerRadius="12">' + sLineBreak +
    '                  <Rectangle>' + sLineBreak +
    '                    <Rectangle.Fill>' + sLineBreak +
    '                      <LinearGradientBrush StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '                        <GradientStop Color="#2A3A6E" Offset="0" />' + sLineBreak +
    '                        <GradientStop Color="#F0443A" Offset="0.62" />' + sLineBreak +
    '                        <GradientStop Color="#FF8A78" Offset="1" />' + sLineBreak +
    '                      </LinearGradientBrush>' + sLineBreak +
    '                    </Rectangle.Fill>' + sLineBreak +
    '                  </Rectangle>' + sLineBreak +
    '                  <Border Margin="12" Height="26" VerticalAlignment="Bottom" CornerRadius="8" Background="#33FFFFFF" BorderBrush="#40FFFFFF" BorderThickness="1" />' + sLineBreak +
    '                  <Border x:Name="SceneMark1" Width="26" Height="26" CornerRadius="13" Background="#F2FFFFFF" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="8" Visibility="Collapsed">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="12" Foreground="#E6101018" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <TextBlock Text="Coral" HorizontalAlignment="Center" FontWeight="SemiBold" Foreground="{StaticResource InkE6}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '            <Button x:Name="Scene2" Grid.Column="2" Tag="2" Style="{StaticResource Ghost}" Padding="10" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" AutomationProperties.Name="La' +
    'goon scene">' + sLineBreak +
    '              <StackPanel Spacing="10">' + sLineBreak +
    '                <Grid Height="86" CornerRadius="12">' + sLineBreak +
    '                  <Rectangle>' + sLineBreak +
    '                    <Rectangle.Fill>' + sLineBreak +
    '                      <LinearGradientBrush StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '                        <GradientStop Color="#1E2A6E" Offset="0" />' + sLineBreak +
    '                        <GradientStop Color="#14B8A6" Offset="0.62" />' + sLineBreak +
    '                        <GradientStop Color="#6EE7D8" Offset="1" />' + sLineBreak +
    '                      </LinearGradientBrush>' + sLineBreak +
    '                    </Rectangle.Fill>' + sLineBreak +
    '                  </Rectangle>' + sLineBreak +
    '                  <Border Margin="12" Height="26" VerticalAlignment="Bottom" CornerRadius="8" Background="#33FFFFFF" BorderBrush="#40FFFFFF" BorderThickness="1" />' + sLineBreak +
    '                  <Border x:Name="SceneMark2" Width="26" Height="26" CornerRadius="13" Background="#F2FFFFFF" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="8" Visibility="Collapsed">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="12" Foreground="#E6101018" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <TextBlock Text="Lagoon" HorizontalAlignment="Center" FontWeight="SemiBold" Foreground="{StaticResource InkE6}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '            <Button x:Name="Scene3" Grid.Column="3" Tag="3" Style="{StaticResource Ghost}" Padding="10" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" AutomationProperties.Name="Ir' +
    'is scene">' + sLineBreak +
    '              <StackPanel Spacing="10">' + sLineBreak +
    '                <Grid Height="86" CornerRadius="12">' + sLineBreak +
    '                  <Rectangle>' + sLineBreak +
    '                    <Rectangle.Fill>' + sLineBreak +
    '                      <LinearGradientBrush StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '                        <GradientStop Color="#1E3A8A" Offset="0" />' + sLineBreak +
    '                        <GradientStop Color="#8B5CF6" Offset="0.62" />' + sLineBreak +
    '                        <GradientStop Color="#C4B5FD" Offset="1" />' + sLineBreak +
    '                      </LinearGradientBrush>' + sLineBreak +
    '                    </Rectangle.Fill>' + sLineBreak +
    '                  </Rectangle>' + sLineBreak +
    '                  <Border Margin="12" Height="26" VerticalAlignment="Bottom" CornerRadius="8" Background="#33FFFFFF" BorderBrush="#40FFFFFF" BorderThickness="1" />' + sLineBreak +
    '                  <Border x:Name="SceneMark3" Width="26" Height="26" CornerRadius="13" Background="#F2FFFFFF" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="8" Visibility="Collapsed">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="12" Foreground="#E6101018" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <TextBlock Text="Iris" HorizontalAlignment="Center" FontWeight="SemiBold" Foreground="{StaticResource InkE6}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '            <Button x:Name="Scene4" Grid.Column="4" Tag="4" Style="{StaticResource Ghost}" Padding="10" HorizontalAlignment="Stretch" HorizontalContentAlignment="Stretch" AutomationProperties.Name="Am' +
    'ber scene">' + sLineBreak +
    '              <StackPanel Spacing="10">' + sLineBreak +
    '                <Grid Height="86" CornerRadius="12">' + sLineBreak +
    '                  <Rectangle>' + sLineBreak +
    '                    <Rectangle.Fill>' + sLineBreak +
    '                      <LinearGradientBrush StartPoint="0,0" EndPoint="1,1">' + sLineBreak +
    '                        <GradientStop Color="#3A2A1E" Offset="0" />' + sLineBreak +
    '                        <GradientStop Color="#F59E0B" Offset="0.62" />' + sLineBreak +
    '                        <GradientStop Color="#FCD34D" Offset="1" />' + sLineBreak +
    '                      </LinearGradientBrush>' + sLineBreak +
    '                    </Rectangle.Fill>' + sLineBreak +
    '                  </Rectangle>' + sLineBreak +
    '                  <Border Margin="12" Height="26" VerticalAlignment="Bottom" CornerRadius="8" Background="#33FFFFFF" BorderBrush="#40FFFFFF" BorderThickness="1" />' + sLineBreak +
    '                  <Border x:Name="SceneMark4" Width="26" Height="26" CornerRadius="13" Background="#F2FFFFFF" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="8" Visibility="Collapsed">' + sLineBreak +
    '                    <FontIcon Glyph="" FontSize="12" Foreground="#E6101018" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <TextBlock Text="Amber" HorizontalAlignment="Center" FontWeight="SemiBold" Foreground="{StaticResource InkE6}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <Grid ColumnSpacing="16" Padding="0,6,0,0">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="2*" />' + sLineBreak +
    '              <ColumnDefinition Width="60" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="Glass" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '              <TextBlock Style="{StaticResource Caption}" Text="Clear on the left, frosted on the right" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <Slider x:Name="GlassSlider" Grid.Column="1" Minimum="15" Maximum="85" StepFrequency="1" Value="42" VerticalAlignment="Center" AutomationProperties.Name="Glass" />' + sLineBreak +
    '            <TextBlock x:Name="GlassValue" Grid.Column="2" Style="{StaticResource CardTitle}" VerticalAlignment="Center" HorizontalAlignment="Right" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      <Grid Grid.Row="2" ColumnSpacing="16">' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '        <Border x:Name="AppCard" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel>' + sLineBreak +
    '            <TextBlock Style="{StaticResource CardTitle}" Text="App" Margin="0,0,0,4" />' + sLineBreak +
    '          <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="Desktop shows through" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '              <TextBlock Style="{StaticResource Caption}" Text="The window lets the desktop show, blurred. Off: a solid backdrop." TextWrapping="Wrap" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ToggleSwitch x:Name="DesktopSwitch" Grid.Column="1" OnContent="" OffContent="" MinWidth="0" AutomationProperties.Name="Desktop shows through" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '            <Rectangle Height="1" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '          <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="Motion" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '              <TextBlock Style="{StaticResource Caption}" Text="Cards slide in, charts grow and the light drifts." TextWrapping="Wrap" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ToggleSwitch x:Name="MotionSwitch" Grid.Column="1" OnContent="" OffContent="" MinWidth="0" AutomationProperties.Name="Motion" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '            <Rectangle Height="1" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '          <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="2" VerticalAlignment="Center">' + sLineBreak +
    '              <TextBlock Text="Live front desk" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '              <TextBlock Style="{StaticResource Caption}" Text="Patients check in on their own while the app is open." TextWrapping="Wrap" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <ToggleSwitch x:Name="LiveSwitch" Grid.Column="1" OnContent="" OffContent="" MinWidth="0" AutomationProperties.Name="Live front desk" />' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '            <Rectangle Height="1" Fill="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '              <StackPanel Spacing="2" VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Start over" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '                <TextBlock Style="{StaticResource Caption}" Text="The default theme, colour, glass and switches" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <Button x:Name="ResetButton" Style="{StaticResource Ghost}" HorizontalAlignment="Right" VerticalAlignment="Center" Content="Reset" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '' + sLineBreak +
    '        <Border x:Name="ClinicCard" Grid.Column="1" Style="{StaticResource Glass}">' + sLineBreak +
    '          <StackPanel Spacing="14">' + sLineBreak +
    '            <Grid ColumnSpacing="14">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                <ColumnDefinition Width="*" />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Border Width="52" Height="52" CornerRadius="16" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="22" Foreground="White" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Style="{StaticResource CardTitle}" Text="Stride Physio, Harbour Street" />' + sLineBreak +
    '                <TextBlock Style="{StaticResource Caption}" Text="14 Harbour Street, Lakeside" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Grid ColumnSpacing="12" RowSpacing="12">' + sLineBreak +
    '              <Grid.ColumnDefinitions>' + sLineBreak +
    '                <ColumnDefinition /><ColumnDefinition />' + sLineBreak +
    '              </Grid.ColumnDefinitions>' + sLineBreak +
    '              <Grid.RowDefinitions>' + sLineBreak +
    '                <RowDefinition /><RowDefinition />' + sLineBreak +
    '              </Grid.RowDefinitions>' + sLineBreak +
    '              <Border Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="2">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Caption}" Text="Opening hours" />' + sLineBreak +
    '                  <TextBlock Text="Mon - Sat, 08:00 - 18:00" Foreground="{StaticResource InkF2}" FontWeight="SemiBold" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border Grid.Column="1" Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="2">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Caption}" Text="Rooms" />' + sLineBreak +
    '                  <TextBlock x:Name="RoomsText" Foreground="{StaticResource InkF2}" FontWeight="SemiBold" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border Grid.Row="1" Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="2">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Caption}" Text="Insurers" />' + sLineBreak +
    '                  <TextBlock x:Name="InsurersText" Foreground="{StaticResource InkF2}" FontWeight="SemiBold" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <Border Grid.Row="1" Grid.Column="1" Style="{StaticResource Inner}">' + sLineBreak +
    '                <StackPanel Spacing="2">' + sLineBreak +
    '                  <TextBlock Style="{StaticResource Caption}" Text="Session lengths" />' + sLineBreak +
    '                  <TextBlock Text="30, 45 and 60 minutes" Foreground="{StaticResource InkF2}" FontWeight="SemiBold" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <TextBlock Style="{StaticResource Label}" Text="Team" />' + sLineBreak +
    '            <ItemsControl x:Name="TeamList">' + sLineBreak +
    '              <ItemsControl.ItemTemplate>' + sLineBreak +
    '                <DataTemplate>' + sLineBreak +
    '                  <Grid ColumnSpacing="12" Padding="0,6">' + sLineBreak +
    '                    <Grid.ColumnDefinitions>' + sLineBreak +
    '                      <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                      <ColumnDefinition Width="*" />' + sLineBreak +
    '                    </Grid.ColumnDefinitions>' + sLineBreak +
    '                    <Border Style="{StaticResource Avatar}">' + sLineBreak +
    '                      <TextBlock Style="{StaticResource AvatarText}" Text="{Binding Initials}" />' + sLineBreak +
    '                    </Border>' + sLineBreak +
    '                    <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '                      <TextBlock Text="{Binding Name}" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" />' + sLineBreak +
    '                      <TextBlock Text="{Binding Role}" FontSize="12" Foreground="{StaticResource Ink8C}" />' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </DataTemplate>' + sLineBreak +
    '              </ItemsControl.ItemTemplate>' + sLineBreak +
    '            </ItemsControl>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '  </ScrollViewer>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIStackPanel;F:LookCard:TWinUIBorder;F:ThemeBox:TWinUIComboBox;F:Scene0:TWinUIButton;F:SceneMark0:TWinUIBorder;F:Scene1:TWinUIButton;F:SceneMark1:TWinUIBorder;F:Scene2:TWinUIButton;F:Scen' +
    'eMark2:TWinUIBorder;F:Scene3:TWinUIButton;F:SceneMark3:TWinUIBorder;F:Scene4:TWinUIButton;F:SceneMark4:TWinUIBorder;F:GlassSlider:TWinUISlider;F:GlassValue:TWinUITextBlock;F:AppCard:TWinUIBorder;F:Des' +
    'ktopSwitch:TWinUIToggleSwitch;F:MotionSwitch:TWinUIToggleSwitch;F:LiveSwitch:TWinUIToggleSwitch;F:ResetButton:TWinUIButton;F:ClinicCard:TWinUIBorder;F:RoomsText:TWinUITextBlock;F:InsurersText:TWinUITe' +
    'xtBlock;F:TeamList:TWinUIItemsControl;E:DesktopSwitch.Toggled=DesktopSwitchToggled;E:GlassSlider.ValueChanged=GlassChanged;E:LiveSwitch.Toggled=LiveSwitchToggled;E:MotionSwitch.Toggled=MotionSwitchTog' +
    'gled;E:ResetButton.Click=ResetClick;E:Scene0.Click=SceneClick;E:Scene1.Click=SceneClick;E:Scene2.Click=SceneClick;E:Scene3.Click=SceneClick;E:Scene4.Click=SceneClick;E:ThemeBox.SelectionChanged=ThemeC' +
    'hanged';
  {$ENDIF}

constructor TSettingsPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'SettingsPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TSettingsPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIStackPanel>('Header');
  LookCard := FindElement<TWinUIBorder>('LookCard');
  ThemeBox := FindElement<TWinUIComboBox>('ThemeBox');
  Scene0 := FindElement<TWinUIButton>('Scene0');
  SceneMark0 := FindElement<TWinUIBorder>('SceneMark0');
  Scene1 := FindElement<TWinUIButton>('Scene1');
  SceneMark1 := FindElement<TWinUIBorder>('SceneMark1');
  Scene2 := FindElement<TWinUIButton>('Scene2');
  SceneMark2 := FindElement<TWinUIBorder>('SceneMark2');
  Scene3 := FindElement<TWinUIButton>('Scene3');
  SceneMark3 := FindElement<TWinUIBorder>('SceneMark3');
  Scene4 := FindElement<TWinUIButton>('Scene4');
  SceneMark4 := FindElement<TWinUIBorder>('SceneMark4');
  GlassSlider := FindElement<TWinUISlider>('GlassSlider');
  GlassValue := FindElement<TWinUITextBlock>('GlassValue');
  AppCard := FindElement<TWinUIBorder>('AppCard');
  DesktopSwitch := FindElement<TWinUIToggleSwitch>('DesktopSwitch');
  MotionSwitch := FindElement<TWinUIToggleSwitch>('MotionSwitch');
  LiveSwitch := FindElement<TWinUIToggleSwitch>('LiveSwitch');
  ResetButton := FindElement<TWinUIButton>('ResetButton');
  ClinicCard := FindElement<TWinUIBorder>('ClinicCard');
  RoomsText := FindElement<TWinUITextBlock>('RoomsText');
  InsurersText := FindElement<TWinUITextBlock>('InsurersText');
  TeamList := FindElement<TWinUIItemsControl>('TeamList');
  // Event wiring
  // SettingsPage.xaml(235): SelectionChanged="ThemeChanged"
  ThemeBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('ThemeChanged'));
  // SettingsPage.xaml(250): Click="SceneClick"
  Scene0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SceneClick'));
  // SettingsPage.xaml(270): Click="SceneClick"
  Scene1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SceneClick'));
  // SettingsPage.xaml(290): Click="SceneClick"
  Scene2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SceneClick'));
  // SettingsPage.xaml(310): Click="SceneClick"
  Scene3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SceneClick'));
  // SettingsPage.xaml(330): Click="SceneClick"
  Scene4.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SceneClick'));
  // SettingsPage.xaml(361): ValueChanged="GlassChanged"
  GlassSlider.OnValueChanged := TWinUIRangeBaseValueChangedEventHandler(PublishedMethod('GlassChanged'));
  // SettingsPage.xaml(385): Toggled="DesktopSwitchToggled"
  DesktopSwitch.Toggled.Add(NotifyProc<TWinUIRoutedEventArgs>('DesktopSwitchToggled'));
  // SettingsPage.xaml(397): Toggled="MotionSwitchToggled"
  MotionSwitch.Toggled.Add(NotifyProc<TWinUIRoutedEventArgs>('MotionSwitchToggled'));
  // SettingsPage.xaml(409): Toggled="LiveSwitchToggled"
  LiveSwitch.Toggled.Add(NotifyProc<TWinUIRoutedEventArgs>('LiveSwitchToggled'));
  // SettingsPage.xaml(417): Click="ResetClick"
  ResetButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ResetClick'));
end;

{$IFDEF DEBUG}
// Hot reload: SettingsPage.xaml edited in the IDE while the app runs
procedure TSettingsPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
