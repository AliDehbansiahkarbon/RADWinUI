unit ContactsPage.Xaml;

{
  TContactsPageBase: base class of the page TContactsPage, generated from ContactsPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change ContactsPage.xaml or the published handlers of TContactsPage
  in ContactsPage.pas; the build regenerates this unit.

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
  TContactsPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;               // ContactsPage.xaml(232) <Grid>
    CountText: TWinUITextBlock;       // ContactsPage.xaml(236) <TextBlock>
    FilterBox: TWinUITextBox;         // ContactsPage.xaml(238) <TextBox>
    ListCard: TWinUIBorder;           // ContactsPage.xaml(242) <Border>
    PeopleList: TWinUIListView;       // ContactsPage.xaml(262) <ListView>
    DetailCard: TWinUIBorder;         // ContactsPage.xaml(302) <Border>
    DetailInitials: TWinUITextBlock;  // ContactsPage.xaml(308) <TextBlock>
    DetailName: TWinUITextBlock;      // ContactsPage.xaml(311) <TextBlock>
    DetailRole: TWinUITextBlock;      // ContactsPage.xaml(312) <TextBlock>
    DetailEmail: TWinUITextBlock;     // ContactsPage.xaml(323) <TextBlock>
    DetailPhone: TWinUITextBlock;     // ContactsPage.xaml(324) <TextBlock>
    DetailCity: TWinUITextBlock;      // ContactsPage.xaml(325) <TextBlock>
    DetailTouch: TWinUITextBlock;     // ContactsPage.xaml(326) <TextBlock>
    DetailValue: TWinUITextBlock;     // ContactsPage.xaml(330) <TextBlock>
    ActionText: TWinUITextBlock;      // ContactsPage.xaml(331) <TextBlock>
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
  // ContactsPage.xaml(1): the page; event attributes became the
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
    '      <ColumnDefinition Width="340" />' + sLineBreak +
    '    </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid x:Name="Header" Grid.ColumnSpan="2" Margin="4,6,0,0">' + sLineBreak +
    '      <StackPanel Spacing="2">' + sLineBreak +
    '        <TextBlock Text="CRM" Style="{StaticResource Caption}" />' + sLineBreak +
    '        <TextBlock Text="Contacts" Style="{StaticResource PageTitle}" />' + sLineBreak +
    '        <TextBlock x:Name="CountText" Text="12 people at 9 companies" Style="{StaticResource Label}" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <TextBox x:Name="FilterBox" Width="300" HorizontalAlignment="Right" VerticalAlignment="Center" CornerRadius="10" PlaceholderText="Find a person or company..." AutomationProperties.Name="Find a p' +
    'erson or company" />' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <Border x:Name="ListCard" Grid.Row="1" Style="{StaticResource Card}" Padding="8,8,8,8">' + sLineBreak +
    '      <Grid RowSpacing="4">' + sLineBreak +
    '        <Grid.RowDefinitions>' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="*" />' + sLineBreak +
    '        </Grid.RowDefinitions>' + sLineBreak +
    '        <Grid Padding="16,8,16,8" ColumnSpacing="12">' + sLineBreak +
    '          <Grid.ColumnDefinitions>' + sLineBreak +
    '            <ColumnDefinition Width="2.2*" />' + sLineBreak +
    '            <ColumnDefinition Width="1.6*" />' + sLineBreak +
    '            <ColumnDefinition Width="1*" />' + sLineBreak +
    '            <ColumnDefinition Width="1.1*" />' + sLineBreak +
    '            <ColumnDefinition Width="1*" />' + sLineBreak +
    '          </Grid.ColumnDefinitions>' + sLineBreak +
    '          <TextBlock Text="NAME" Style="{StaticResource Overline}" />' + sLineBreak +
    '          <TextBlock Grid.Column="1" Text="COMPANY" Style="{StaticResource Overline}" />' + sLineBreak +
    '          <TextBlock Grid.Column="2" Text="CITY" Style="{StaticResource Overline}" />' + sLineBreak +
    '          <TextBlock Grid.Column="3" Text="STATUS" Style="{StaticResource Overline}" />' + sLineBreak +
    '          <TextBlock Grid.Column="4" Text="VALUE" Style="{StaticResource Overline}" HorizontalAlignment="Right" />' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '        <ListView x:Name="PeopleList" Grid.Row="1" SelectionMode="Single">' + sLineBreak +
    '          <ListView.ItemContainerTransitions>' + sLineBreak +
    '            <TransitionCollection>' + sLineBreak +
    '              <EntranceThemeTransition FromVerticalOffset="18" IsStaggeringEnabled="True" />' + sLineBreak +
    '              <RepositionThemeTransition />' + sLineBreak +
    '            </TransitionCollection>' + sLineBreak +
    '          </ListView.ItemContainerTransitions>' + sLineBreak +
    '          <ListView.ItemTemplate>' + sLineBreak +
    '            <DataTemplate>' + sLineBreak +
    '              <Grid Padding="4,10" ColumnSpacing="12">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="2.2*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1.6*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1.1*" />' + sLineBreak +
    '                  <ColumnDefinition Width="1*" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '                  <Border Style="{StaticResource Avatar}">' + sLineBreak +
    '                    <TextBlock Text="{Binding Initials}" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '                    <TextBlock Text="{Binding Name}" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                    <TextBlock Text="{Binding Role}" FontSize="11.5" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  </StackPanel>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <TextBlock Grid.Column="1" Text="{Binding Company}" FontSize="13" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                <TextBlock Grid.Column="2" Text="{Binding City}" FontSize="13" VerticalAlignment="Center" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                <Border Grid.Column="3" Style="{StaticResource Pill}" Background="{StaticResource AccentFaint}">' + sLineBreak +
    '                  <TextBlock Text="{Binding Status}" Style="{StaticResource PillText}" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '                <TextBlock Grid.Column="4" Text="{Binding ValueText}" FontSize="13.5" FontWeight="SemiBold" HorizontalAlignment="Right" VerticalAlignment="Center" Foreground="{StaticResource TextBrush' +
    '}" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </DataTemplate>' + sLineBreak +
    '          </ListView.ItemTemplate>' + sLineBreak +
    '        </ListView>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Border x:Name="DetailCard" Grid.Row="1" Grid.Column="1" Style="{StaticResource Card}" Padding="0">' + sLineBreak +
    '      <StackPanel>' + sLineBreak +
    '        <Grid Height="96" CornerRadius="18,18,0,0" Background="{StaticResource AccentGradient}" />' + sLineBreak +
    '        <StackPanel Padding="22,0,22,22" Spacing="4" Margin="0,-40,0,0">' + sLineBreak +
    '          <Border Width="76" Height="76" CornerRadius="38" Background="{StaticResource CardBrush}" BorderBrush="{StaticResource CardBrush}" BorderThickness="4" HorizontalAlignment="Left">' + sLineBreak +
    '            <Border CornerRadius="34" Background="{StaticResource AccentSoft}">' + sLineBreak +
    '              <TextBlock x:Name="DetailInitials" Text="MR" FontSize="22" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource AccentText}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <TextBlock x:Name="DetailName" Text="Mariana Reyes" Style="{StaticResource Headline}" Margin="0,8,0,0" />' + sLineBreak +
    '          <TextBlock x:Name="DetailRole" Text="Head of Operations at Palmera Group" Style="{StaticResource Label}" />' + sLineBreak +
    '          <StackPanel Orientation="Horizontal" Spacing="8" Margin="0,14,0,10">' + sLineBreak +
    '            <Button Style="{StaticResource Primary}" x:Name="_rw1">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="8"><FontIcon Glyph="" FontSize="12" /><TextBlock Text="Message" /></StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '            <Button Style="{StaticResource Ghost}" x:Name="_rw2">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="8"><FontIcon Glyph="" FontSize="12" /><TextBlock Text="Call" /></StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <Border Style="{StaticResource Field}">' + sLineBreak +
    '            <StackPanel Spacing="10">' + sLineBreak +
    '              <Grid><TextBlock Text="Email" Style="{StaticResource Caption}" /><TextBlock x:Name="DetailEmail" Text="mariana@palmera.com" FontSize="12.5" HorizontalAlignment="Right" Foreground="{Stati' +
    'cResource TextBrush}" /></Grid>' + sLineBreak +
    '              <Grid><TextBlock Text="Phone" Style="{StaticResource Caption}" /><TextBlock x:Name="DetailPhone" Text="+1 555 0100" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResourc' +
    'e TextBrush}" /></Grid>' + sLineBreak +
    '              <Grid><TextBlock Text="City" Style="{StaticResource Caption}" /><TextBlock x:Name="DetailCity" Text="Austin" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResource TextB' +
    'rush}" /></Grid>' + sLineBreak +
    '              <Grid><TextBlock Text="Last touch" Style="{StaticResource Caption}" /><TextBlock x:Name="DetailTouch" Text="Today" FontSize="12.5" HorizontalAlignment="Right" Foreground="{StaticResource' +
    ' TextBrush}" /></Grid>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <TextBlock Text="Open value" Style="{StaticResource Caption}" Margin="0,14,0,0" />' + sLineBreak +
    '          <TextBlock x:Name="DetailValue" Text="$79,000" Style="{StaticResource Value}" />' + sLineBreak +
    '          <TextBlock x:Name="ActionText" Text="" FontSize="12" Foreground="{StaticResource GoodBrush}" Margin="0,8,0,0" TextWrapping="Wrap" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:CountText:TWinUITextBlock;F:FilterBox:TWinUITextBox;F:ListCard:TWinUIBorder;F:PeopleList:TWinUIListView;F:DetailCard:TWinUIBorder;F:DetailInitials:TWinUITextBlock;F:DetailName:TW' +
    'inUITextBlock;F:DetailRole:TWinUITextBlock;F:DetailEmail:TWinUITextBlock;F:DetailPhone:TWinUITextBlock;F:DetailCity:TWinUITextBlock;F:DetailTouch:TWinUITextBlock;F:DetailValue:TWinUITextBlock;F:Action' +
    'Text:TWinUITextBlock;E:FilterBox.TextChanged=FilterChanged;E:PeopleList.SelectionChanged=PersonChanged;E:_rw1.Click=MessageClick;E:_rw2.Click=CallClick';
  {$ENDIF}

constructor TContactsPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'ContactsPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TContactsPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  CountText := FindElement<TWinUITextBlock>('CountText');
  FilterBox := FindElement<TWinUITextBox>('FilterBox');
  ListCard := FindElement<TWinUIBorder>('ListCard');
  PeopleList := FindElement<TWinUIListView>('PeopleList');
  DetailCard := FindElement<TWinUIBorder>('DetailCard');
  DetailInitials := FindElement<TWinUITextBlock>('DetailInitials');
  DetailName := FindElement<TWinUITextBlock>('DetailName');
  DetailRole := FindElement<TWinUITextBlock>('DetailRole');
  DetailEmail := FindElement<TWinUITextBlock>('DetailEmail');
  DetailPhone := FindElement<TWinUITextBlock>('DetailPhone');
  DetailCity := FindElement<TWinUITextBlock>('DetailCity');
  DetailTouch := FindElement<TWinUITextBlock>('DetailTouch');
  DetailValue := FindElement<TWinUITextBlock>('DetailValue');
  ActionText := FindElement<TWinUITextBlock>('ActionText');
  // Event wiring
  // ContactsPage.xaml(238): TextChanged="FilterChanged"
  FilterBox.OnTextChanged := TWinUITextChangedEventHandler(PublishedMethod('FilterChanged'));
  // ContactsPage.xaml(262): SelectionChanged="PersonChanged"
  PeopleList.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('PersonChanged'));
  // ContactsPage.xaml(314): Click="MessageClick"
  FindElement<TWinUIButton>('_rw1').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MessageClick'));
  // ContactsPage.xaml(317): Click="CallClick"
  FindElement<TWinUIButton>('_rw2').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('CallClick'));
end;

{$IFDEF DEBUG}
// Hot reload: ContactsPage.xaml edited in the IDE while the app runs
procedure TContactsPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
