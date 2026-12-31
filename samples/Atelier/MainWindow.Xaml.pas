unit MainWindow.Xaml;

{
  TMainWindowBase: base class of TMainWindow, generated from MainWindow.xaml
  by RADWinUI XamlCodeGen 0.5 (tools/XamlCodeGen).

  DO NOT EDIT. Change MainWindow.xaml or the published handlers of TMainWindow
  in MainWindow.pas; the build regenerates this unit.

  Fields      one per x:Name element, in XAML order
  Create      window settings, content, fields, event wiring
  Comments    name the XAML line each item comes from
}

interface

uses
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Styler,
  RADWinUI.Forms;

type
  // Published handlers of the descendant are found by name (MethodAddress)
  {$M+}
  TMainWindowBase = class(TWinUIWindow)
  protected
    Root: TWinUIGrid;                    // MainWindow.xaml(14) <Grid>
    ThemeBox: TWinUIComboBox;            // MainWindow.xaml(62) <ComboBox>
    PresetBox: TWinUIComboBox;           // MainWindow.xaml(63) <ComboBox>
    AccentSwitch: TWinUIToggleSwitch;    // MainWindow.xaml(74) <ToggleSwitch>
    RoseSwatch: TWinUIButton;            // MainWindow.xaml(76) <Button>
    ClaySwatch: TWinUIButton;            // MainWindow.xaml(77) <Button>
    HoneySwatch: TWinUIButton;           // MainWindow.xaml(78) <Button>
    SageSwatch: TWinUIButton;            // MainWindow.xaml(79) <Button>
    TealSwatch: TWinUIButton;            // MainWindow.xaml(80) <Button>
    IndigoSwatch: TWinUIButton;          // MainWindow.xaml(81) <Button>
    BackdropBox: TWinUIComboBox;         // MainWindow.xaml(86) <ComboBox>
    CornerBox: TWinUIComboBox;           // MainWindow.xaml(95) <ComboBox>
    DensityBox: TWinUIComboBox;          // MainWindow.xaml(103) <ComboBox>
    TitleBarSwitch: TWinUIToggleSwitch;  // MainWindow.xaml(107) <ToggleSwitch>
    StatusText: TWinUITextBlock;         // MainWindow.xaml(242) <TextBlock>
    AppStyler: TWinUIStyler;             // MainWindow.xaml(247) <Styler>
    AtelierStyle: TWinUIStyleBook;       // MainWindow.xaml(250) <StyleBook>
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
  // MainWindow.xaml(14): the content element; event attributes became the
  // wiring below, x:DataType and RADWinUI attributes are removed
  ContentXaml =
    '<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:ns2="using:RADWinUI.Controls" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" x:Name="Root" Background="{ThemeResou' +
    'rce StylerBaseBrush}">' + sLineBreak +
    '    <Grid.RowDefinitions>' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '      <RowDefinition Height="*" />' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '    </Grid.RowDefinitions>' + sLineBreak +
    '    <Grid.ColumnDefinitions>' + sLineBreak +
    '      <ColumnDefinition Width="320" />' + sLineBreak +
    '      <ColumnDefinition Width="*" />' + sLineBreak +
    '    </Grid.ColumnDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Ellipse Grid.Row="0" Grid.RowSpan="3" Grid.Column="1" Width="760" Height="760" Opacity="0.30" HorizontalAlignment="Right" VerticalAlignment="Top" Margin="0,-300,-260,0" IsHitTestVisible="False">' + sLineBreak +
    '      <Ellipse.Fill>' + sLineBreak +
    '        <RadialGradientBrush>' + sLineBreak +
    '          <GradientStop Color="{ThemeResource StylerGradientFromColor}" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#00808080" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '      </Ellipse.Fill>' + sLineBreak +
    '    </Ellipse>' + sLineBreak +
    '    <Ellipse Grid.Row="0" Grid.RowSpan="3" Grid.Column="1" Width="680" Height="680" Opacity="0.22" HorizontalAlignment="Left" VerticalAlignment="Bottom" Margin="-200,0,0,-320" IsHitTestVisible="False"' +
    '>' + sLineBreak +
    '      <Ellipse.Fill>' + sLineBreak +
    '        <RadialGradientBrush>' + sLineBreak +
    '          <GradientStop Color="{ThemeResource StylerGradientToColor}" Offset="0" />' + sLineBreak +
    '          <GradientStop Color="#00808080" Offset="1" />' + sLineBreak +
    '        </RadialGradientBrush>' + sLineBreak +
    '      </Ellipse.Fill>' + sLineBreak +
    '    </Ellipse>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Grid Grid.Row="0" Grid.ColumnSpan="2" Padding="28,20,28,16" ColumnSpacing="16">' + sLineBreak +
    '      <Grid.ColumnDefinitions>' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '        <ColumnDefinition Width="*" />' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '        <ColumnDefinition Width="Auto" />' + sLineBreak +
    '      </Grid.ColumnDefinitions>' + sLineBreak +
    '      <StackPanel Orientation="Horizontal" Spacing="12" VerticalAlignment="Center">' + sLineBreak +
    '        <Border Width="40" Height="40" CornerRadius="12" Background="{ThemeResource StylerAccentGradientBrush}">' + sLineBreak +
    '          <FontIcon Glyph="" FontSize="20" Foreground="{ThemeResource StylerOnAccentBrush}" />' + sLineBreak +
    '        </Border>' + sLineBreak +
    '        <StackPanel VerticalAlignment="Center">' + sLineBreak +
    '          <TextBlock Text="Atelier" FontSize="22" FontWeight="SemiBold" Foreground="{ThemeResource StylerTextBrush}" />' + sLineBreak +
    '          <TextBlock Text="One Styler, the whole app" FontSize="12" Foreground="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '      <ComboBox x:Name="ThemeBox" Grid.Column="2" Header="Theme" MinWidth="170" AutomationProperties.Name="Theme" />' + sLineBreak +
    '      <ComboBox x:Name="PresetBox" Grid.Column="3" Header="Style" MinWidth="200" AutomationProperties.Name="Style" />' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Border Grid.Row="1" Margin="28,0,0,0" CornerRadius="{ThemeResource StylerCardCornerRadius}" Background="{ThemeResource StylerPanelBrush}" BorderBrush="{ThemeResource StylerLineBrush}" BorderThick' +
    'ness="1">' + sLineBreak +
    '      <ScrollViewer>' + sLineBreak +
    '        <StackPanel Padding="20" Spacing="18">' + sLineBreak +
    '          <TextBlock Text="STYLE" FontSize="12" FontWeight="SemiBold" CharacterSpacing="80" Foreground="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '' + sLineBreak +
    '          <StackPanel Spacing="10">' + sLineBreak +
    '            <ToggleSwitch x:Name="AccentSwitch" Header="Accent" OffContent="Automatic" OnContent="Manual" />' + sLineBreak +
    '            <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '              <Button x:Name="RoseSwatch" Width="32" Height="32" Padding="0" CornerRadius="16" Background="#E11D48" BorderBrush="{ThemeResource StylerLineBrush}" ToolTipService.ToolTip="Rose" Automati' +
    'onProperties.Name="Rose" />' + sLineBreak +
    '              <Button x:Name="ClaySwatch" Width="32" Height="32" Padding="0" CornerRadius="16" Background="#C2410C" BorderBrush="{ThemeResource StylerLineBrush}" ToolTipService.ToolTip="Clay" Automati' +
    'onProperties.Name="Clay" />' + sLineBreak +
    '              <Button x:Name="HoneySwatch" Width="32" Height="32" Padding="0" CornerRadius="16" Background="#D97706" BorderBrush="{ThemeResource StylerLineBrush}" ToolTipService.ToolTip="Honey" Automa' +
    'tionProperties.Name="Honey" />' + sLineBreak +
    '              <Button x:Name="SageSwatch" Width="32" Height="32" Padding="0" CornerRadius="16" Background="#4D7C0F" BorderBrush="{ThemeResource StylerLineBrush}" ToolTipService.ToolTip="Sage" Automati' +
    'onProperties.Name="Sage" />' + sLineBreak +
    '              <Button x:Name="TealSwatch" Width="32" Height="32" Padding="0" CornerRadius="16" Background="#0F766E" BorderBrush="{ThemeResource StylerLineBrush}" ToolTipService.ToolTip="Teal" Automati' +
    'onProperties.Name="Teal" />' + sLineBreak +
    '              <Button x:Name="IndigoSwatch" Width="32" Height="32" Padding="0" CornerRadius="16" Background="#4F46E5" BorderBrush="{ThemeResource StylerLineBrush}" ToolTipService.ToolTip="Indigo" Auto' +
    'mationProperties.Name="Indigo" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <TextBlock Text="Automatic takes the style''s own accent, and under Fluent the Windows accent." TextWrapping="Wrap" FontSize="12" Foreground="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '          </StackPanel>' + sLineBreak +
    '' + sLineBreak +
    '          <ComboBox x:Name="BackdropBox" Header="Backdrop" HorizontalAlignment="Stretch" SelectedIndex="0">' + sLineBreak +
    '            <ComboBoxItem Content="Default" />' + sLineBreak +
    '            <ComboBoxItem Content="None" />' + sLineBreak +
    '            <ComboBoxItem Content="Mica" />' + sLineBreak +
    '            <ComboBoxItem Content="Mica Alt" />' + sLineBreak +
    '            <ComboBoxItem Content="Acrylic" />' + sLineBreak +
    '          </ComboBox>' + sLineBreak +
    '          <TextBlock Text="Shows through the window background. Try it in the Dark or Light theme with Mica or Acrylic." TextWrapping="Wrap" FontSize="12" Margin="0,-10,0,0" Foreground="{ThemeResource' +
    ' StylerMutedBrush}" />' + sLineBreak +
    '          <ComboBox x:Name="CornerBox" Header="Corners" HorizontalAlignment="Stretch" SelectedIndex="0">' + sLineBreak +
    '            <ComboBoxItem Content="Default" />' + sLineBreak +
    '            <ComboBoxItem Content="Square" />' + sLineBreak +
    '            <ComboBoxItem Content="Rounded" />' + sLineBreak +
    '            <ComboBoxItem Content="Pill" />' + sLineBreak +
    '          </ComboBox>' + sLineBreak +
    '          <TextBlock Text="Rounds the buttons, boxes and cards. The Atelier style has corners of its own, so pick another style to try it." TextWrapping="Wrap" FontSize="12" Margin="0,-10,0,0" Foregro' +
    'und="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '          <ComboBox x:Name="DensityBox" Header="Density" HorizontalAlignment="Stretch" SelectedIndex="0">' + sLineBreak +
    '            <ComboBoxItem Content="Standard" />' + sLineBreak +
    '            <ComboBoxItem Content="Compact" />' + sLineBreak +
    '          </ComboBox>' + sLineBreak +
    '          <ToggleSwitch x:Name="TitleBarSwitch" Header="Styled title bar" IsOn="True" />' + sLineBreak +
    '          <TextBlock Text="Pick Atelier in the Style box for the StyleBook of this window. Your theme and style are kept for the next start." TextWrapping="Wrap" FontSize="12" Foreground="{ThemeResour' +
    'ce StylerMutedBrush}" />' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </ScrollViewer>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <ScrollViewer Grid.Row="1" Grid.Column="1">' + sLineBreak +
    '      <StackPanel Padding="24,0,28,24" Spacing="18" MaxWidth="900">' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border CornerRadius="{ThemeResource StylerCardCornerRadius}" Padding="28" Background="{ThemeResource StylerAccentGradientBrush}">' + sLineBreak +
    '          <Grid ColumnSpacing="20">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="Auto" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <StackPanel Spacing="6">' + sLineBreak +
    '              <TextBlock Text="Spring collection" FontSize="13" Foreground="{ThemeResource StylerOnAccentBrush}" Opacity="0.85" />' + sLineBreak +
    '              <TextBlock Text="Make it yours" FontSize="30" FontWeight="SemiBold" Foreground="{ThemeResource StylerOnAccentBrush}" />' + sLineBreak +
    '              <TextBlock Text="Every colour on this page comes from the Styler. Change the style, the theme or the accent and watch it all follow." TextWrapping="Wrap" MaxWidth="460" HorizontalAlignme' +
    'nt="Left" Foreground="{ThemeResource StylerOnAccentBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Column="1" VerticalAlignment="Center" Spacing="4">' + sLineBreak +
    '              <TextBlock Text="128" FontSize="40" FontWeight="Bold" HorizontalAlignment="Right" Foreground="{ThemeResource StylerOnAccentBrush}" />' + sLineBreak +
    '              <TextBlock Text="pieces in stock" FontSize="12" HorizontalAlignment="Right" Foreground="{ThemeResource StylerOnAccentBrush}" Opacity="0.85" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '' + sLineBreak +
    '        ' + sLineBreak +
    '        <Grid ColumnSpacing="14">' + sLineBreak +
    '          <Grid.ColumnDefinitions>' + sLineBreak +
    '            <ColumnDefinition Width="*" />' + sLineBreak +
    '            <ColumnDefinition Width="*" />' + sLineBreak +
    '            <ColumnDefinition Width="*" />' + sLineBreak +
    '          </Grid.ColumnDefinitions>' + sLineBreak +
    '          <Border CornerRadius="{ThemeResource StylerCardCornerRadius}" Padding="18" Background="{ThemeResource StylerCardBrush}" BorderBrush="{ThemeResource StylerLineBrush}" BorderThickness="1">' + sLineBreak +
    '            <StackPanel Spacing="6">' + sLineBreak +
    '              <Border Width="36" Height="36" CornerRadius="10" HorizontalAlignment="Left" Background="{ThemeResource StylerAccentSoftBrush}">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="16" Foreground="{ThemeResource StylerAccentTextBrush}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <TextBlock Text="Orders today" FontSize="12" Foreground="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '              <TextBlock Text="46" FontSize="26" FontWeight="SemiBold" Foreground="{ThemeResource StylerTextBrush}" />' + sLineBreak +
    '              <TextBlock Text="+12% on last week" FontSize="12" Foreground="{ThemeResource StylerGoodBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <Border Grid.Column="1" CornerRadius="{ThemeResource StylerCardCornerRadius}" Padding="18" Background="{ThemeResource StylerCardBrush}" BorderBrush="{ThemeResource StylerLineBrush}" BorderTh' +
    'ickness="1">' + sLineBreak +
    '            <StackPanel Spacing="6">' + sLineBreak +
    '              <Border Width="36" Height="36" CornerRadius="10" HorizontalAlignment="Left" Background="{ThemeResource StylerAccentSoftBrush}">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="16" Foreground="{ThemeResource StylerAccentTextBrush}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <TextBlock Text="Returns" FontSize="12" Foreground="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '              <TextBlock Text="3" FontSize="26" FontWeight="SemiBold" Foreground="{ThemeResource StylerTextBrush}" />' + sLineBreak +
    '              <TextBlock Text="Two wait for a refund" FontSize="12" Foreground="{ThemeResource StylerWarningBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '          <Border Grid.Column="2" CornerRadius="{ThemeResource StylerCardCornerRadius}" Padding="18" Background="{ThemeResource StylerCardBrush}" BorderBrush="{ThemeResource StylerLineBrush}" BorderTh' +
    'ickness="1">' + sLineBreak +
    '            <StackPanel Spacing="6">' + sLineBreak +
    '              <Border Width="36" Height="36" CornerRadius="10" HorizontalAlignment="Left" Background="{ThemeResource StylerAccentSoftBrush}">' + sLineBreak +
    '                <FontIcon Glyph="" FontSize="16" Foreground="{ThemeResource StylerAccentTextBrush}" />' + sLineBreak +
    '              </Border>' + sLineBreak +
    '              <TextBlock Text="Rating" FontSize="12" Foreground="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '              <TextBlock Text="4.8" FontSize="26" FontWeight="SemiBold" Foreground="{ThemeResource StylerTextBrush}" />' + sLineBreak +
    '              <TextBlock Text="From 312 reviews" FontSize="12" Foreground="{ThemeResource StylerInfoBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Border>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '' + sLineBreak +
    '        <InfoBar IsOpen="True" IsClosable="False" Severity="Informational" Title="Live" Message="These are WinUI''s own controls. The Styler recolours them through WinUI''s resources, with no template o' +
    'f its own." />' + sLineBreak +
    '' + sLineBreak +
    '        ' + sLineBreak +
    '        <Border CornerRadius="{ThemeResource StylerCardCornerRadius}" Padding="20" Background="{ThemeResource StylerCardBrush}" BorderBrush="{ThemeResource StylerLineBrush}" BorderThickness="1">' + sLineBreak +
    '          <Grid ColumnSpacing="28" RowSpacing="18">' + sLineBreak +
    '            <Grid.ColumnDefinitions>' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '              <ColumnDefinition Width="*" />' + sLineBreak +
    '            </Grid.ColumnDefinitions>' + sLineBreak +
    '            <Grid.RowDefinitions>' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '              <RowDefinition Height="Auto" />' + sLineBreak +
    '            </Grid.RowDefinitions>' + sLineBreak +
    '            <TextBlock Grid.ColumnSpan="2" Text="Controls" FontSize="16" FontWeight="SemiBold" Foreground="{ThemeResource StylerTextBrush}" />' + sLineBreak +
    '' + sLineBreak +
    '            <StackPanel Grid.Row="1" Spacing="12">' + sLineBreak +
    '              <StackPanel Orientation="Horizontal" Spacing="8">' + sLineBreak +
    '                <Button Content="Save draft" />' + sLineBreak +
    '                <Button Content="Publish" Style="{StaticResource AccentButtonStyle}" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '              <ToggleSwitch Header="Show on the shop front" IsOn="True" />' + sLineBreak +
    '              <CheckBox Content="Gift wrapping" IsChecked="True" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <RadioButtons Grid.Row="1" Grid.Column="1" Header="Delivery" SelectedIndex="1">' + sLineBreak +
    '              <RadioButton Content="Pick up in store" />' + sLineBreak +
    '              <RadioButton Content="Standard, 3 to 5 days" />' + sLineBreak +
    '              <RadioButton Content="Express, next day" />' + sLineBreak +
    '            </RadioButtons>' + sLineBreak +
    '' + sLineBreak +
    '            <StackPanel Grid.Row="2" Spacing="12">' + sLineBreak +
    '              <Slider Header="Discount" Minimum="0" Maximum="50" Value="20" StepFrequency="5" />' + sLineBreak +
    '              <StackPanel Spacing="6">' + sLineBreak +
    '                <TextBlock Text="Packing the order" FontSize="12" Foreground="{ThemeResource StylerMutedBrush}" />' + sLineBreak +
    '                <ProgressBar Value="64" Maximum="100" />' + sLineBreak +
    '              </StackPanel>' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Row="2" Grid.Column="1" Orientation="Horizontal" Spacing="14" VerticalAlignment="Center">' + sLineBreak +
    '              <ProgressRing IsActive="True" Width="36" Height="36" AutomationProperties.Name="Syncing" />' + sLineBreak +
    '              <TextBlock Text="Syncing the catalogue" VerticalAlignment="Center" Foreground="{ThemeResource StylerTextBrush}" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '' + sLineBreak +
    '            <StackPanel Grid.Row="3" Spacing="12">' + sLineBreak +
    '              <TextBox Header="Customer" PlaceholderText="Name or e-mail" />' + sLineBreak +
    '              <CalendarDatePicker Header="Ship on" PlaceholderText="Choose a date" HorizontalAlignment="Stretch" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '            <StackPanel Grid.Row="3" Grid.Column="1" Spacing="12">' + sLineBreak +
    '              <ComboBox Header="Size" SelectedIndex="1" HorizontalAlignment="Stretch">' + sLineBreak +
    '                <ComboBoxItem Content="Small" />' + sLineBreak +
    '                <ComboBoxItem Content="Medium" />' + sLineBreak +
    '                <ComboBoxItem Content="Large" />' + sLineBreak +
    '              </ComboBox>' + sLineBreak +
    '              <HyperlinkButton Content="See the size guide" />' + sLineBreak +
    '            </StackPanel>' + sLineBreak +
    '          </Grid>' + sLineBreak +
    '        </Border>' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </ScrollViewer>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Border Grid.Row="2" Grid.ColumnSpan="2" Padding="28,10" Background="{ThemeResource StylerPanelBrush}" BorderBrush="{ThemeResource StylerLineBrush}" BorderThickness="0,1,0,0">' + sLineBreak +
    '      <StackPanel Orientation="Horizontal" Spacing="10">' + sLineBreak +
    '        <Ellipse Width="10" Height="10" Fill="{ThemeResource StylerAccentBrush}" VerticalAlignment="Center" />' + sLineBreak +
    '        <TextBlock x:Name="StatusText" Text="Fluent" FontSize="12" Foreground="{ThemeResource StylerMutedBrush}" VerticalAlignment="Center" />' + sLineBreak +
    '      </StackPanel>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <ns2:Styler x:Name="AppStyler" Theme="SystemDefault" Preset="Fluent" StyleBook="AtelierStyle" ThemePicker="ThemeBox" PresetPicker="PresetBox" RememberChoice="True" StyledTitleBar="True" />' + sLineBreak +
    '    <ns2:StyleBook x:Name="AtelierStyle" Title="Atelier" AccentLight="#B4532A" AccentDark="#F2A57E" BaseLight="#FAF6F1" BaseDark="#1B1613" TintSurfaces="True" GradientFrom="#C2410C" GradientTo="#E8A33' +
    'D" Glow1="#F97316" Glow2="#E8A33D" Glow3="#B4532A" CornerSize="10" />' + sLineBreak +
    '  </Grid>' + sLineBreak;
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Root:TWinUIGrid;F:ThemeBox:TWinUIComboBox;F:PresetBox:TWinUIComboBox;F:AccentSwitch:TWinUIToggleSwitch;F:RoseSwatch:TWinUIButton;F:ClaySwatch:TWinUIButton;F:HoneySwatch:TWinUIButton;F:SageSwatch:TWi' +
    'nUIButton;F:TealSwatch:TWinUIButton;F:IndigoSwatch:TWinUIButton;F:BackdropBox:TWinUIComboBox;F:CornerBox:TWinUIComboBox;F:DensityBox:TWinUIComboBox;F:TitleBarSwitch:TWinUIToggleSwitch;F:StatusText:TWi' +
    'nUITextBlock;F:AppStyler:TWinUIStyler;F:AtelierStyle:TWinUIStyleBook;E:AccentSwitch.Toggled=AccentToggled;E:AppStyler.StyleChanged=StyleChanged;E:BackdropBox.SelectionChanged=BackdropChanged;E:ClaySwa' +
    'tch.Click=SwatchClick;E:CornerBox.SelectionChanged=CornerChanged;E:DensityBox.SelectionChanged=DensityChanged;E:HoneySwatch.Click=SwatchClick;E:IndigoSwatch.Click=SwatchClick;E:RoseSwatch.Click=Swatch' +
    'Click;E:SageSwatch.Click=SwatchClick;E:TealSwatch.Click=SwatchClick;E:TitleBarSwitch.Toggled=TitleBarToggled';
  {$ENDIF}

constructor TMainWindowBase.Create;
begin
  inherited;
  // MainWindow.xaml(1): <Window> attributes
  Title := 'Atelier';
  Width := 1240;
  Height := 860;
  MinWidth := 980;
  MinHeight := 640;
  Backdrop := TWinUIBackdrop.Mica;
  Center;
  LoadContent(ContentXaml);
  WireXaml;
  {$IFDEF DEBUG}
  AddHelper(TXamlHotReload.Watch(Self, 'MainWindow.xaml', XamlShape, ReloadXaml));
  {$ENDIF}
end;

// The x:Name fields and the event wiring of the content, again after a hot reload
procedure TMainWindowBase.WireXaml;
begin
  // x:Name elements
  Root := FindElement<TWinUIGrid>('Root');
  ThemeBox := FindElement<TWinUIComboBox>('ThemeBox');
  PresetBox := FindElement<TWinUIComboBox>('PresetBox');
  AccentSwitch := FindElement<TWinUIToggleSwitch>('AccentSwitch');
  RoseSwatch := FindElement<TWinUIButton>('RoseSwatch');
  ClaySwatch := FindElement<TWinUIButton>('ClaySwatch');
  HoneySwatch := FindElement<TWinUIButton>('HoneySwatch');
  SageSwatch := FindElement<TWinUIButton>('SageSwatch');
  TealSwatch := FindElement<TWinUIButton>('TealSwatch');
  IndigoSwatch := FindElement<TWinUIButton>('IndigoSwatch');
  BackdropBox := FindElement<TWinUIComboBox>('BackdropBox');
  CornerBox := FindElement<TWinUIComboBox>('CornerBox');
  DensityBox := FindElement<TWinUIComboBox>('DensityBox');
  TitleBarSwitch := FindElement<TWinUIToggleSwitch>('TitleBarSwitch');
  StatusText := FindElement<TWinUITextBlock>('StatusText');
  AppStyler := FindElement<TWinUIStyler>('AppStyler');
  AtelierStyle := FindElement<TWinUIStyleBook>('AtelierStyle');
  // Event wiring
  // MainWindow.xaml(74): Toggled="AccentToggled"
  AccentSwitch.OnToggled := TWinUIRoutedEventHandler(PublishedMethod('AccentToggled'));
  // MainWindow.xaml(76): Click="SwatchClick"
  RoseSwatch.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SwatchClick'));
  // MainWindow.xaml(77): Click="SwatchClick"
  ClaySwatch.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SwatchClick'));
  // MainWindow.xaml(78): Click="SwatchClick"
  HoneySwatch.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SwatchClick'));
  // MainWindow.xaml(79): Click="SwatchClick"
  SageSwatch.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SwatchClick'));
  // MainWindow.xaml(80): Click="SwatchClick"
  TealSwatch.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SwatchClick'));
  // MainWindow.xaml(81): Click="SwatchClick"
  IndigoSwatch.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('SwatchClick'));
  // MainWindow.xaml(86): SelectionChanged="BackdropChanged"
  BackdropBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('BackdropChanged'));
  // MainWindow.xaml(95): SelectionChanged="CornerChanged"
  CornerBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('CornerChanged'));
  // MainWindow.xaml(103): SelectionChanged="DensityChanged"
  DensityBox.OnSelectionChanged := TWinUISelectionChangedEventHandler(PublishedMethod('DensityChanged'));
  // MainWindow.xaml(107): Toggled="TitleBarToggled"
  TitleBarSwitch.OnToggled := TWinUIRoutedEventHandler(PublishedMethod('TitleBarToggled'));
  // MainWindow.xaml(247): StyleChanged="StyleChanged"
  AppStyler.OnStyleChanged := TWinUIWinValueEventHandler(PublishedMethod('StyleChanged'));
end;

{$IFDEF DEBUG}
// Hot reload: MainWindow.xaml edited in the IDE while the app runs
procedure TMainWindowBase.ReloadXaml(const AXaml: string);
begin
  LoadContent(AXaml);
  WireXaml;
end;
{$ENDIF}

end.
