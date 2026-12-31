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
    Header: TWinUIStackPanel;            // SettingsPage.xaml(223) <StackPanel>
    GemCard: TWinUIBorder;               // SettingsPage.xaml(229) <Border>
    GemHint: TWinUITextBlock;            // SettingsPage.xaml(233) <TextBlock>
    GemTile0: TWinUIButton;              // SettingsPage.xaml(242) <Button>
    GemMark0: TWinUIFontIcon;            // SettingsPage.xaml(247) <FontIcon>
    GemTile1: TWinUIButton;              // SettingsPage.xaml(255) <Button>
    GemMark1: TWinUIFontIcon;            // SettingsPage.xaml(260) <FontIcon>
    GemTile2: TWinUIButton;              // SettingsPage.xaml(268) <Button>
    GemMark2: TWinUIFontIcon;            // SettingsPage.xaml(273) <FontIcon>
    GemTile3: TWinUIButton;              // SettingsPage.xaml(281) <Button>
    GemMark3: TWinUIFontIcon;            // SettingsPage.xaml(286) <FontIcon>
    GemTile4: TWinUIButton;              // SettingsPage.xaml(294) <Button>
    GemMark4: TWinUIFontIcon;            // SettingsPage.xaml(299) <FontIcon>
    GemTile5: TWinUIButton;              // SettingsPage.xaml(307) <Button>
    GemMark5: TWinUIFontIcon;            // SettingsPage.xaml(312) <FontIcon>
    GemTile6: TWinUIButton;              // SettingsPage.xaml(320) <Button>
    GemMark6: TWinUIFontIcon;            // SettingsPage.xaml(325) <FontIcon>
    GemTile7: TWinUIButton;              // SettingsPage.xaml(333) <Button>
    GemMark7: TWinUIFontIcon;            // SettingsPage.xaml(338) <FontIcon>
    GemTile8: TWinUIButton;              // SettingsPage.xaml(346) <Button>
    GemMark8: TWinUIFontIcon;            // SettingsPage.xaml(351) <FontIcon>
    GemTile9: TWinUIButton;              // SettingsPage.xaml(359) <Button>
    GemMark9: TWinUIFontIcon;            // SettingsPage.xaml(364) <FontIcon>
    GemTile10: TWinUIButton;             // SettingsPage.xaml(372) <Button>
    GemMark10: TWinUIFontIcon;           // SettingsPage.xaml(377) <FontIcon>
    LookCard: TWinUIBorder;              // SettingsPage.xaml(391) <Border>
    ThemeBox: TWinUIComboBox;            // SettingsPage.xaml(400) <ComboBox>
    NavigationBox: TWinUIComboBox;       // SettingsPage.xaml(409) <ComboBox>
    MotionSwitch: TWinUIToggleSwitch;    // SettingsPage.xaml(418) <ToggleSwitch>
    NoticeCard: TWinUIBorder;            // SettingsPage.xaml(423) <Border>
    MessagesSwitch: TWinUIToggleSwitch;  // SettingsPage.xaml(432) <ToggleSwitch>
    DealsSwitch: TWinUIToggleSwitch;     // SettingsPage.xaml(441) <ToggleSwitch>
    DigestSwitch: TWinUIToggleSwitch;    // SettingsPage.xaml(450) <ToggleSwitch>
    ProfileCard: TWinUIBorder;           // SettingsPage.xaml(456) <Border>
    ProfileInitials: TWinUITextBlock;    // SettingsPage.xaml(460) <TextBlock>
    ProfileName: TWinUITextBox;          // SettingsPage.xaml(464) <TextBox>
    ProfileRole: TWinUITextBox;          // SettingsPage.xaml(465) <TextBox>
    ProfileEmail: TWinUITextBox;         // SettingsPage.xaml(469) <TextBox>
    SaveButton: TWinUIButton;            // SettingsPage.xaml(471) <Button>
    ResetButton: TWinUIButton;           // SettingsPage.xaml(472) <Button>
    SavedText: TWinUITextBlock;          // SettingsPage.xaml(473) <TextBlock>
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
    '      <StackPanel x:Name="Header" Spacing="2" Margin="4,6,0,0">' + sLineBreak +
    '        <TextBlock Text="System" Style="{StaticResource Caption}" />' + sLineBreak +
    '        <TextBlock Text="Settings" Style="{StaticResource PageTitle}" />' + sLineBreak +
    '        <TextBlock Text="Make the workspace yours" Style="{StaticResource Label}" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="GemCard" Style="{StaticResource Card}">' + sLineBreak +
    '        <StackPanel Spacing="12">' + sLineBreak +
    '          <StackPanel>' + sLineBreak +
    '            <TextBlock Text="Workspace theme" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBlock x:Name="GemHint" Text="Sapphire, deep blue" Style="{StaticResource Caption}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <Grid RowSpacing="10" ColumnSpacing="10">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" /><RowDefinition Height="Auto" /><RowDefinition Height="Auto" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '              <Button x:Name="GemTile0" Tag="0" Grid.Row="0" Grid.Column="0" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#4F5BF5" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark0" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Sapphire" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Deep blue" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile1" Tag="1" Grid.Row="0" Grid.Column="1" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#2BD47A" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark1" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Emerald" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Vivid green" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile2" Tag="2" Grid.Row="0" Grid.Column="2" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#F0438C" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark2" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Rubellite" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Intense pink" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile3" Tag="3" Grid.Row="0" Grid.Column="3" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#FF7A2E" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark3" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Topaz" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Imperial orange" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile4" Tag="4" Grid.Row="1" Grid.Column="0" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#9A6BFF" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark4" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Amethyst" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Violet" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile5" Tag="5" Grid.Row="1" Grid.Column="1" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#4FCBF5" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark5" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Aquamarine" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Light blue" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile6" Tag="6" Grid.Row="1" Grid.Column="2" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#C8F135" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark6" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Peridot" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Lime green" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile7" Tag="7" Grid.Row="1" Grid.Column="3" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#2CC2B4" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark7" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Tourmaline" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Teal" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile8" Tag="8" Grid.Row="2" Grid.Column="0" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#F2EDE1" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark8" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Onyx" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Black and ivory" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile9" Tag="9" Grid.Row="2" Grid.Column="1" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticResour' +
    'ce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#FFFFFF" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark9" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Diamond" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="White and sparkle" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '              <Button x:Name="GemTile10" Tag="10" Grid.Row="2" Grid.Column="2" HorizontalAlignment="Stretch" HorizontalContentAlignment="Left" Padding="12,10" CornerRadius="12" Background="{StaticReso' +
    'urce Ink08}" BorderBrush="{StaticResource RimBrush}" BorderThickness="1.5">' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Grid Width="26" Height="26">' + sLineBreak +
    '                    <Ellipse Fill="#4CC2FF" />' + sLineBreak +
    '                    <Ellipse Stroke="{StaticResource Ink33}" StrokeThickness="1" />' + sLineBreak +
    '                    <FontIcon x:Name="GemMark10" Glyph="" FontSize="12" Foreground="#111111" Visibility="Collapsed" />' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                  <StackPanel>' + sLineBreak +
    '                    <TextBlock Text="Windows accent" FontSize="13" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="Your accent" FontSize="11" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Button>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '      <Grid ColumnSpacing="14">' + sLineBreak +
    '        <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /></Grid.ColumnDefinitions>' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="LookCard" Style="{StaticResource Card}">' + sLineBreak +
    '          <StackPanel>' + sLineBreak +
    '            <TextBlock Text="Look and feel" Style="{StaticResource CardTitle}" Margin="0,0,0,4" />' + sLineBreak +
    '            <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '              <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="Auto" /></Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Appearance" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="Follow Windows, or keep it dark or light" Style="{StaticResource Caption}" TextWrapping="Wrap" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <ComboBox x:Name="ThemeBox" Grid.Column="1" MinWidth="160" VerticalAlignment="Center"><ComboBoxItem Content="System default" /><ComboBoxItem Content="Dark" /><ComboBoxItem Content="Light' +
    '" /></ComboBox>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Border Height="1" Background="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '              <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="Auto" /></Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Navigation" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="A sidebar on the left or a floating dock at the bottom" Style="{StaticResource Caption}" TextWrapping="Wrap" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <ComboBox x:Name="NavigationBox" Grid.Column="1" MinWidth="160" VerticalAlignment="Center"><ComboBoxItem Content="Sidebar" /><ComboBoxItem Content="Floating dock" /></ComboBox>' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Border Height="1" Background="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '              <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="Auto" /></Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Motion" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="Cards slide in, numbers count up and charts draw themselves" Style="{StaticResource Caption}" TextWrapping="Wrap" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <ToggleSwitch x:Name="MotionSwitch" Grid.Column="1" OnContent="" OffContent="" MinWidth="0" VerticalAlignment="Center" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border x:Name="NoticeCard" Grid.Column="1" Style="{StaticResource Card}">' + sLineBreak +
    '          <StackPanel>' + sLineBreak +
    '            <TextBlock Text="Notifications" Style="{StaticResource CardTitle}" Margin="0,0,0,4" />' + sLineBreak +
    '            <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '              <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="Auto" /></Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="New messages" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="When a customer writes in a conversation" Style="{StaticResource Caption}" TextWrapping="Wrap" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <ToggleSwitch x:Name="MessagesSwitch" Grid.Column="1" OnContent="" OffContent="" MinWidth="0" VerticalAlignment="Center" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Border Height="1" Background="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '              <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="Auto" /></Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Deal changes" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="When a deal moves to another stage" Style="{StaticResource Caption}" TextWrapping="Wrap" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <ToggleSwitch x:Name="DealsSwitch" Grid.Column="1" OnContent="" OffContent="" MinWidth="0" VerticalAlignment="Center" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '            <Border Height="1" Background="{StaticResource LineBrush}" />' + sLineBreak +
    '            <Grid ColumnSpacing="16" Padding="0,10">' + sLineBreak +
    '              <Grid.ColumnDefinitions><ColumnDefinition Width="*" /><ColumnDefinition Width="Auto" /></Grid.ColumnDefinitions>' + sLineBreak +
    '              <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                <TextBlock Text="Weekly digest" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                <TextBlock Text="A summary of the pipeline every Monday" Style="{StaticResource Caption}" TextWrapping="Wrap" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <ToggleSwitch x:Name="DigestSwitch" Grid.Column="1" OnContent="" OffContent="" MinWidth="0" VerticalAlignment="Center" />' + sLineBreak +
    '            </Grid>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="ProfileCard" Style="{StaticResource Card}">' + sLineBreak +
    '        <Grid ColumnSpacing="18">' + sLineBreak +
    '          <Grid.ColumnDefinitions><ColumnDefinition Width="Auto" /><ColumnDefinition Width="*" /><ColumnDefinition Width="*" /></Grid.ColumnDefinitions>' + sLineBreak +
    '          <Border Width="72" Height="72" CornerRadius="36" VerticalAlignment="Top" Background="{StaticResource AccentGradient}">' + sLineBreak +
    '            <TextBlock x:Name="ProfileInitials" Text="ND" FontSize="24" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource OnAccent}" />' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <StackPanel Grid.Column="1" Spacing="10">' + sLineBreak +
    '            <TextBlock Text="Profile" Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBox x:Name="ProfileName" Header="Name" Text="Nora Duarte" />' + sLineBreak +
    '            <TextBox x:Name="ProfileRole" Header="Role" Text="Head of sales" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <StackPanel Grid.Column="2" Spacing="10">' + sLineBreak +
    '            <TextBlock Text=" " Style="{StaticResource CardTitle}" />' + sLineBreak +
    '            <TextBox x:Name="ProfileEmail" Header="Email" Text="nora.duarte@prism.example" />' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="10" Margin="0,8,0,0">' + sLineBreak +
    '              <Button x:Name="SaveButton" Content="Save changes" Style="{StaticResource Primary}" />' + sLineBreak +
    '              <Button x:Name="ResetButton" Content="Reset look" Style="{StaticResource Ghost}" />' + sLineBreak +
    '              <TextBlock x:Name="SavedText" Text="" VerticalAlignment="Center" FontSize="12" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '    </StackPanel>' + sLineBreak +
    '  </ScrollViewer>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIStackPanel;F:GemCard:TWinUIBorder;F:GemHint:TWinUITextBlock;F:GemTile0:TWinUIButton;F:GemMark0:TWinUIFontIcon;F:GemTile1:TWinUIButton;F:GemMark1:TWinUIFontIcon;F:GemTile2:TWinUIButton;F' +
    ':GemMark2:TWinUIFontIcon;F:GemTile3:TWinUIButton;F:GemMark3:TWinUIFontIcon;F:GemTile4:TWinUIButton;F:GemMark4:TWinUIFontIcon;F:GemTile5:TWinUIButton;F:GemMark5:TWinUIFontIcon;F:GemTile6:TWinUIButton;F' +
    ':GemMark6:TWinUIFontIcon;F:GemTile7:TWinUIButton;F:GemMark7:TWinUIFontIcon;F:GemTile8:TWinUIButton;F:GemMark8:TWinUIFontIcon;F:GemTile9:TWinUIButton;F:GemMark9:TWinUIFontIcon;F:GemTile10:TWinUIButton;' +
    'F:GemMark10:TWinUIFontIcon;F:LookCard:TWinUIBorder;F:ThemeBox:TWinUIComboBox;F:NavigationBox:TWinUIComboBox;F:MotionSwitch:TWinUIToggleSwitch;F:NoticeCard:TWinUIBorder;F:MessagesSwitch:TWinUIToggleSwi' +
    'tch;F:DealsSwitch:TWinUIToggleSwitch;F:DigestSwitch:TWinUIToggleSwitch;F:ProfileCard:TWinUIBorder;F:ProfileInitials:TWinUITextBlock;F:ProfileName:TWinUITextBox;F:ProfileRole:TWinUITextBox;F:ProfileEma' +
    'il:TWinUITextBox;F:SaveButton:TWinUIButton;F:ResetButton:TWinUIButton;F:SavedText:TWinUITextBlock;E:DealsSwitch.Toggled=NoticeToggled;E:DigestSwitch.Toggled=NoticeToggled;E:GemTile0.Click=GemClick;E:G' +
    'emTile1.Click=GemClick;E:GemTile10.Click=GemClick;E:GemTile2.Click=GemClick;E:GemTile3.Click=GemClick;E:GemTile4.Click=GemClick;E:GemTile5.Click=GemClick;E:GemTile6.Click=GemClick;E:GemTile7.Click=Gem' +
    'Click;E:GemTile8.Click=GemClick;E:GemTile9.Click=GemClick;E:MessagesSwitch.Toggled=NoticeToggled;E:MotionSwitch.Toggled=MotionSwitchToggled;E:NavigationBox.SelectionChanged=NavigationChanged;E:Profile' +
    'Name.TextChanged=ProfileChanged;E:ResetButton.Click=ResetClick;E:SaveButton.Click=SaveClick;E:ThemeBox.SelectionChanged=ThemeChanged';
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
  GemCard := FindElement<TWinUIBorder>('GemCard');
  GemHint := FindElement<TWinUITextBlock>('GemHint');
  GemTile0 := FindElement<TWinUIButton>('GemTile0');
  GemMark0 := FindElement<TWinUIFontIcon>('GemMark0');
  GemTile1 := FindElement<TWinUIButton>('GemTile1');
  GemMark1 := FindElement<TWinUIFontIcon>('GemMark1');
  GemTile2 := FindElement<TWinUIButton>('GemTile2');
  GemMark2 := FindElement<TWinUIFontIcon>('GemMark2');
  GemTile3 := FindElement<TWinUIButton>('GemTile3');
  GemMark3 := FindElement<TWinUIFontIcon>('GemMark3');
  GemTile4 := FindElement<TWinUIButton>('GemTile4');
  GemMark4 := FindElement<TWinUIFontIcon>('GemMark4');
  GemTile5 := FindElement<TWinUIButton>('GemTile5');
  GemMark5 := FindElement<TWinUIFontIcon>('GemMark5');
  GemTile6 := FindElement<TWinUIButton>('GemTile6');
  GemMark6 := FindElement<TWinUIFontIcon>('GemMark6');
  GemTile7 := FindElement<TWinUIButton>('GemTile7');
  GemMark7 := FindElement<TWinUIFontIcon>('GemMark7');
  GemTile8 := FindElement<TWinUIButton>('GemTile8');
  GemMark8 := FindElement<TWinUIFontIcon>('GemMark8');
  GemTile9 := FindElement<TWinUIButton>('GemTile9');
  GemMark9 := FindElement<TWinUIFontIcon>('GemMark9');
  GemTile10 := FindElement<TWinUIButton>('GemTile10');
  GemMark10 := FindElement<TWinUIFontIcon>('GemMark10');
  LookCard := FindElement<TWinUIBorder>('LookCard');
  ThemeBox := FindElement<TWinUIComboBox>('ThemeBox');
  NavigationBox := FindElement<TWinUIComboBox>('NavigationBox');
  MotionSwitch := FindElement<TWinUIToggleSwitch>('MotionSwitch');
  NoticeCard := FindElement<TWinUIBorder>('NoticeCard');
  MessagesSwitch := FindElement<TWinUIToggleSwitch>('MessagesSwitch');
  DealsSwitch := FindElement<TWinUIToggleSwitch>('DealsSwitch');
  DigestSwitch := FindElement<TWinUIToggleSwitch>('DigestSwitch');
  ProfileCard := FindElement<TWinUIBorder>('ProfileCard');
  ProfileInitials := FindElement<TWinUITextBlock>('ProfileInitials');
  ProfileName := FindElement<TWinUITextBox>('ProfileName');
  ProfileRole := FindElement<TWinUITextBox>('ProfileRole');
  ProfileEmail := FindElement<TWinUITextBox>('ProfileEmail');
  SaveButton := FindElement<TWinUIButton>('SaveButton');
  ResetButton := FindElement<TWinUIButton>('ResetButton');
  SavedText := FindElement<TWinUITextBlock>('SavedText');
  // Event wiring
  // SettingsPage.xaml(242): Click="GemClick"
  GemTile0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(255): Click="GemClick"
  GemTile1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(268): Click="GemClick"
  GemTile2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(281): Click="GemClick"
  GemTile3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(294): Click="GemClick"
  GemTile4.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(307): Click="GemClick"
  GemTile5.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(320): Click="GemClick"
  GemTile6.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(333): Click="GemClick"
  GemTile7.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(346): Click="GemClick"
  GemTile8.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(359): Click="GemClick"
  GemTile9.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(372): Click="GemClick"
  GemTile10.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('GemClick'));
  // SettingsPage.xaml(400): SelectionChanged="ThemeChanged"
  ThemeBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('ThemeChanged'));
  // SettingsPage.xaml(409): SelectionChanged="NavigationChanged"
  NavigationBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('NavigationChanged'));
  // SettingsPage.xaml(418): Toggled="MotionSwitchToggled"
  MotionSwitch.Toggled.Add(NotifyProc<TWinUIRoutedEventArgs>('MotionSwitchToggled'));
  // SettingsPage.xaml(432): Toggled="NoticeToggled"
  MessagesSwitch.Toggled.Add(NotifyProc<TWinUIRoutedEventArgs>('NoticeToggled'));
  // SettingsPage.xaml(441): Toggled="NoticeToggled"
  DealsSwitch.Toggled.Add(NotifyProc<TWinUIRoutedEventArgs>('NoticeToggled'));
  // SettingsPage.xaml(450): Toggled="NoticeToggled"
  DigestSwitch.Toggled.Add(NotifyProc<TWinUIRoutedEventArgs>('NoticeToggled'));
  // SettingsPage.xaml(464): TextChanged="ProfileChanged"
  ProfileName.OnTextChanged := TWinUITextChangedEventHandler(PublishedMethod('ProfileChanged'));
  // SettingsPage.xaml(471): Click="SaveClick"
  SaveButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SaveClick'));
  // SettingsPage.xaml(472): Click="ResetClick"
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
