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
  RADWinUI.Forms;

type
  // Published handlers of the descendant are found by name (MethodAddress)
  {$M+}
  TMainWindowBase = class(TWinUIWindow)
  protected
    Root: TWinUIGrid;                             // MainWindow.xaml(14) <Grid>
    AppTitleBar: TWinUITitleBar;                  // MainWindow.xaml(78) <TitleBar>
    AppMenu: TWinUIMenuBar;                       // MainWindow.xaml(84) <MenuBar>
    MenuNew: TWinUIMenuFlyoutItem;                // MainWindow.xaml(86) <MenuFlyoutItem>
    MenuOpen: TWinUIMenuFlyoutItem;               // MainWindow.xaml(87) <MenuFlyoutItem>
    MenuSave: TWinUIMenuFlyoutItem;               // MainWindow.xaml(88) <MenuFlyoutItem>
    MenuSaveAs: TWinUIMenuFlyoutItem;             // MainWindow.xaml(89) <MenuFlyoutItem>
    MenuExit: TWinUIMenuFlyoutItem;               // MainWindow.xaml(91) <MenuFlyoutItem>
    MenuUndo: TWinUIMenuFlyoutItem;               // MainWindow.xaml(94) <MenuFlyoutItem>
    MenuRedo: TWinUIMenuFlyoutItem;               // MainWindow.xaml(95) <MenuFlyoutItem>
    MenuCut: TWinUIMenuFlyoutItem;                // MainWindow.xaml(97) <MenuFlyoutItem>
    MenuCopy: TWinUIMenuFlyoutItem;               // MainWindow.xaml(98) <MenuFlyoutItem>
    MenuPaste: TWinUIMenuFlyoutItem;              // MainWindow.xaml(99) <MenuFlyoutItem>
    MenuTypeClipboard: TWinUIMenuFlyoutItem;      // MainWindow.xaml(100) <MenuFlyoutItem>
    MenuDelete: TWinUIMenuFlyoutItem;             // MainWindow.xaml(101) <MenuFlyoutItem>
    MenuSelectAll: TWinUIMenuFlyoutItem;          // MainWindow.xaml(103) <MenuFlyoutItem>
    MenuTimeDate: TWinUIMenuFlyoutItem;           // MainWindow.xaml(104) <MenuFlyoutItem>
    MenuPageBreak: TWinUIMenuFlyoutItem;          // MainWindow.xaml(105) <MenuFlyoutItem>
    ThemeLight: TWinUIRadioMenuFlyoutItem;        // MainWindow.xaml(109) <RadioMenuFlyoutItem>
    ThemeDark: TWinUIRadioMenuFlyoutItem;         // MainWindow.xaml(110) <RadioMenuFlyoutItem>
    ThemeSystem: TWinUIRadioMenuFlyoutItem;       // MainWindow.xaml(111) <RadioMenuFlyoutItem>
    Width40: TWinUIRadioMenuFlyoutItem;           // MainWindow.xaml(114) <RadioMenuFlyoutItem>
    Width54: TWinUIRadioMenuFlyoutItem;           // MainWindow.xaml(115) <RadioMenuFlyoutItem>
    Width64: TWinUIRadioMenuFlyoutItem;           // MainWindow.xaml(116) <RadioMenuFlyoutItem>
    Width72: TWinUIRadioMenuFlyoutItem;           // MainWindow.xaml(117) <RadioMenuFlyoutItem>
    MenuWider: TWinUIMenuFlyoutItem;              // MainWindow.xaml(119) <MenuFlyoutItem>
    MenuNarrower: TWinUIMenuFlyoutItem;           // MainWindow.xaml(120) <MenuFlyoutItem>
    MenuRightToLeft: TWinUIToggleMenuFlyoutItem;  // MainWindow.xaml(122) <ToggleMenuFlyoutItem>
    MenuPrevPage: TWinUIMenuFlyoutItem;           // MainWindow.xaml(124) <MenuFlyoutItem>
    MenuNextPage: TWinUIMenuFlyoutItem;           // MainWindow.xaml(125) <MenuFlyoutItem>
    MenuLamp: TWinUIToggleMenuFlyoutItem;         // MainWindow.xaml(127) <ToggleMenuFlyoutItem>
    MenuStatusBar: TWinUIToggleMenuFlyoutItem;    // MainWindow.xaml(128) <ToggleMenuFlyoutItem>
    MenuSound: TWinUIToggleMenuFlyoutItem;        // MainWindow.xaml(131) <ToggleMenuFlyoutItem>
    MenuBell: TWinUIToggleMenuFlyoutItem;         // MainWindow.xaml(132) <ToggleMenuFlyoutItem>
    Volume25: TWinUIRadioMenuFlyoutItem;          // MainWindow.xaml(134) <RadioMenuFlyoutItem>
    Volume50: TWinUIRadioMenuFlyoutItem;          // MainWindow.xaml(135) <RadioMenuFlyoutItem>
    Volume80: TWinUIRadioMenuFlyoutItem;          // MainWindow.xaml(136) <RadioMenuFlyoutItem>
    Volume100: TWinUIRadioMenuFlyoutItem;         // MainWindow.xaml(137) <RadioMenuFlyoutItem>
    DeskArea: TWinUIGrid;                         // MainWindow.xaml(142) <Grid>
    Input: TWinUITextBox;                         // MainWindow.xaml(146) <TextBox>
    Stage: TWinUIGrid;                            // MainWindow.xaml(154) <Grid>
    ContextCut: TWinUIMenuFlyoutItem;             // MainWindow.xaml(163) <MenuFlyoutItem>
    ContextCopy: TWinUIMenuFlyoutItem;            // MainWindow.xaml(164) <MenuFlyoutItem>
    ContextPaste: TWinUIMenuFlyoutItem;           // MainWindow.xaml(165) <MenuFlyoutItem>
    ContextSelectAll: TWinUIMenuFlyoutItem;       // MainWindow.xaml(167) <MenuFlyoutItem>
    Sheet: TWinUICanvas;                          // MainWindow.xaml(175) <Canvas>
    Paper: TWinUIBorder;                          // MainWindow.xaml(176) <Border>
    Lamp: TWinUICanvas;                           // MainWindow.xaml(182) <Canvas>
    Beam: TWinUICanvas;                           // MainWindow.xaml(183) <Canvas>
    BeamImage: TWinUIImage;                       // MainWindow.xaml(185) <Image>
    Marks: TWinUIGrid;                            // MainWindow.xaml(199) <Grid>
    CaretBar: TWinUIRectangle;                    // MainWindow.xaml(200) <Rectangle>
    Ink: TWinUIGrid;                              // MainWindow.xaml(205) <Grid>
    Placeholder: TWinUITextBlock;                 // MainWindow.xaml(206) <TextBlock>
    GripLeft: TWinUIBorder;                       // MainWindow.xaml(212) <Border>
    GripRight: TWinUIBorder;                      // MainWindow.xaml(214) <Border>
    Head: TWinUICanvas;                           // MainWindow.xaml(252) <Canvas>
    Typebar: TWinUICanvas;                        // MainWindow.xaml(253) <Canvas>
    StrikeLight: TWinUIEllipse;                   // MainWindow.xaml(267) <Ellipse>
    PowerLight: TWinUIEllipse;                    // MainWindow.xaml(268) <Ellipse>
    MarginLight: TWinUIEllipse;                   // MainWindow.xaml(269) <Ellipse>
    WidthBadge: TWinUIBorder;                     // MainWindow.xaml(278) <Border>
    WidthBadgeText: TWinUITextBlock;              // MainWindow.xaml(281) <TextBlock>
    PageBar: TWinUIBorder;                        // MainWindow.xaml(285) <Border>
    FirstPageButton: TWinUIButton;                // MainWindow.xaml(289) <Button>
    PrevPageButton: TWinUIButton;                 // MainWindow.xaml(293) <Button>
    PageNumberText: TWinUITextBlock;              // MainWindow.xaml(297) <TextBlock>
    NextPageButton: TWinUIButton;                 // MainWindow.xaml(299) <Button>
    LastPageButton: TWinUIButton;                 // MainWindow.xaml(303) <Button>
    NewPageButton: TWinUIButton;                  // MainWindow.xaml(308) <Button>
    StatusBar: TWinUIBorder;                      // MainWindow.xaml(317) <Border>
    PositionText: TWinUITextBlock;                // MainWindow.xaml(335) <TextBlock>
    CountText: TWinUITextBlock;                   // MainWindow.xaml(337) <TextBlock>
    PageText: TWinUITextBlock;                    // MainWindow.xaml(339) <TextBlock>
    DirectionText: TWinUITextBlock;               // MainWindow.xaml(340) <TextBlock>
    WidthText: TWinUITextBlock;                   // MainWindow.xaml(342) <TextBlock>
    SoundText: TWinUITextBlock;                   // MainWindow.xaml(344) <TextBlock>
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
    '<Grid xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" x:Name="Root">' + sLineBreak +
    '    <Grid.Resources>' + sLineBreak +
    '      <ResourceDictionary>' + sLineBreak +
    '        <ResourceDictionary.ThemeDictionaries>' + sLineBreak +
    '          <ResourceDictionary x:Key="Dark">' + sLineBreak +
    '            <SolidColorBrush x:Key="DeskBrush" Color="#FF0C0C0E" />' + sLineBreak +
    '            <SolidColorBrush x:Key="PaperBrush" Color="#FF77746E" />' + sLineBreak +
    '            <SolidColorBrush x:Key="PaperEdgeBrush" Color="#FF8E8A82" />' + sLineBreak +
    '            <SolidColorBrush x:Key="CardBrush" Color="#F21C1C1F" />' + sLineBreak +
    '            <SolidColorBrush x:Key="CardBorderBrush" Color="#26FFFFFF" />' + sLineBreak +
    '            <SolidColorBrush x:Key="StatusBrush" Color="#FF151517" />' + sLineBreak +
    '            <SolidColorBrush x:Key="StatusBorderBrush" Color="#1FFFFFFF" />' + sLineBreak +
    '            <SolidColorBrush x:Key="GripBrush" Color="#B3FFFFFF" />' + sLineBreak +
    '            <Color x:Key="DeskColor">#FF0C0C0E</Color>' + sLineBreak +
    '            <Color x:Key="DeskClearColor">#000C0C0E</Color>' + sLineBreak +
    '            <x:Double x:Key="LampStrength">1</x:Double>' + sLineBreak +
    '          </ResourceDictionary>' + sLineBreak +
    '          <ResourceDictionary x:Key="Light">' + sLineBreak +
    '            <SolidColorBrush x:Key="DeskBrush" Color="#FFD8D3C9" />' + sLineBreak +
    '            <SolidColorBrush x:Key="PaperBrush" Color="#FFF4F1EA" />' + sLineBreak +
    '            <SolidColorBrush x:Key="PaperEdgeBrush" Color="#FFFFFFFF" />' + sLineBreak +
    '            <SolidColorBrush x:Key="CardBrush" Color="#F2FBFAF7" />' + sLineBreak +
    '            <SolidColorBrush x:Key="CardBorderBrush" Color="#1F000000" />' + sLineBreak +
    '            <SolidColorBrush x:Key="StatusBrush" Color="#FFE7E3DA" />' + sLineBreak +
    '            <SolidColorBrush x:Key="StatusBorderBrush" Color="#1F000000" />' + sLineBreak +
    '            <SolidColorBrush x:Key="GripBrush" Color="#99000000" />' + sLineBreak +
    '            <Color x:Key="DeskColor">#FFD8D3C9</Color>' + sLineBreak +
    '            <Color x:Key="DeskClearColor">#00D8D3C9</Color>' + sLineBreak +
    '            <x:Double x:Key="LampStrength">0.45</x:Double>' + sLineBreak +
    '          </ResourceDictionary>' + sLineBreak +
    '        </ResourceDictionary.ThemeDictionaries>' + sLineBreak +
    '        <Style x:Key="PageButton" TargetType="Button">' + sLineBreak +
    '          <Setter Property="Width" Value="34" />' + sLineBreak +
    '          <Setter Property="Height" Value="32" />' + sLineBreak +
    '          <Setter Property="Padding" Value="0" />' + sLineBreak +
    '          <Setter Property="CornerRadius" Value="16" />' + sLineBreak +
    '          <Setter Property="Background" Value="Transparent" />' + sLineBreak +
    '          <Setter Property="BorderThickness" Value="0" />' + sLineBreak +
    '          <Setter Property="IsTabStop" Value="False" />' + sLineBreak +
    '          <Setter Property="AllowFocusOnInteraction" Value="False" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="StatusText" TargetType="TextBlock">' + sLineBreak +
    '          <Setter Property="FontSize" Value="12" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="Margin" Value="14,0" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '        <Style x:Key="StatusLine" TargetType="Rectangle">' + sLineBreak +
    '          <Setter Property="Width" Value="1" />' + sLineBreak +
    '          <Setter Property="Height" Value="16" />' + sLineBreak +
    '          <Setter Property="VerticalAlignment" Value="Center" />' + sLineBreak +
    '          <Setter Property="Fill" Value="{ThemeResource StatusBorderBrush}" />' + sLineBreak +
    '        </Style>' + sLineBreak +
    '      </ResourceDictionary>' + sLineBreak +
    '    </Grid.Resources>' + sLineBreak +
    '    <Grid.RowDefinitions>' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '      <RowDefinition Height="*" />' + sLineBreak +
    '      <RowDefinition Height="Auto" />' + sLineBreak +
    '    </Grid.RowDefinitions>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Rectangle Grid.RowSpan="4" Fill="{ThemeResource DeskBrush}" />' + sLineBreak +
    '' + sLineBreak +
    '    <TitleBar x:Name="AppTitleBar" Title="Typewriter" Subtitle="Untitled">' + sLineBreak +
    '      <TitleBar.IconSource>' + sLineBreak +
    '        <FontIconSource Glyph="" />' + sLineBreak +
    '      </TitleBar.IconSource>' + sLineBreak +
    '    </TitleBar>' + sLineBreak +
    '' + sLineBreak +
    '    <MenuBar x:Name="AppMenu" Grid.Row="1">' + sLineBreak +
    '      <MenuBarItem Title="File">' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuNew" Text="New" KeyboardAcceleratorTextOverride="Ctrl+N" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuOpen" Text="Open..." KeyboardAcceleratorTextOverride="Ctrl+O" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuSave" Text="Save" KeyboardAcceleratorTextOverride="Ctrl+S" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuSaveAs" Text="Save as..." KeyboardAcceleratorTextOverride="Ctrl+Shift+S" />' + sLineBreak +
    '        <MenuFlyoutSeparator />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuExit" Text="Exit" />' + sLineBreak +
    '      </MenuBarItem>' + sLineBreak +
    '      <MenuBarItem Title="Edit">' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuUndo" Text="Undo" KeyboardAcceleratorTextOverride="Ctrl+Z" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuRedo" Text="Redo" KeyboardAcceleratorTextOverride="Ctrl+Y" />' + sLineBreak +
    '        <MenuFlyoutSeparator />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuCut" Text="Cut" KeyboardAcceleratorTextOverride="Ctrl+X" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuCopy" Text="Copy" KeyboardAcceleratorTextOverride="Ctrl+C" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuPaste" Text="Paste" KeyboardAcceleratorTextOverride="Ctrl+V" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuTypeClipboard" Text="Type the clipboard" KeyboardAcceleratorTextOverride="Ctrl+Shift+V" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuDelete" Text="Delete" KeyboardAcceleratorTextOverride="Del" />' + sLineBreak +
    '        <MenuFlyoutSeparator />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuSelectAll" Text="Select all" KeyboardAcceleratorTextOverride="Ctrl+A" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuTimeDate" Text="Time and date" KeyboardAcceleratorTextOverride="F5" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuPageBreak" Text="New page" KeyboardAcceleratorTextOverride="Ctrl+Enter" />' + sLineBreak +
    '      </MenuBarItem>' + sLineBreak +
    '      <MenuBarItem Title="View">' + sLineBreak +
    '        <MenuFlyoutSubItem Text="Theme">' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="ThemeLight" Text="Light" GroupName="Theme" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="ThemeDark" Text="Dark" GroupName="Theme" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="ThemeSystem" Text="Use system setting" GroupName="Theme" IsChecked="True" />' + sLineBreak +
    '        </MenuFlyoutSubItem>' + sLineBreak +
    '        <MenuFlyoutSubItem Text="Paper width">' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Width40" Text="40 letters a line" GroupName="Width" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Width54" Text="54 letters a line" GroupName="Width" IsChecked="True" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Width64" Text="64 letters a line" GroupName="Width" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Width72" Text="72 letters a line" GroupName="Width" />' + sLineBreak +
    '          <MenuFlyoutSeparator />' + sLineBreak +
    '          <MenuFlyoutItem x:Name="MenuWider" Text="Wider" KeyboardAcceleratorTextOverride="Ctrl+Plus" />' + sLineBreak +
    '          <MenuFlyoutItem x:Name="MenuNarrower" Text="Narrower" KeyboardAcceleratorTextOverride="Ctrl+Minus" />' + sLineBreak +
    '        </MenuFlyoutSubItem>' + sLineBreak +
    '        <ToggleMenuFlyoutItem x:Name="MenuRightToLeft" Text="Right to left" KeyboardAcceleratorTextOverride="Right Ctrl+Right Shift" />' + sLineBreak +
    '        <MenuFlyoutSeparator />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuPrevPage" Text="Previous page" KeyboardAcceleratorTextOverride="Ctrl+PgUp" />' + sLineBreak +
    '        <MenuFlyoutItem x:Name="MenuNextPage" Text="Next page" KeyboardAcceleratorTextOverride="Ctrl+PgDn" />' + sLineBreak +
    '        <MenuFlyoutSeparator />' + sLineBreak +
    '        <ToggleMenuFlyoutItem x:Name="MenuLamp" Text="Lamp" IsChecked="True" />' + sLineBreak +
    '        <ToggleMenuFlyoutItem x:Name="MenuStatusBar" Text="Status bar" IsChecked="True" />' + sLineBreak +
    '      </MenuBarItem>' + sLineBreak +
    '      <MenuBarItem Title="Sound">' + sLineBreak +
    '        <ToggleMenuFlyoutItem x:Name="MenuSound" Text="Sound" IsChecked="True" KeyboardAcceleratorTextOverride="Ctrl+M" />' + sLineBreak +
    '        <ToggleMenuFlyoutItem x:Name="MenuBell" Text="Margin bell" IsChecked="True" />' + sLineBreak +
    '        <MenuFlyoutSubItem Text="Volume">' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Volume25" Text="25 %" GroupName="Volume" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Volume50" Text="50 %" GroupName="Volume" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Volume80" Text="80 %" GroupName="Volume" IsChecked="True" />' + sLineBreak +
    '          <RadioMenuFlyoutItem x:Name="Volume100" Text="100 %" GroupName="Volume" />' + sLineBreak +
    '        </MenuFlyoutSubItem>' + sLineBreak +
    '      </MenuBarItem>' + sLineBreak +
    '    </MenuBar>' + sLineBreak +
    '' + sLineBreak +
    '    <Grid x:Name="DeskArea" Grid.Row="2">' + sLineBreak +
    '      ' + sLineBreak +
    '      <TextBox x:Name="Input" Width="1" Height="1" MinWidth="0" MinHeight="0" Padding="0" Opacity="0" HorizontalAlignment="Left" VerticalAlignment="Top" IsHitTestVisible="False" IsSpellCheckEnabled="F' +
    'alse" IsTextPredictionEnabled="False" AcceptsReturn="False" AutomationProperties.Name="Typewriter sheet" />' + sLineBreak +
    '' + sLineBreak +
    '      <Viewbox Stretch="Uniform">' + sLineBreak +
    '        <Grid x:Name="Stage" Width="1100" Height="760" Background="{ThemeResource DeskBrush}">' + sLineBreak +
    '          <Grid.Clip>' + sLineBreak +
    '            <RectangleGeometry Rect="0,0,1100,760" />' + sLineBreak +
    '          </Grid.Clip>' + sLineBreak +
    '          <Grid.ContextFlyout>' + sLineBreak +
    '            <MenuFlyout>' + sLineBreak +
    '              <MenuFlyoutItem x:Name="ContextCut" Text="Cut" KeyboardAcceleratorTextOverride="Ctrl+X" />' + sLineBreak +
    '              <MenuFlyoutItem x:Name="ContextCopy" Text="Copy" KeyboardAcceleratorTextOverride="Ctrl+C" />' + sLineBreak +
    '              <MenuFlyoutItem x:Name="ContextPaste" Text="Paste" KeyboardAcceleratorTextOverride="Ctrl+V" />' + sLineBreak +
    '              <MenuFlyoutSeparator />' + sLineBreak +
    '              <MenuFlyoutItem x:Name="ContextSelectAll" Text="Select all" KeyboardAcceleratorTextOverride="Ctrl+A" />' + sLineBreak +
    '            </MenuFlyout>' + sLineBreak +
    '          </Grid.ContextFlyout>' + sLineBreak +
    '' + sLineBreak +
    '          <Canvas>' + sLineBreak +
    '            ' + sLineBreak +
    '            <Canvas x:Name="Sheet" Canvas.Top="336" Width="760" Height="2100">' + sLineBreak +
    '              <Border x:Name="Paper" Width="760" Height="2100" CornerRadius="16,16,0,0" Background="{ThemeResource PaperBrush}" BorderBrush="{ThemeResource PaperEdgeBrush}" BorderThickness="1,1,1,0" O' +
    'pacity="0.98" />' + sLineBreak +
    '' + sLineBreak +
    '              ' + sLineBreak +
    '              <Canvas x:Name="Lamp" Canvas.Left="62" Canvas.Top="271" Opacity="{ThemeResource LampStrength}">' + sLineBreak +
    '               <Canvas x:Name="Beam">' + sLineBreak +
    '                ' + sLineBreak +
    '                <Image x:Name="BeamImage" Canvas.Left="-380" Canvas.Top="-580" Width="760" Height="580" Stretch="Fill" />' + sLineBreak +
    '                <Ellipse Canvas.Left="-170" Canvas.Top="-110" Width="340" Height="200">' + sLineBreak +
    '                  <Ellipse.Fill>' + sLineBreak +
    '                    <RadialGradientBrush>' + sLineBreak +
    '                      <GradientStop Color="#CCFFF4DC" Offset="0" />' + sLineBreak +
    '                      <GradientStop Color="#55FFE8BE" Offset="0.45" />' + sLineBreak +
    '                      <GradientStop Color="#00FFE2B0" Offset="1" />' + sLineBreak +
    '                    </RadialGradientBrush>' + sLineBreak +
    '                  </Ellipse.Fill>' + sLineBreak +
    '                </Ellipse>' + sLineBreak +
    '               </Canvas>' + sLineBreak +
    '              </Canvas>' + sLineBreak +
    '' + sLineBreak +
    '              ' + sLineBreak +
    '              <Grid x:Name="Marks" Canvas.Left="56" Canvas.Top="230" Width="660" Height="1700" IsHitTestVisible="False">' + sLineBreak +
    '                <Rectangle x:Name="CaretBar" Width="2" Height="24" Fill="#E6201E1C" HorizontalAlignment="Left" VerticalAlignment="Top" />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '' + sLineBreak +
    '              ' + sLineBreak +
    '              <Grid x:Name="Ink" Canvas.Left="56" Canvas.Top="230" Width="660" Height="1700" IsHitTestVisible="False">' + sLineBreak +
    '                <TextBlock x:Name="Placeholder" Text="Start typing here." FontFamily="Courier New" FontSize="20" Foreground="#FF2A2826" Opacity="0.4" HorizontalAlignment="Left" VerticalAlignment="Top"' +
    ' />' + sLineBreak +
    '              </Grid>' + sLineBreak +
    '            </Canvas>' + sLineBreak +
    '' + sLineBreak +
    '            ' + sLineBreak +
    '            <Border x:Name="GripLeft" Canvas.Top="380" Width="6" Height="120" CornerRadius="3" Background="{ThemeResource GripBrush}" Opacity="0.25" IsHitTestVisible="False" />' + sLineBreak +
    '            <Border x:Name="GripRight" Canvas.Top="380" Width="6" Height="120" CornerRadius="3" Background="{ThemeResource GripBrush}" Opacity="0.25" IsHitTestVisible="False" />' + sLineBreak +
    '' + sLineBreak +
    '            ' + sLineBreak +
    '            <Rectangle Width="1100" Height="150" IsHitTestVisible="False">' + sLineBreak +
    '              <Rectangle.Fill>' + sLineBreak +
    '                <LinearGradientBrush StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '                  <GradientStop Color="{ThemeResource DeskColor}" Offset="0" />' + sLineBreak +
    '                  <GradientStop Color="{ThemeResource DeskClearColor}" Offset="1" />' + sLineBreak +
    '                </LinearGradientBrush>' + sLineBreak +
    '              </Rectangle.Fill>' + sLineBreak +
    '            </Rectangle>' + sLineBreak +
    '            <Rectangle Canvas.Top="640" Width="1100" Height="120" IsHitTestVisible="False">' + sLineBreak +
    '              <Rectangle.Fill>' + sLineBreak +
    '                <LinearGradientBrush StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '                  <GradientStop Color="{ThemeResource DeskClearColor}" Offset="0" />' + sLineBreak +
    '                  <GradientStop Color="{ThemeResource DeskColor}" Offset="0.55" />' + sLineBreak +
    '                </LinearGradientBrush>' + sLineBreak +
    '              </Rectangle.Fill>' + sLineBreak +
    '            </Rectangle>' + sLineBreak +
    '' + sLineBreak +
    '            ' + sLineBreak +
    '            <Border Canvas.Top="600" Width="1100" Height="14" CornerRadius="7" IsHitTestVisible="False">' + sLineBreak +
    '              <Border.Background>' + sLineBreak +
    '                <LinearGradientBrush StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '                  <GradientStop Color="#FF4A4A4E" Offset="0" />' + sLineBreak +
    '                  <GradientStop Color="#FF1A1A1D" Offset="0.45" />' + sLineBreak +
    '                  <GradientStop Color="#FF060607" Offset="1" />' + sLineBreak +
    '                </LinearGradientBrush>' + sLineBreak +
    '              </Border.Background>' + sLineBreak +
    '            </Border>' + sLineBreak +
    '            <Border Canvas.Left="20" Canvas.Top="596" Width="12" Height="22" CornerRadius="3" Background="#FF141416" BorderBrush="#FF3A3A3E" BorderThickness="1" IsHitTestVisible="False" />' + sLineBreak +
    '            <Border Canvas.Left="1068" Canvas.Top="596" Width="12" Height="22" CornerRadius="3" Background="#FF141416" BorderBrush="#FF3A3A3E" BorderThickness="1" IsHitTestVisible="False" />' + sLineBreak +
    '' + sLineBreak +
    '            ' + sLineBreak +
    '            <Canvas x:Name="Head" Canvas.Left="22" Canvas.Top="566" IsHitTestVisible="False">' + sLineBreak +
    '              <Canvas x:Name="Typebar" Canvas.Left="31" Canvas.Top="0">' + sLineBreak +
    '                <Rectangle Width="18" Height="4" RadiusX="1" RadiusY="1" Fill="#FF111111" />' + sLineBreak +
    '                <Rectangle Canvas.Left="7.5" Canvas.Top="3" Width="3" Height="20" Fill="#FF111111" />' + sLineBreak +
    '                <Rectangle Canvas.Left="2" Canvas.Top="21" Width="14" Height="3" RadiusX="1" RadiusY="1" Fill="#FFC9A86A" />' + sLineBreak +
    '              </Canvas>' + sLineBreak +
    '              <Border Canvas.Top="26" Width="80" Height="30" CornerRadius="15" BorderThickness="1" BorderBrush="#66FFFFFF">' + sLineBreak +
    '                <Border.Background>' + sLineBreak +
    '                  <LinearGradientBrush StartPoint="0,0" EndPoint="0,1">' + sLineBreak +
    '                    <GradientStop Color="#FFEDEAE4" Offset="0" />' + sLineBreak +
    '                    <GradientStop Color="#FFC4C0B9" Offset="1" />' + sLineBreak +
    '                  </LinearGradientBrush>' + sLineBreak +
    '                </Border.Background>' + sLineBreak +
    '                <StackPanel Orientation="Horizontal" Spacing="5" Margin="14,0,0,0" VerticalAlignment="Center">' + sLineBreak +
    '                  <Ellipse x:Name="StrikeLight" Width="7" Height="7" Fill="#FFFF9F2E" />' + sLineBreak +
    '                  <Ellipse x:Name="PowerLight" Width="7" Height="7" Fill="#FFFF9F2E" />' + sLineBreak +
    '                  <Ellipse x:Name="MarginLight" Width="7" Height="7" Fill="#FF2A2A2A" />' + sLineBreak +
    '                </StackPanel>' + sLineBreak +
    '              </Border>' + sLineBreak +
    '            </Canvas>' + sLineBreak +
    '          </Canvas>' + sLineBreak +
    '        </Grid>' + sLineBreak +
    '      </Viewbox>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="WidthBadge" HorizontalAlignment="Center" VerticalAlignment="Top" Margin="0,14,0,0" Padding="14,6" CornerRadius="14" Background="{ThemeResource CardBrush}" BorderBrush="{ThemeReso' +
    'urce CardBorderBrush}" BorderThickness="1" Visibility="Collapsed" IsHitTestVisible="False">' + sLineBreak +
    '        <TextBlock x:Name="WidthBadgeText" Text="54 letters a line" FontSize="13" />' + sLineBreak +
    '      </Border>' + sLineBreak +
    '' + sLineBreak +
    '      ' + sLineBreak +
    '      <Border x:Name="PageBar" HorizontalAlignment="Center" VerticalAlignment="Bottom" Margin="0,0,0,14" Padding="4" CornerRadius="20" Background="{ThemeResource CardBrush}" BorderBrush="{ThemeResourc' +
    'e CardBorderBrush}" BorderThickness="1">' + sLineBreak +
    '        <StackPanel Orientation="Horizontal" Spacing="2">' + sLineBreak +
    '          <Button x:Name="FirstPageButton" Style="{StaticResource PageButton}" AutomationProperties.Name="First page" ToolTipService.ToolTip="First page">' + sLineBreak +
    '            <FontIcon Glyph="" FontSize="12" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '          <Button x:Name="PrevPageButton" Style="{StaticResource PageButton}" AutomationProperties.Name="Previous page" ToolTipService.ToolTip="Previous page (Ctrl+PgUp)">' + sLineBreak +
    '            <FontIcon Glyph="" FontSize="12" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '          <TextBlock x:Name="PageNumberText" Text="Page 1 of 1" FontSize="13" MinWidth="96" TextAlignment="Center" VerticalAlignment="Center" />' + sLineBreak +
    '          <Button x:Name="NextPageButton" Style="{StaticResource PageButton}" AutomationProperties.Name="Next page" ToolTipService.ToolTip="Next page (Ctrl+PgDn)">' + sLineBreak +
    '            <FontIcon Glyph="" FontSize="12" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '          <Button x:Name="LastPageButton" Style="{StaticResource PageButton}" AutomationProperties.Name="Last page" ToolTipService.ToolTip="Last page">' + sLineBreak +
    '            <FontIcon Glyph="" FontSize="12" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '          <Rectangle Style="{StaticResource StatusLine}" Margin="4,0" />' + sLineBreak +
    '          <Button x:Name="NewPageButton" Style="{StaticResource PageButton}" AutomationProperties.Name="New page" ToolTipService.ToolTip="New page (Ctrl+Enter)">' + sLineBreak +
    '            <FontIcon Glyph="" FontSize="12" />' + sLineBreak +
    '          </Button>' + sLineBreak +
    '        </StackPanel>' + sLineBreak +
    '      </Border>' + sLineBreak +
    '    </Grid>' + sLineBreak +
    '' + sLineBreak +
    '    ' + sLineBreak +
    '    <Border x:Name="StatusBar" Grid.Row="3" Height="32" Background="{ThemeResource StatusBrush}" BorderBrush="{ThemeResource StatusBorderBrush}" BorderThickness="0,1,0,0">' + sLineBreak +
    '      <Grid>' + sLineBreak +
    '        <Grid.ColumnDefinitions>' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="*" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '          <ColumnDefinition Width="Auto" />' + sLineBreak +
    '        </Grid.ColumnDefinitions>' + sLineBreak +
    '        <TextBlock x:Name="PositionText" Style="{StaticResource StatusText}" Text="Ln 1, Col 1" MinWidth="104" />' + sLineBreak +
    '        <Rectangle Grid.Column="1" Style="{StaticResource StatusLine}" />' + sLineBreak +
    '        <TextBlock x:Name="CountText" Grid.Column="2" Style="{StaticResource StatusText}" Text="0 characters" />' + sLineBreak +
    '        <Rectangle Grid.Column="3" Style="{StaticResource StatusLine}" />' + sLineBreak +
    '        <TextBlock x:Name="PageText" Grid.Column="4" Style="{StaticResource StatusText}" Text="Page 1 of 1" />' + sLineBreak +
    '        <TextBlock x:Name="DirectionText" Grid.Column="6" Style="{StaticResource StatusText}" Text="Left to right" />' + sLineBreak +
    '        <Rectangle Grid.Column="7" Style="{StaticResource StatusLine}" />' + sLineBreak +
    '        <TextBlock x:Name="WidthText" Grid.Column="8" Style="{StaticResource StatusText}" Text="54 letters a line" />' + sLineBreak +
    '        <Rectangle Grid.Column="9" Style="{StaticResource StatusLine}" />' + sLineBreak +
    '        <TextBlock x:Name="SoundText" Grid.Column="10" Style="{StaticResource StatusText}" Text="Sound 80 %" />' + sLineBreak +
    '        <Rectangle Grid.Column="11" Style="{StaticResource StatusLine}" />' + sLineBreak +
    '        <TextBlock Grid.Column="12" Style="{StaticResource StatusText}" Text="UTF-8" />' + sLineBreak +
    '      </Grid>' + sLineBreak +
    '    </Border>' + sLineBreak +
    '  </Grid>' + sLineBreak;
  {$IFDEF DEBUG}
  // Hot reload compares it with the edited XAML: the same fields and events reload without a rebuild
  XamlShape = 'F:Root:TWinUIGrid;F:AppTitleBar:TWinUITitleBar;F:AppMenu:TWinUIMenuBar;F:MenuNew:TWinUIMenuFlyoutItem;F:MenuOpen:TWinUIMenuFlyoutItem;F:MenuSave:TWinUIMenuFlyoutItem;F:MenuSaveAs:TWinUIMenuFlyoutItem;' +
    'F:MenuExit:TWinUIMenuFlyoutItem;F:MenuUndo:TWinUIMenuFlyoutItem;F:MenuRedo:TWinUIMenuFlyoutItem;F:MenuCut:TWinUIMenuFlyoutItem;F:MenuCopy:TWinUIMenuFlyoutItem;F:MenuPaste:TWinUIMenuFlyoutItem;F:MenuTy' +
    'peClipboard:TWinUIMenuFlyoutItem;F:MenuDelete:TWinUIMenuFlyoutItem;F:MenuSelectAll:TWinUIMenuFlyoutItem;F:MenuTimeDate:TWinUIMenuFlyoutItem;F:MenuPageBreak:TWinUIMenuFlyoutItem;F:ThemeLight:TWinUIRadi' +
    'oMenuFlyoutItem;F:ThemeDark:TWinUIRadioMenuFlyoutItem;F:ThemeSystem:TWinUIRadioMenuFlyoutItem;F:Width40:TWinUIRadioMenuFlyoutItem;F:Width54:TWinUIRadioMenuFlyoutItem;F:Width64:TWinUIRadioMenuFlyoutIte' +
    'm;F:Width72:TWinUIRadioMenuFlyoutItem;F:MenuWider:TWinUIMenuFlyoutItem;F:MenuNarrower:TWinUIMenuFlyoutItem;F:MenuRightToLeft:TWinUIToggleMenuFlyoutItem;F:MenuPrevPage:TWinUIMenuFlyoutItem;F:MenuNextPa' +
    'ge:TWinUIMenuFlyoutItem;F:MenuLamp:TWinUIToggleMenuFlyoutItem;F:MenuStatusBar:TWinUIToggleMenuFlyoutItem;F:MenuSound:TWinUIToggleMenuFlyoutItem;F:MenuBell:TWinUIToggleMenuFlyoutItem;F:Volume25:TWinUIR' +
    'adioMenuFlyoutItem;F:Volume50:TWinUIRadioMenuFlyoutItem;F:Volume80:TWinUIRadioMenuFlyoutItem;F:Volume100:TWinUIRadioMenuFlyoutItem;F:DeskArea:TWinUIGrid;F:Input:TWinUITextBox;F:Stage:TWinUIGrid;F:Cont' +
    'extCut:TWinUIMenuFlyoutItem;F:ContextCopy:TWinUIMenuFlyoutItem;F:ContextPaste:TWinUIMenuFlyoutItem;F:ContextSelectAll:TWinUIMenuFlyoutItem;F:Sheet:TWinUICanvas;F:Paper:TWinUIBorder;F:Lamp:TWinUICanvas' +
    ';F:Beam:TWinUICanvas;F:BeamImage:TWinUIImage;F:Marks:TWinUIGrid;F:CaretBar:TWinUIRectangle;F:Ink:TWinUIGrid;F:Placeholder:TWinUITextBlock;F:GripLeft:TWinUIBorder;F:GripRight:TWinUIBorder;F:Head:TWinUI' +
    'Canvas;F:Typebar:TWinUICanvas;F:StrikeLight:TWinUIEllipse;F:PowerLight:TWinUIEllipse;F:MarginLight:TWinUIEllipse;F:WidthBadge:TWinUIBorder;F:WidthBadgeText:TWinUITextBlock;F:PageBar:TWinUIBorder;F:Fir' +
    'stPageButton:TWinUIButton;F:PrevPageButton:TWinUIButton;F:PageNumberText:TWinUITextBlock;F:NextPageButton:TWinUIButton;F:LastPageButton:TWinUIButton;F:NewPageButton:TWinUIButton;F:StatusBar:TWinUIBord' +
    'er;F:PositionText:TWinUITextBlock;F:CountText:TWinUITextBlock;F:PageText:TWinUITextBlock;F:DirectionText:TWinUITextBlock;F:WidthText:TWinUITextBlock;F:SoundText:TWinUITextBlock;E:ContextCopy.Click=Men' +
    'uCopyClick;E:ContextCut.Click=MenuCutClick;E:ContextPaste.Click=MenuPasteClick;E:ContextSelectAll.Click=MenuSelectAllClick;E:FirstPageButton.Click=FirstPageButtonClick;E:Input.PreviewKeyDown=InputPrev' +
    'iewKeyDown;E:Input.PreviewKeyUp=InputPreviewKeyUp;E:Input.TextChanged=InputTextChanged;E:Input.TextCompositionEnded=InputCompositionEnded;E:Input.TextCompositionStarted=InputCompositionStarted;E:LastP' +
    'ageButton.Click=LastPageButtonClick;E:MenuBell.Click=MenuBellClick;E:MenuCopy.Click=MenuCopyClick;E:MenuCut.Click=MenuCutClick;E:MenuDelete.Click=MenuDeleteClick;E:MenuExit.Click=MenuExitClick;E:MenuL' +
    'amp.Click=MenuLampClick;E:MenuNarrower.Click=MenuNarrowerClick;E:MenuNew.Click=MenuNewClick;E:MenuNextPage.Click=MenuNextPageClick;E:MenuOpen.Click=MenuOpenClick;E:MenuPageBreak.Click=MenuPageBreakCli' +
    'ck;E:MenuPaste.Click=MenuPasteClick;E:MenuPrevPage.Click=MenuPrevPageClick;E:MenuRedo.Click=MenuRedoClick;E:MenuRightToLeft.Click=MenuRightToLeftClick;E:MenuSave.Click=MenuSaveClick;E:MenuSaveAs.Click' +
    '=MenuSaveAsClick;E:MenuSelectAll.Click=MenuSelectAllClick;E:MenuSound.Click=MenuSoundClick;E:MenuStatusBar.Click=MenuStatusBarClick;E:MenuTimeDate.Click=MenuTimeDateClick;E:MenuTypeClipboard.Click=Men' +
    'uTypeClipboardClick;E:MenuUndo.Click=MenuUndoClick;E:MenuWider.Click=MenuWiderClick;E:NewPageButton.Click=NewPageButtonClick;E:NextPageButton.Click=NextPageButtonClick;E:PrevPageButton.Click=PrevPageB' +
    'uttonClick;E:Root.Loaded=RootLoaded;E:Stage.DoubleTapped=StageDoubleTapped;E:Stage.PointerCaptureLost=StagePointerCaptureLost;E:Stage.PointerMoved=StagePointerMoved;E:Stage.PointerPressed=StagePointer' +
    'Pressed;E:Stage.PointerReleased=StagePointerReleased;E:Stage.PointerWheelChanged=StagePointerWheelChanged;E:ThemeDark.Click=ThemeDarkClick;E:ThemeLight.Click=ThemeLightClick;E:ThemeSystem.Click=ThemeS' +
    'ystemClick;E:Volume100.Click=Volume100Click;E:Volume25.Click=Volume25Click;E:Volume50.Click=Volume50Click;E:Volume80.Click=Volume80Click;E:Width40.Click=Width40Click;E:Width54.Click=Width54Click;E:Wid' +
    'th64.Click=Width64Click;E:Width72.Click=Width72Click';
  {$ENDIF}

constructor TMainWindowBase.Create;
begin
  inherited;
  // MainWindow.xaml(1): <Window> attributes
  Title := 'Typewriter';
  Width := 1100;
  Height := 860;
  MinWidth := 640;
  MinHeight := 480;
  Backdrop := TWinUIBackdrop.None;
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
  AppTitleBar := FindElement<TWinUITitleBar>('AppTitleBar');
  AppMenu := FindElement<TWinUIMenuBar>('AppMenu');
  MenuNew := FindElement<TWinUIMenuFlyoutItem>('MenuNew');
  MenuOpen := FindElement<TWinUIMenuFlyoutItem>('MenuOpen');
  MenuSave := FindElement<TWinUIMenuFlyoutItem>('MenuSave');
  MenuSaveAs := FindElement<TWinUIMenuFlyoutItem>('MenuSaveAs');
  MenuExit := FindElement<TWinUIMenuFlyoutItem>('MenuExit');
  MenuUndo := FindElement<TWinUIMenuFlyoutItem>('MenuUndo');
  MenuRedo := FindElement<TWinUIMenuFlyoutItem>('MenuRedo');
  MenuCut := FindElement<TWinUIMenuFlyoutItem>('MenuCut');
  MenuCopy := FindElement<TWinUIMenuFlyoutItem>('MenuCopy');
  MenuPaste := FindElement<TWinUIMenuFlyoutItem>('MenuPaste');
  MenuTypeClipboard := FindElement<TWinUIMenuFlyoutItem>('MenuTypeClipboard');
  MenuDelete := FindElement<TWinUIMenuFlyoutItem>('MenuDelete');
  MenuSelectAll := FindElement<TWinUIMenuFlyoutItem>('MenuSelectAll');
  MenuTimeDate := FindElement<TWinUIMenuFlyoutItem>('MenuTimeDate');
  MenuPageBreak := FindElement<TWinUIMenuFlyoutItem>('MenuPageBreak');
  ThemeLight := FindElement<TWinUIRadioMenuFlyoutItem>('ThemeLight');
  ThemeDark := FindElement<TWinUIRadioMenuFlyoutItem>('ThemeDark');
  ThemeSystem := FindElement<TWinUIRadioMenuFlyoutItem>('ThemeSystem');
  Width40 := FindElement<TWinUIRadioMenuFlyoutItem>('Width40');
  Width54 := FindElement<TWinUIRadioMenuFlyoutItem>('Width54');
  Width64 := FindElement<TWinUIRadioMenuFlyoutItem>('Width64');
  Width72 := FindElement<TWinUIRadioMenuFlyoutItem>('Width72');
  MenuWider := FindElement<TWinUIMenuFlyoutItem>('MenuWider');
  MenuNarrower := FindElement<TWinUIMenuFlyoutItem>('MenuNarrower');
  MenuRightToLeft := FindElement<TWinUIToggleMenuFlyoutItem>('MenuRightToLeft');
  MenuPrevPage := FindElement<TWinUIMenuFlyoutItem>('MenuPrevPage');
  MenuNextPage := FindElement<TWinUIMenuFlyoutItem>('MenuNextPage');
  MenuLamp := FindElement<TWinUIToggleMenuFlyoutItem>('MenuLamp');
  MenuStatusBar := FindElement<TWinUIToggleMenuFlyoutItem>('MenuStatusBar');
  MenuSound := FindElement<TWinUIToggleMenuFlyoutItem>('MenuSound');
  MenuBell := FindElement<TWinUIToggleMenuFlyoutItem>('MenuBell');
  Volume25 := FindElement<TWinUIRadioMenuFlyoutItem>('Volume25');
  Volume50 := FindElement<TWinUIRadioMenuFlyoutItem>('Volume50');
  Volume80 := FindElement<TWinUIRadioMenuFlyoutItem>('Volume80');
  Volume100 := FindElement<TWinUIRadioMenuFlyoutItem>('Volume100');
  DeskArea := FindElement<TWinUIGrid>('DeskArea');
  Input := FindElement<TWinUITextBox>('Input');
  Stage := FindElement<TWinUIGrid>('Stage');
  ContextCut := FindElement<TWinUIMenuFlyoutItem>('ContextCut');
  ContextCopy := FindElement<TWinUIMenuFlyoutItem>('ContextCopy');
  ContextPaste := FindElement<TWinUIMenuFlyoutItem>('ContextPaste');
  ContextSelectAll := FindElement<TWinUIMenuFlyoutItem>('ContextSelectAll');
  Sheet := FindElement<TWinUICanvas>('Sheet');
  Paper := FindElement<TWinUIBorder>('Paper');
  Lamp := FindElement<TWinUICanvas>('Lamp');
  Beam := FindElement<TWinUICanvas>('Beam');
  BeamImage := FindElement<TWinUIImage>('BeamImage');
  Marks := FindElement<TWinUIGrid>('Marks');
  CaretBar := FindElement<TWinUIRectangle>('CaretBar');
  Ink := FindElement<TWinUIGrid>('Ink');
  Placeholder := FindElement<TWinUITextBlock>('Placeholder');
  GripLeft := FindElement<TWinUIBorder>('GripLeft');
  GripRight := FindElement<TWinUIBorder>('GripRight');
  Head := FindElement<TWinUICanvas>('Head');
  Typebar := FindElement<TWinUICanvas>('Typebar');
  StrikeLight := FindElement<TWinUIEllipse>('StrikeLight');
  PowerLight := FindElement<TWinUIEllipse>('PowerLight');
  MarginLight := FindElement<TWinUIEllipse>('MarginLight');
  WidthBadge := FindElement<TWinUIBorder>('WidthBadge');
  WidthBadgeText := FindElement<TWinUITextBlock>('WidthBadgeText');
  PageBar := FindElement<TWinUIBorder>('PageBar');
  FirstPageButton := FindElement<TWinUIButton>('FirstPageButton');
  PrevPageButton := FindElement<TWinUIButton>('PrevPageButton');
  PageNumberText := FindElement<TWinUITextBlock>('PageNumberText');
  NextPageButton := FindElement<TWinUIButton>('NextPageButton');
  LastPageButton := FindElement<TWinUIButton>('LastPageButton');
  NewPageButton := FindElement<TWinUIButton>('NewPageButton');
  StatusBar := FindElement<TWinUIBorder>('StatusBar');
  PositionText := FindElement<TWinUITextBlock>('PositionText');
  CountText := FindElement<TWinUITextBlock>('CountText');
  PageText := FindElement<TWinUITextBlock>('PageText');
  DirectionText := FindElement<TWinUITextBlock>('DirectionText');
  WidthText := FindElement<TWinUITextBlock>('WidthText');
  SoundText := FindElement<TWinUITextBlock>('SoundText');
  // Event wiring
  // MainWindow.xaml(14): Loaded="RootLoaded"
  Root.Loaded.Add(NotifyProc<TWinUIRoutedEventArgs>('RootLoaded'));
  // MainWindow.xaml(86): Click="MenuNewClick"
  MenuNew.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuNewClick'));
  // MainWindow.xaml(87): Click="MenuOpenClick"
  MenuOpen.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuOpenClick'));
  // MainWindow.xaml(88): Click="MenuSaveClick"
  MenuSave.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuSaveClick'));
  // MainWindow.xaml(89): Click="MenuSaveAsClick"
  MenuSaveAs.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuSaveAsClick'));
  // MainWindow.xaml(91): Click="MenuExitClick"
  MenuExit.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuExitClick'));
  // MainWindow.xaml(94): Click="MenuUndoClick"
  MenuUndo.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuUndoClick'));
  // MainWindow.xaml(95): Click="MenuRedoClick"
  MenuRedo.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuRedoClick'));
  // MainWindow.xaml(97): Click="MenuCutClick"
  MenuCut.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuCutClick'));
  // MainWindow.xaml(98): Click="MenuCopyClick"
  MenuCopy.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuCopyClick'));
  // MainWindow.xaml(99): Click="MenuPasteClick"
  MenuPaste.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuPasteClick'));
  // MainWindow.xaml(100): Click="MenuTypeClipboardClick"
  MenuTypeClipboard.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuTypeClipboardClick'));
  // MainWindow.xaml(101): Click="MenuDeleteClick"
  MenuDelete.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuDeleteClick'));
  // MainWindow.xaml(103): Click="MenuSelectAllClick"
  MenuSelectAll.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuSelectAllClick'));
  // MainWindow.xaml(104): Click="MenuTimeDateClick"
  MenuTimeDate.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuTimeDateClick'));
  // MainWindow.xaml(105): Click="MenuPageBreakClick"
  MenuPageBreak.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuPageBreakClick'));
  // MainWindow.xaml(109): Click="ThemeLightClick"
  ThemeLight.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ThemeLightClick'));
  // MainWindow.xaml(110): Click="ThemeDarkClick"
  ThemeDark.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ThemeDarkClick'));
  // MainWindow.xaml(111): Click="ThemeSystemClick"
  ThemeSystem.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('ThemeSystemClick'));
  // MainWindow.xaml(114): Click="Width40Click"
  Width40.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Width40Click'));
  // MainWindow.xaml(115): Click="Width54Click"
  Width54.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Width54Click'));
  // MainWindow.xaml(116): Click="Width64Click"
  Width64.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Width64Click'));
  // MainWindow.xaml(117): Click="Width72Click"
  Width72.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Width72Click'));
  // MainWindow.xaml(119): Click="MenuWiderClick"
  MenuWider.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuWiderClick'));
  // MainWindow.xaml(120): Click="MenuNarrowerClick"
  MenuNarrower.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuNarrowerClick'));
  // MainWindow.xaml(122): Click="MenuRightToLeftClick"
  MenuRightToLeft.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuRightToLeftClick'));
  // MainWindow.xaml(124): Click="MenuPrevPageClick"
  MenuPrevPage.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuPrevPageClick'));
  // MainWindow.xaml(125): Click="MenuNextPageClick"
  MenuNextPage.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuNextPageClick'));
  // MainWindow.xaml(127): Click="MenuLampClick"
  MenuLamp.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuLampClick'));
  // MainWindow.xaml(128): Click="MenuStatusBarClick"
  MenuStatusBar.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuStatusBarClick'));
  // MainWindow.xaml(131): Click="MenuSoundClick"
  MenuSound.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuSoundClick'));
  // MainWindow.xaml(132): Click="MenuBellClick"
  MenuBell.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuBellClick'));
  // MainWindow.xaml(134): Click="Volume25Click"
  Volume25.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Volume25Click'));
  // MainWindow.xaml(135): Click="Volume50Click"
  Volume50.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Volume50Click'));
  // MainWindow.xaml(136): Click="Volume80Click"
  Volume80.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Volume80Click'));
  // MainWindow.xaml(137): Click="Volume100Click"
  Volume100.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('Volume100Click'));
  // MainWindow.xaml(146): PreviewKeyDown="InputPreviewKeyDown"
  Input.OnPreviewKeyDown := TWinUIKeyRoutedEventHandler(PublishedMethod('InputPreviewKeyDown'));
  // MainWindow.xaml(146): PreviewKeyUp="InputPreviewKeyUp"
  Input.OnPreviewKeyUp := TWinUIKeyRoutedEventHandler(PublishedMethod('InputPreviewKeyUp'));
  // MainWindow.xaml(146): TextChanged="InputTextChanged"
  Input.TextChanged.Add(NotifyProc<TWinUITextChangedEventArgs>('InputTextChanged'));
  // MainWindow.xaml(146): TextCompositionEnded="InputCompositionEnded"
  Input.TextCompositionEnded.Add(NotifyProc<TWinUITextCompositionEndedEventArgs>('InputCompositionEnded'));
  // MainWindow.xaml(146): TextCompositionStarted="InputCompositionStarted"
  Input.TextCompositionStarted.Add(NotifyProc<TWinUITextCompositionStartedEventArgs>('InputCompositionStarted'));
  // MainWindow.xaml(154): DoubleTapped="StageDoubleTapped"
  Stage.OnDoubleTapped := TWinUIDoubleTappedRoutedEventHandler(PublishedMethod('StageDoubleTapped'));
  // MainWindow.xaml(154): PointerCaptureLost="StagePointerCaptureLost"
  Stage.OnPointerCaptureLost := TWinUIPointerRoutedEventHandler(PublishedMethod('StagePointerCaptureLost'));
  // MainWindow.xaml(154): PointerMoved="StagePointerMoved"
  Stage.OnPointerMoved := TWinUIPointerRoutedEventHandler(PublishedMethod('StagePointerMoved'));
  // MainWindow.xaml(154): PointerPressed="StagePointerPressed"
  Stage.OnPointerPressed := TWinUIPointerRoutedEventHandler(PublishedMethod('StagePointerPressed'));
  // MainWindow.xaml(154): PointerReleased="StagePointerReleased"
  Stage.OnPointerReleased := TWinUIPointerRoutedEventHandler(PublishedMethod('StagePointerReleased'));
  // MainWindow.xaml(154): PointerWheelChanged="StagePointerWheelChanged"
  Stage.OnPointerWheelChanged := TWinUIPointerRoutedEventHandler(PublishedMethod('StagePointerWheelChanged'));
  // MainWindow.xaml(163): Click="MenuCutClick"
  ContextCut.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuCutClick'));
  // MainWindow.xaml(164): Click="MenuCopyClick"
  ContextCopy.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuCopyClick'));
  // MainWindow.xaml(165): Click="MenuPasteClick"
  ContextPaste.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuPasteClick'));
  // MainWindow.xaml(167): Click="MenuSelectAllClick"
  ContextSelectAll.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('MenuSelectAllClick'));
  // MainWindow.xaml(289): Click="FirstPageButtonClick"
  FirstPageButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('FirstPageButtonClick'));
  // MainWindow.xaml(293): Click="PrevPageButtonClick"
  PrevPageButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('PrevPageButtonClick'));
  // MainWindow.xaml(299): Click="NextPageButtonClick"
  NextPageButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NextPageButtonClick'));
  // MainWindow.xaml(303): Click="LastPageButtonClick"
  LastPageButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('LastPageButtonClick'));
  // MainWindow.xaml(308): Click="NewPageButtonClick"
  NewPageButton.Click.Add(NotifyProc<TWinUIRoutedEventArgs>('NewPageButtonClick'));
  // MainWindow.xaml(1): TitleBar="AppTitleBar"
  UseTitleBar(AppTitleBar);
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
