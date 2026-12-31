unit ConversationsPage.Xaml;

{
  TConversationsPageBase: base class of the page TConversationsPage, generated from ConversationsPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change ConversationsPage.xaml or the published handlers of TConversationsPage
  in ConversationsPage.pas; the build regenerates this unit.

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
  TConversationsPageBase = class(TWinUIXamlPage)
  protected
    ListCard: TWinUIBorder;               // ConversationsPage.xaml(230) <Border>
    UnreadText: TWinUITextBlock;          // ConversationsPage.xaml(240) <TextBlock>
    FilterBox: TWinUITextBox;             // ConversationsPage.xaml(242) <TextBox>
    ShowAll: TWinUIToggleButton;          // ConversationsPage.xaml(246) <ToggleButton>
    ShowUnread: TWinUIToggleButton;       // ConversationsPage.xaml(247) <ToggleButton>
    ShowOpen: TWinUIToggleButton;         // ConversationsPage.xaml(248) <ToggleButton>
    ThreadList: TWinUIListView;           // ConversationsPage.xaml(251) <ListView>
    ThreadCard: TWinUIBorder;             // ConversationsPage.xaml(291) <Border>
    PersonInitials: TWinUITextBlock;      // ConversationsPage.xaml(305) <TextBlock>
    PersonName: TWinUITextBlock;          // ConversationsPage.xaml(308) <TextBlock>
    PersonCompany: TWinUITextBlock;       // ConversationsPage.xaml(309) <TextBlock>
    ResolveText: TWinUITextBlock;         // ConversationsPage.xaml(319) <TextBlock>
    MessageScroller: TWinUIScrollViewer;  // ConversationsPage.xaml(324) <ScrollViewer>
    MessageList: TWinUIItemsControl;      // ConversationsPage.xaml(326) <ItemsControl>
    TypingBubble: TWinUIBorder;           // ConversationsPage.xaml(365) <Border>
    Dot1: TWinUIEllipse;                  // ConversationsPage.xaml(367) <Ellipse>
    Dot2: TWinUIEllipse;                  // ConversationsPage.xaml(368) <Ellipse>
    Dot3: TWinUIEllipse;                  // ConversationsPage.xaml(369) <Ellipse>
    ReplyMode: TWinUIToggleButton;        // ConversationsPage.xaml(387) <ToggleButton>
    NoteMode: TWinUIToggleButton;         // ConversationsPage.xaml(388) <ToggleButton>
    ComposeBox: TWinUITextBox;            // ConversationsPage.xaml(391) <TextBox>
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
  // ConversationsPage.xaml(1): the page; event attributes became the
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
    '  <Grid Padding="2,4,10,16" ColumnSpacing="12">' + sLineBreak +
    '    <Grid.ColumnDefinitions>' + sLineBreak +
    '      <ColumnDefinition Width="340" />' + sLineBreak +
    '      <ColumnDefinition Width="*" />' + sLineBreak +
    '    </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Border x:Name="ListCard" Style="{StaticResource Card}" Padding="12,16,12,12">' + sLineBreak +
    '      <Grid RowSpacing="10">' + sLineBreak +
    '        <Grid.RowDefinitions>' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="*" />' + sLineBreak +
    '        </Grid.RowDefinitions>' + sLineBreak +
    '        <StackPanel Orientation="Horizontal" Spacing="8" Margin="4,0,0,0">' + sLineBreak +
    '          <TextBlock Text="Conversations" Style="{StaticResource CardTitle}" FontSize="17" />' + sLineBreak +
    '          <TextBlock x:Name="UnreadText" Text="5 unread" Style="{StaticResource Caption}" VerticalAlignment="Center" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '        <TextBox x:Name="FilterBox" Grid.Row="1" PlaceholderText="Search chat or contact..." CornerRadius="10" AutomationProperties.Name="Search chat or contact" />' + sLineBreak +
    '        <Border Grid.Row="2" Background="{StaticResource FieldBrush}" CornerRadius="11" Padding="3" HorizontalAlignment="Left">' + sLineBreak +
    '          <StackPanel Orientation="Horizontal" Spacing="2">' + sLineBreak +
    '            <ToggleButton x:Name="ShowAll" Content="All" Style="{StaticResource Segment}" Tag="0" IsChecked="True" />' + sLineBreak +
    '            <ToggleButton x:Name="ShowUnread" Content="Unread" Style="{StaticResource Segment}" Tag="1" />' + sLineBreak +
    '            <ToggleButton x:Name="ShowOpen" Content="Open" Style="{StaticResource Segment}" Tag="2" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <ListView x:Name="ThreadList" Grid.Row="3" SelectionMode="Single" Margin="-6,0,-6,0">' + sLineBreak +
    '          <ListView.ItemContainerTransitions>' + sLineBreak +
    '            <TransitionCollection>' + sLineBreak +
    '              <EntranceThemeTransition FromVerticalOffset="20" IsStaggeringEnabled="True" />' + sLineBreak +
    '              <RepositionThemeTransition />' + sLineBreak +
    '            </TransitionCollection>' + sLineBreak +
    '          </ListView.ItemContainerTransitions>' + sLineBreak +
    '          <ListView.ItemTemplate>' + sLineBreak +
    '            <DataTemplate>' + sLineBreak +
    '              <Grid Padding="2,10" ColumnSpacing="10">' + sLineBreak +
    '                <Grid.ColumnDefinitions>' + sLineBreak +
    '                  <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                  <ColumnDefinition Width="*" />' + sLineBreak +
    '                  <ColumnDefinition Width="Auto" />' + sLineBreak +
    '                </Grid.ColumnDefinitions>' + sLineBreak +
    '                <Border Style="{StaticResource Avatar}" Width="36" Height="36" CornerRadius="18">' + sLineBreak +
    '                  <TextBlock Text="{Binding Initials}" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '                </Border>' + sLineBreak +
    '                <StackPanel Grid.Column="1" Spacing="1">' + sLineBreak +
    '                  <TextBlock Text="{Binding Name}" FontSize="13.5" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                  <TextBlock Text="{Binding Preview}" FontSize="12" TextTrimming="CharacterEllipsis" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  <Border Style="{StaticResource Pill}" Background="{StaticResource Ink0D}" Margin="0,4,0,0">' + sLineBreak +
    '                    <TextBlock Text="{Binding Tag}" Style="{StaticResource PillText}" Foreground="{StaticResource MutedBrush}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <StackPanel Grid.Column="2" Spacing="6" HorizontalAlignment="Right">' + sLineBreak +
    '                  <TextBlock Text="{Binding Time}" FontSize="11" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                  <Border MinWidth="18" Height="18" CornerRadius="9" Padding="5,0" HorizontalAlignment="Right" Background="{StaticResource Accent}" Visibility="{Binding HasUnread, Converter={StaticRes' +
    'ource BoolToVisibility}}">' + sLineBreak +
    '                    <TextBlock Text="{Binding UnreadText}" FontSize="10" FontWeight="SemiBold" HorizontalAlignment="Center" VerticalAlignment="Center" Foreground="{StaticResource OnAccent}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </DataTemplate>' + sLineBreak +
    '          </ListView.ItemTemplate>' + sLineBreak +
    '        </ListView>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Border x:Name="ThreadCard" Grid.Column="1" Style="{StaticResource Card}" Padding="0">' + sLineBreak +
    '      <Grid>' + sLineBreak +
    '        <Grid.RowDefinitions>' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '          <RowDefinition Height="*" />' + sLineBreak +
    '          <RowDefinition Height="Auto" />' + sLineBreak +
    '        </Grid.RowDefinitions>' + sLineBreak +
    '        <Grid Padding="20,14" ColumnSpacing="12" BorderBrush="{StaticResource LineBrush}" BorderThickness="0,0,0,1">' + sLineBreak +
    '          <Grid.ColumnDefinitions>' + sLineBreak +
    '            <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            <ColumnDefinition Width="*" />' + sLineBreak +
    '            <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          </Grid.ColumnDefinitions>' + sLineBreak +
    '          <Border Style="{StaticResource Avatar}" Width="40" Height="40" CornerRadius="20">' + sLineBreak +
    '            <TextBlock x:Name="PersonInitials" Text="MR" Style="{StaticResource AvatarText}" />' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <StackPanel Grid.Column="1" VerticalAlignment="Center">' + sLineBreak +
    '            <TextBlock x:Name="PersonName" Text="Mariana Reyes" FontSize="15" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            <TextBlock x:Name="PersonCompany" Text="Palmera Group" FontSize="12" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <StackPanel Grid.Column="2" Orientation="Horizontal" Spacing="8" VerticalAlignment="Center">' + sLineBreak +
    '            <Border Style="{StaticResource Pill}" Background="{StaticResource GoodSoftBrush}" Padding="10,4">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="6">' + sLineBreak +
    '                <Ellipse Width="6" Height="6" Fill="{StaticResource GoodBrush}" VerticalAlignment="Center" />' + sLineBreak +
    '                <TextBlock Text="Online" Style="{StaticResource PillText}" Foreground="{StaticResource GoodBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Border>' + sLineBreak +
    '            <Button Style="{StaticResource Primary}" Padding="14,7" x:Name="_rw1">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="6"><FontIcon Glyph="" FontSize="11" /><TextBlock x:Name="ResolveText" Text="Resolve" /></StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '' + sLineBreak +
    '        <ScrollViewer x:Name="MessageScroller" Grid.Row="1" Padding="20,16">' + sLineBreak +
    '          <StackPanel>' + sLineBreak +
    '            <ItemsControl x:Name="MessageList">' + sLineBreak +
    '              <ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '                <TransitionCollection>' + sLineBreak +
    '                  <EntranceThemeTransition FromVerticalOffset="16" />' + sLineBreak +
    '                  <AddDeleteThemeTransition />' + sLineBreak +
    '                </TransitionCollection>' + sLineBreak +
    '              </ItemsControl.ItemContainerTransitions>' + sLineBreak +
    '              <ItemsControl.ItemTemplate>' + sLineBreak +
    '                <DataTemplate>' + sLineBreak +
    '                  <Grid Margin="0,0,0,12">' + sLineBreak +
    '                    ' + sLineBreak +
    '                    <StackPanel HorizontalAlignment="Left" MaxWidth="520" Spacing="3" Visibility="{Binding Theirs, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                      <Border Background="{StaticResource FieldBrush}" CornerRadius="16,16,16,4" Padding="14,10">' + sLineBreak +
    '                        <TextBlock Text="{Binding Text}" TextWrapping="Wrap" FontSize="13.5" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                      <TextBlock Text="{Binding Time}" FontSize="10.5" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                    ' + sLineBreak +
    '                    <StackPanel HorizontalAlignment="Right" MaxWidth="520" Spacing="3" Visibility="{Binding Mine, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                      <Border Background="{StaticResource Accent}" CornerRadius="16,16,4,16" Padding="14,10">' + sLineBreak +
    '                        <TextBlock Text="{Binding Text}" TextWrapping="Wrap" FontSize="13.5" Foreground="{StaticResource OnAccent}" />' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                      <TextBlock Text="{Binding Time}" FontSize="10.5" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                    ' + sLineBreak +
    '                    <StackPanel HorizontalAlignment="Right" MaxWidth="520" Spacing="3" Visibility="{Binding Note, Converter={StaticResource BoolToVisibility}}">' + sLineBreak +
    '                      <Border Background="{StaticResource WarmSoftBrush}" BorderBrush="{StaticResource WarmBrush}" BorderThickness="1" CornerRadius="14" Padding="14,10">' + sLineBreak +
    '                        <StackPanel Spacing="4">' + sLineBreak +
    '                          <TextBlock Text="INTERNAL NOTE" FontSize="10" FontWeight="SemiBold" CharacterSpacing="80" Foreground="{StaticResource WarmBrush}" />' + sLineBreak +
    '                          <TextBlock Text="{Binding Text}" TextWrapping="Wrap" FontSize="13" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '                        </StackPanel>' + sLineBreak +
    '                      </Border>' + sLineBreak +
    '                      <TextBlock Text="{Binding Time}" FontSize="10.5" HorizontalAlignment="Right" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '                    </StackPanel>' + sLineBreak +
    '                  </Grid>' + sLineBreak +
    '                </DataTemplate>' + sLineBreak +
    '              </ItemsControl.ItemTemplate>' + sLineBreak +
    '            </ItemsControl>' + sLineBreak +
    '            ' + sLineBreak +
    '            <Border x:Name="TypingBubble" HorizontalAlignment="Left" Background="{StaticResource FieldBrush}" CornerRadius="16,16,16,4" Padding="14,12" Visibility="Collapsed">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="5">' + sLineBreak +
    '                <Ellipse x:Name="Dot1" Width="7" Height="7" Fill="{StaticResource MutedBrush}" />' + sLineBreak +
    '                <Ellipse x:Name="Dot2" Width="7" Height="7" Fill="{StaticResource MutedBrush}" />' + sLineBreak +
    '                <Ellipse x:Name="Dot3" Width="7" Height="7" Fill="{StaticResource MutedBrush}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '        </ScrollViewer>' + sLineBreak +
    '' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border Grid.Row="2" Margin="14,0,14,14" Style="{StaticResource Field}" Padding="8">' + sLineBreak +
    '          <Grid RowSpacing="6" ColumnSpacing="8">' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="2">' + sLineBreak +
    '              <ToggleButton x:Name="ReplyMode" Content="Reply" Style="{StaticResource Segment}" Tag="0" IsChecked="True" />' + sLineBreak +
    '              <ToggleButton x:Name="NoteMode" Content="Internal note" Style="{StaticResource Segment}" Tag="1" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock Grid.Column="1" Text="Enter sends" FontSize="11" VerticalAlignment="Center" Foreground="{StaticResource FaintBrush}" />' + sLineBreak +
    '            <TextBox x:Name="ComposeBox" Grid.Row="1" BorderThickness="0" Background="Transparent" PlaceholderText="Write a reply..." AutomationProperties.Name="Message" />' + sLineBreak +
    '            <Button Grid.Row="1" Grid.Column="1" Style="{StaticResource Primary}" Padding="14,8" x:Name="_rw2">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="8"><FontIcon Glyph="" FontSize="12" /><TextBlock Text="Send" /></StackPanel>' + sLineBreak +
    '            </Button>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:ListCard:TWinUIBorder;F:UnreadText:TWinUITextBlock;F:FilterBox:TWinUITextBox;F:ShowAll:TWinUIToggleButton;F:ShowUnread:TWinUIToggleButton;F:ShowOpen:TWinUIToggleButton;F:ThreadList:TWinUIListView;F:' +
    'ThreadCard:TWinUIBorder;F:PersonInitials:TWinUITextBlock;F:PersonName:TWinUITextBlock;F:PersonCompany:TWinUITextBlock;F:ResolveText:TWinUITextBlock;F:MessageScroller:TWinUIScrollViewer;F:MessageList:T' +
    'WinUIItemsControl;F:TypingBubble:TWinUIBorder;F:Dot1:TWinUIEllipse;F:Dot2:TWinUIEllipse;F:Dot3:TWinUIEllipse;F:ReplyMode:TWinUIToggleButton;F:NoteMode:TWinUIToggleButton;F:ComposeBox:TWinUITextBox;E:C' +
    'omposeBox.KeyDown=ComposeKeyDown;E:FilterBox.TextChanged=FilterChanged;E:NoteMode.Click=ModeClick;E:ReplyMode.Click=ModeClick;E:ShowAll.Click=ShowClick;E:ShowOpen.Click=ShowClick;E:ShowUnread.Click=Sh' +
    'owClick;E:ThreadList.SelectionChanged=ThreadChanged;E:_rw1.Click=ResolveClick;E:_rw2.Click=SendClick';
  {$ENDIF}

constructor TConversationsPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'ConversationsPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TConversationsPageBase.WireXaml;
begin
  // x:Name elements
  ListCard := FindElement<TWinUIBorder>('ListCard');
  UnreadText := FindElement<TWinUITextBlock>('UnreadText');
  FilterBox := FindElement<TWinUITextBox>('FilterBox');
  ShowAll := FindElement<TWinUIToggleButton>('ShowAll');
  ShowUnread := FindElement<TWinUIToggleButton>('ShowUnread');
  ShowOpen := FindElement<TWinUIToggleButton>('ShowOpen');
  ThreadList := FindElement<TWinUIListView>('ThreadList');
  ThreadCard := FindElement<TWinUIBorder>('ThreadCard');
  PersonInitials := FindElement<TWinUITextBlock>('PersonInitials');
  PersonName := FindElement<TWinUITextBlock>('PersonName');
  PersonCompany := FindElement<TWinUITextBlock>('PersonCompany');
  ResolveText := FindElement<TWinUITextBlock>('ResolveText');
  MessageScroller := FindElement<TWinUIScrollViewer>('MessageScroller');
  MessageList := FindElement<TWinUIItemsControl>('MessageList');
  TypingBubble := FindElement<TWinUIBorder>('TypingBubble');
  Dot1 := FindElement<TWinUIEllipse>('Dot1');
  Dot2 := FindElement<TWinUIEllipse>('Dot2');
  Dot3 := FindElement<TWinUIEllipse>('Dot3');
  ReplyMode := FindElement<TWinUIToggleButton>('ReplyMode');
  NoteMode := FindElement<TWinUIToggleButton>('NoteMode');
  ComposeBox := FindElement<TWinUITextBox>('ComposeBox');
  // Event wiring
  // ConversationsPage.xaml(242): TextChanged="FilterChanged"
  FilterBox.OnTextChanged := TWinUITextChangedEventHandler(PublishedMethod('FilterChanged'));
  // ConversationsPage.xaml(246): Click="ShowClick"
  ShowAll.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ShowClick'));
  // ConversationsPage.xaml(247): Click="ShowClick"
  ShowUnread.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ShowClick'));
  // ConversationsPage.xaml(248): Click="ShowClick"
  ShowOpen.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ShowClick'));
  // ConversationsPage.xaml(251): SelectionChanged="ThreadChanged"
  ThreadList.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('ThreadChanged'));
  // ConversationsPage.xaml(318): Click="ResolveClick"
  FindElement<TWinUIButton>('_rw1').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ResolveClick'));
  // ConversationsPage.xaml(387): Click="ModeClick"
  ReplyMode.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ModeClick'));
  // ConversationsPage.xaml(388): Click="ModeClick"
  NoteMode.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ModeClick'));
  // ConversationsPage.xaml(391): KeyDown="ComposeKeyDown"
  ComposeBox.OnKeyDown := TWinUIKeyRoutedEventHandler(PublishedMethod('ComposeKeyDown'));
  // ConversationsPage.xaml(393): Click="SendClick"
  FindElement<TWinUIButton>('_rw2').Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SendClick'));
end;

{$IFDEF DEBUG}
// Hot reload: ConversationsPage.xaml edited in the IDE while the app runs
procedure TConversationsPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
