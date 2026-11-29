unit ExercisesPage.Xaml;

{
  TExercisesPageBase: base class of the page TExercisesPage, generated from ExercisesPage.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change ExercisesPage.xaml or the published handlers of TExercisesPage
  in ExercisesPage.pas; the build regenerates this unit.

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
  TExercisesPageBase = class(TWinUIXamlPage)
  protected
    Header: TWinUIGrid;               // ExercisesPage.xaml(217) <Grid>
    CountText: TWinUITextBlock;       // ExercisesPage.xaml(224) <TextBlock>
    SearchBox: TWinUITextBox;         // ExercisesPage.xaml(226) <TextBox>
    AreaStrip: TWinUIStackPanel;      // ExercisesPage.xaml(230) <StackPanel>
    Area0: TWinUIToggleButton;        // ExercisesPage.xaml(231) <ToggleButton>
    Area1: TWinUIToggleButton;        // ExercisesPage.xaml(232) <ToggleButton>
    Area2: TWinUIToggleButton;        // ExercisesPage.xaml(233) <ToggleButton>
    Area3: TWinUIToggleButton;        // ExercisesPage.xaml(234) <ToggleButton>
    Area4: TWinUIToggleButton;        // ExercisesPage.xaml(235) <ToggleButton>
    Area5: TWinUIToggleButton;        // ExercisesPage.xaml(236) <ToggleButton>
    Area6: TWinUIToggleButton;        // ExercisesPage.xaml(237) <ToggleButton>
    Area7: TWinUIToggleButton;        // ExercisesPage.xaml(238) <ToggleButton>
    ExerciseGrid: TWinUIGridView;     // ExercisesPage.xaml(246) <GridView>
    DetailPanel: TWinUIBorder;        // ExercisesPage.xaml(288) <Border>
    DetailGlyph: TWinUIFontIcon;      // ExercisesPage.xaml(292) <FontIcon>
    DetailLevel: TWinUITextBlock;     // ExercisesPage.xaml(295) <TextBlock>
    DetailName: TWinUITextBlock;      // ExercisesPage.xaml(299) <TextBlock>
    DetailDose: TWinUITextBlock;      // ExercisesPage.xaml(300) <TextBlock>
    DetailText: TWinUITextBlock;      // ExercisesPage.xaml(302) <TextBlock>
    DetailAssigned: TWinUITextBlock;  // ExercisesPage.xaml(306) <TextBlock>
    AssignBox: TWinUIComboBox;        // ExercisesPage.xaml(309) <ComboBox>
    AssignButton: TWinUIButton;       // ExercisesPage.xaml(310) <Button>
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
  // ExercisesPage.xaml(1): the page; event attributes became the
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
    '  <Grid RowSpacing="14" Padding="0,2,0,0">' + sLineBreak +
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
    '        <TextBlock Style="{StaticResource PageTitle}" Text="Exercise library" />' + sLineBreak +
    '        <TextBlock x:Name="CountText" Style="{StaticResource Label}" FontSize="14" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <TextBox x:Name="SearchBox" Grid.Column="1" Width="280" VerticalAlignment="Center" CornerRadius="12" PlaceholderText="Find an exercise" AutomationProperties.Name="Find an exercise" />' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    <StackPanel x:Name="AreaStrip" Grid.Row="1" Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '        <ToggleButton x:Name="Area0" Style="{StaticResource Chip}" Tag="All" Content="All" />' + sLineBreak +
    '        <ToggleButton x:Name="Area1" Style="{StaticResource Chip}" Tag="Knee" Content="Knee" />' + sLineBreak +
    '        <ToggleButton x:Name="Area2" Style="{StaticResource Chip}" Tag="Shoulder" Content="Shoulder" />' + sLineBreak +
    '        <ToggleButton x:Name="Area3" Style="{StaticResource Chip}" Tag="Spine" Content="Spine" />' + sLineBreak +
    '        <ToggleButton x:Name="Area4" Style="{StaticResource Chip}" Tag="Hip" Content="Hip" />' + sLineBreak +
    '        <ToggleButton x:Name="Area5" Style="{StaticResource Chip}" Tag="Ankle" Content="Ankle" />' + sLineBreak +
    '        <ToggleButton x:Name="Area6" Style="{StaticResource Chip}" Tag="Neck" Content="Neck" />' + sLineBreak +
    '        <ToggleButton x:Name="Area7" Style="{StaticResource Chip}" Tag="Balance" Content="Balance" />' + sLineBreak +
    '    </StackPanel>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid Grid.Row="2" ColumnSpacing="16">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '      <GridView x:Name="ExerciseGrid" SelectionMode="Single" IsItemClickEnabled="True" Padding="0,0,0,12" AutomationProperties.Name="Exercises">' + sLineBreak +
    '        <GridView.ItemContainerStyle>' + sLineBreak +
    '          <Style TargetType="GridViewItem">' + sLineBreak +
    '            <Setter Property="Margin" Value="0,0,16,16" />' + sLineBreak +
    '          </Style>' + sLineBreak +
    '        </GridView.ItemContainerStyle>' + sLineBreak +
    '        <GridView.ItemTemplate>' + sLineBreak +
    '          <DataTemplate>' + sLineBreak +
    '            <Border Width="252" Height="184" CornerRadius="20" Padding="18,16" Background="{StaticResource GlassBrush}" BorderBrush="{StaticResource GlassRimBrush}" BorderThickness="1">' + sLineBreak +
    '              <Grid RowSpacing="8">' + sLineBreak +
    '                <Grid.RowDefinitions>' + sLineBreak +
    '                  <RowDefinition Height="Auto" />' + sLineBreak +
    '                  <RowDefinition Height="Auto" />' + sLineBreak +
    '                  <RowDefinition Height="*" />' + sLineBreak +
    '                  <RowDefinition Height="Auto" />' + sLineBreak +
    '                </Grid.RowDefinitions>' + sLineBreak +
    '                <Grid>' + sLineBreak +
    '                  <Border Width="38" Height="38" CornerRadius="12" Background="{StaticResource AccentSoft}" HorizontalAlignment="Left">' + sLineBreak +
    '                    <FontIcon Glyph="{Binding Glyph}" FontSize="16" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                  <Border CornerRadius="10" Padding="9,3" Background="{StaticResource Ink14}" HorizontalAlignment="Right" VerticalAlignment="Top">' + sLineBreak +
    '                    <TextBlock Text="{Binding Area}" FontSize="11" FontWeight="SemiBold" Foreground="{StaticResource InkCC}" />' + sLineBreak +
    '                  </Border>' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '                <StackPanel Grid.Row="1">' + sLineBreak +
    '                  <TextBlock Text="{Binding Name}" FontSize="15" FontWeight="SemiBold" Foreground="{StaticResource InkF2}" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                  <TextBlock Text="{Binding Dose}" FontSize="12" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '                <TextBlock Grid.Row="2" Text="{Binding Description}" FontSize="12" Foreground="{StaticResource Ink99}" TextWrapping="Wrap" MaxLines="2" TextTrimming="CharacterEllipsis" />' + sLineBreak +
    '                <Grid Grid.Row="3">' + sLineBreak +
    '                  <TextBlock Text="{Binding LevelText}" FontSize="11" Foreground="{StaticResource Ink80}" />' + sLineBreak +
    '                  <TextBlock Text="{Binding AssignedText}" FontSize="11" Foreground="{StaticResource Ink80}" HorizontalAlignment="Right" />' + sLineBreak +
    '                </Grid>' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </DataTemplate>' + sLineBreak +
    '        </GridView.ItemTemplate>' + sLineBreak +
    '      </GridView>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="DetailPanel" Grid.Column="1" Width="320" Style="{StaticResource Glass}" Background="{StaticResource GlassStrongBrush}" VerticalAlignment="Top">' + sLineBreak +
    '        <StackPanel Spacing="14">' + sLineBreak +
    '          <Grid>' + sLineBreak +
    '            <Border Width="52" Height="52" CornerRadius="16" Background="{StaticResource AccentGradient}" HorizontalAlignment="Left">' + sLineBreak +
    '              <FontIcon x:Name="DetailGlyph" FontSize="22" Foreground="#FFFFFF" Glyph="" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '            <Border Style="{StaticResource Pill}" Background="{StaticResource Ink14}" HorizontalAlignment="Right" VerticalAlignment="Top">' + sLineBreak +
    '              <TextBlock x:Name="DetailLevel" Style="{StaticResource PillText}" Foreground="{StaticResource InkCC}" />' + sLineBreak +
    '            </Border>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '          <StackPanel Spacing="2">' + sLineBreak +
    '            <TextBlock x:Name="DetailName" FontSize="20" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" TextWrapping="Wrap" />' + sLineBreak +
    '            <TextBlock x:Name="DetailDose" FontSize="13" Foreground="{StaticResource AccentLight}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '          <TextBlock x:Name="DetailText" Style="{StaticResource Label}" TextWrapping="Wrap" />' + sLineBreak +
    '          <Border Style="{StaticResource Inner}">' + sLineBreak +
    '            <StackPanel Spacing="4">' + sLineBreak +
    '              <TextBlock Style="{StaticResource Caption}" Text="Assigned to" />' + sLineBreak +
    '              <TextBlock x:Name="DetailAssigned" FontSize="15" FontWeight="SemiBold" Foreground="{StaticResource TextBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <ComboBox x:Name="AssignBox" Header="Assign to a patient" HorizontalAlignment="Stretch" PlaceholderText="Choose a patient" />' + sLineBreak +
    '          <Button x:Name="AssignButton" Style="{StaticResource Primary}" HorizontalAlignment="Stretch">' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '              <FontIcon Glyph="" FontSize="13" />' + sLineBreak +
    '              <TextBlock Text="Assign" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Button>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '  </Grid>' + sLineBreak +
    '</Page>';
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Header:TWinUIGrid;F:CountText:TWinUITextBlock;F:SearchBox:TWinUITextBox;F:AreaStrip:TWinUIStackPanel;F:Area0:TWinUIToggleButton;F:Area1:TWinUIToggleButton;F:Area2:TWinUIToggleButton;F:Area3:TWinUITo' +
    'ggleButton;F:Area4:TWinUIToggleButton;F:Area5:TWinUIToggleButton;F:Area6:TWinUIToggleButton;F:Area7:TWinUIToggleButton;F:ExerciseGrid:TWinUIGridView;F:DetailPanel:TWinUIBorder;F:DetailGlyph:TWinUIFont' +
    'Icon;F:DetailLevel:TWinUITextBlock;F:DetailName:TWinUITextBlock;F:DetailDose:TWinUITextBlock;F:DetailText:TWinUITextBlock;F:DetailAssigned:TWinUITextBlock;F:AssignBox:TWinUIComboBox;F:AssignButton:TWi' +
    'nUIButton;E:Area0.Click=AreaClick;E:Area1.Click=AreaClick;E:Area2.Click=AreaClick;E:Area3.Click=AreaClick;E:Area4.Click=AreaClick;E:Area5.Click=AreaClick;E:Area6.Click=AreaClick;E:Area7.Click=AreaClic' +
    'k;E:AssignButton.Click=AssignClick;E:ExerciseGrid.ItemClick=ExerciseClick;E:SearchBox.TextChanged=SearchChanged';
  {$ENDIF}

constructor TExercisesPageBase.Create;
begin
  inherited CreateFromXaml(PageXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'ExercisesPage.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TExercisesPageBase.WireXaml;
begin
  // x:Name elements
  Header := FindElement<TWinUIGrid>('Header');
  CountText := FindElement<TWinUITextBlock>('CountText');
  SearchBox := FindElement<TWinUITextBox>('SearchBox');
  AreaStrip := FindElement<TWinUIStackPanel>('AreaStrip');
  Area0 := FindElement<TWinUIToggleButton>('Area0');
  Area1 := FindElement<TWinUIToggleButton>('Area1');
  Area2 := FindElement<TWinUIToggleButton>('Area2');
  Area3 := FindElement<TWinUIToggleButton>('Area3');
  Area4 := FindElement<TWinUIToggleButton>('Area4');
  Area5 := FindElement<TWinUIToggleButton>('Area5');
  Area6 := FindElement<TWinUIToggleButton>('Area6');
  Area7 := FindElement<TWinUIToggleButton>('Area7');
  ExerciseGrid := FindElement<TWinUIGridView>('ExerciseGrid');
  DetailPanel := FindElement<TWinUIBorder>('DetailPanel');
  DetailGlyph := FindElement<TWinUIFontIcon>('DetailGlyph');
  DetailLevel := FindElement<TWinUITextBlock>('DetailLevel');
  DetailName := FindElement<TWinUITextBlock>('DetailName');
  DetailDose := FindElement<TWinUITextBlock>('DetailDose');
  DetailText := FindElement<TWinUITextBlock>('DetailText');
  DetailAssigned := FindElement<TWinUITextBlock>('DetailAssigned');
  AssignBox := FindElement<TWinUIComboBox>('AssignBox');
  AssignButton := FindElement<TWinUIButton>('AssignButton');
  // Event wiring
  // ExercisesPage.xaml(226): TextChanged="SearchChanged"
  SearchBox.OnTextChanged := TWinUITextChangedEventHandler(PublishedMethod('SearchChanged'));
  // ExercisesPage.xaml(231): Click="AreaClick"
  Area0.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(232): Click="AreaClick"
  Area1.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(233): Click="AreaClick"
  Area2.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(234): Click="AreaClick"
  Area3.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(235): Click="AreaClick"
  Area4.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(236): Click="AreaClick"
  Area5.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(237): Click="AreaClick"
  Area6.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(238): Click="AreaClick"
  Area7.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AreaClick'));
  // ExercisesPage.xaml(246): ItemClick="ExerciseClick"
  ExerciseGrid.OnItemClick := TWinUIItemClickEventHandler(PublishedMethod('ExerciseClick'));
  // ExercisesPage.xaml(310): Click="AssignClick"
  AssignButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('AssignClick'));
end;

{$IFDEF DEBUG}
// Hot reload: ExercisesPage.xaml edited in the IDE while the app runs
procedure TExercisesPageBase.ReloadXaml(const AXaml: string);
begin
  ReplaceXaml(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
