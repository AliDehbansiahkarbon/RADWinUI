unit RADWinUI.Wizard.Templates;

{
  The files of a new RADWinUI application, as the File > New wizard writes
  them. No ToolsAPI and no WinUI here: the wizard package calls
  WriteProject, and tests/Wizard calls it outside the IDE to build and run the
  result.

    <Name>.dpr            program: TWinUIApp.Run(TMainWindow)
    <Name>.dproj          Win64 (default) and Win32, RADWinUI unit search path, pre-build
                          runs XamlCodeGen, post-build copies the bootstrap DLL,
                          both through scripts\RADWinUI-*.cmd of the RADWinUI folder
    MainWindow.xaml       the window, edited by the user, DataContextType="TMainViewModel"
    MainWindow.pas        the window class with its handlers, edited by the user
    MainViewModel.pas     the view model the window binds to (typed ViewModel property)
    MainWindow.Xaml.pas   generated from MainWindow.xaml by XamlCodeGen: by the wizard
                          right after writing the files, and before every build
}

interface

uses
  System.SysUtils;

const
  /// <summary>An MSBuild error line for build events that cannot find the RADWinUI folder.</summary>
  MissingRootError = 'RADWinUI : error RW1002 : RADWinUI was not found. Set the RADWINUI_ROOT environment variable ' +
    'to the RADWinUI folder, then build again.';
  /// <summary>The project group that builds RADWinUI for this IDE.</summary>
  RADWinUIGroup = {$IFDEF CPUX64}'RADWinUI.groupproj'{$ELSE}'RADWinUI32.groupproj'{$ENDIF};

type
  /// <summary>Blank: one window. Navigation: a NavigationView with pages. Tabs: a TabView with pages.</summary>
  TWizardTemplate = (wtBlank, wtNavigation, wtTabs);
  TWizardTheme = (wthSystem, wthDark, wthLight);
  TWizardBackdrop = (wbNone, wbMica, wbMicaAlt, wbAcrylic);
  TWizardPlatforms = (wpWin64AndWin32, wpWin64);
  /// <summary>Small app: the exe and the bootstrap DLL. Self-contained: the Windows App Runtime beside the exe.</summary>
  TWizardDeployment = (wdSmall, wdSelfContained);
  TWizardStart = (wsCenterScreen, wsDefault);
  /// <summary>The preview host the IDE starts for the project: any (the newest build), 64-bit or 32-bit.</summary>
  TWizardPreview = (wpvAny, wpvWin64, wpvWin32);

  /// <summary>
  ///   The choices of the New RADWinUI Application dialog. Default(TWizardOptions)
  ///   is the plain project: one window with the counter, no backdrop, both
  ///   platforms, a small app, the RAD Studio icon.
  /// </summary>
  TWizardOptions = record
    Template: TWizardTemplate;
    /// <summary>The window title, '' for "RADWinUI Application".</summary>
    Title: string;
    /// <summary>The window size, 0 for the template's own.</summary>
    Width, Height: Integer;
    /// <summary>The smallest window size, 0 for none.</summary>
    MinWidth, MinHeight: Integer;
    Start: TWizardStart;
    Theme: TWizardTheme;
    Backdrop: TWizardBackdrop;
    /// <summary>The content goes into the title bar, a WinUI TitleBar shows the title.</summary>
    CustomTitleBar: Boolean;
    /// <summary>A settings page with the theme choice (and the style, with the Styler). Not for wtBlank.</summary>
    SettingsPage: Boolean;
    /// <summary>A TWinUIStyler in the main window.</summary>
    Styler: Boolean;
    /// <summary>The Styler's Preset, '' for Fluent.</summary>
    StylePreset: string;
    /// <summary>'' follows the Windows accent, '#RRGGBB' a fixed accent (with the Styler only).</summary>
    AccentColor: string;
    Platforms: TWizardPlatforms;
    Deployment: TWizardDeployment;
    /// <summary>AppDataModule.pas (data module AppData) with a FireDAC connection, query and data source.</summary>
    DataModule: Boolean;
    /// <summary>The languages of Strings\&lt;language&gt;\Resources.resw, comma separated, '' for none.</summary>
    Languages: string;
    /// <summary>An .ico file copied into the project as &lt;Name&gt;_Icon.ico, '' for the RAD Studio icon.</summary>
    IconFile: string;
    Preview: TWizardPreview;
    /// <summary>The whole text of the main content file (ContentUnit) written by AI, '' for the template's.</summary>
    AIContent: string;
  end;

  TWizardProject = record
    /// <summary>Program name, a Pascal identifier (also the .dpr and .dproj name).</summary>
    Name: string;
    /// <summary>Folder of the new project, created when missing.</summary>
    Directory: string;
    /// <summary>RADWinUI checkout (src, tools, third_party).</summary>
    Root: string;
    /// <summary>Windows App SDK release folder name under third_party, for example 2.6.5.</summary>
    SdkRelease: string;
    Options: TWizardOptions;
  end;

const
  /// <summary>The Styler presets the wizard offers, in the order of TWinUIStylerPreset (Custom left out).</summary>
  WizardStylePresets: array[0..19] of string = ('Fluent', 'Sapphire', 'Emerald', 'Rubellite', 'Topaz', 'Amethyst',
    'Aquamarine', 'Peridot', 'Tourmaline', 'Onyx', 'Diamond', 'Coral', 'Lagoon', 'Iris', 'Amber', 'Violet', 'Sunset',
    'Mint', 'Aurora', 'Ocean');
  /// <summary>The property of the .dproj that names the preview host's platform.</summary>
  PreviewPlatformProperty = 'RADWinUIPreviewPlatform';

/// <summary>Checks the name and folder, returns '' or the reason they cannot be used.</summary>
function ValidateProject(const AProject: TWizardProject): string;
/// <summary>Checks the options alone, returns '' or the reason they cannot be used.</summary>
function ValidateOptions(const AOptions: TWizardOptions): string;
/// <summary>ABase plus the first number from 1 whose folder in ALocation does not exist yet: WinUIApp1, WinUIApp2...</summary>
function FreeProjectName(const ALocation, ABase: string): string;
/// <summary>The template's own window size.</summary>
procedure TemplateSize(ATemplate: TWizardTemplate; out AWidth, AHeight, AMinWidth, AMinHeight: Integer);
/// <summary>The languages of AOptions.Languages, en-US first when it is one of them.</summary>
function WizardLanguages(const AOptions: TWizardOptions): TArray<string>;

/// <summary>The unit that holds the main content: MainWindow (wtBlank) or HomePage.</summary>
function ContentUnit(const AOptions: TWizardOptions): string;
/// <summary>
///   The XAML of ContentUnit with its content panel empty, for AI to fill in.
///   ACursor is the 0-based index inside that panel.
/// </summary>
function EmptyContentXaml(const AProject: TWizardProject; out ACursor: Integer): string;
/// <summary>
///   AXaml (an AI answer for ContentUnit) made safe to build: {Binding} attributes
///   to properties the view model does not have are removed. AHandlers gets the
///   methods its event attributes name, for empty handlers in the unit.
/// </summary>
function PrepareAIContent(const AXaml: string; out AHandlers: TArray<string>): string;

function ProjectSource(const AProject: TWizardProject): string;
function ProjectFile(const AProject: TWizardProject): string;
function MainWindowXaml(const AProject: TWizardProject): string;
function MainWindowUnit(const AProject: TWizardProject): string;
function MainViewModelUnit: string;
/// <summary>Command line that generates MainWindow.Xaml.pas (also the project's pre-build event).</summary>
function XamlCodeGenCommand(const AProject: TWizardProject): string;

/// <summary>Checks a new window's unit name in ADirectory, returns '' or the reason it cannot be used.</summary>
function ValidateWindow(const ADirectory, AUnitName: string): string;
/// <summary>The XAML of a new window class AClassName.</summary>
function WindowXaml(const AClassName, ATitle: string): string;
/// <summary>The unit AUnitName with the window class AClassName and its Close handler.</summary>
function WindowUnit(const AUnitName, AClassName: string): string;
/// <summary>
///   Writes AUnitName.xaml and AUnitName.pas (class T + AUnitName) in ADirectory,
///   XamlCodeGen generates AUnitName.Xaml.pas from them.
/// </summary>
procedure WriteWindow(const ADirectory, AUnitName: string);
/// <summary>
///   Adds a window to a project's .dpr and .dproj files, for builds outside the
///   IDE (the IDE wizard adds the units through ToolsAPI instead).
/// </summary>
procedure AddWindowToProjectFiles(const ADProjPath, AUnitName: string);
type
  /// <summary>
  ///   What File > New adds to a project: a window, a page, a user control, or
  ///   the strings of one language (Strings\<language>\Resources.resw).
  /// </summary>
  TWizardFileKind = (fkWindow, fkPage, fkUserControl, fkResource);

/// <summary>
///   Checks a new unit name in ADirectory (a language such as de-DE for fkResource),
///   returns '' or the reason it cannot be used.
/// </summary>
function ValidateNewFile(const ADirectory, AUnitName: string; AKind: TWizardFileKind): string;
/// <summary>The XAML of a new page class AClassName.</summary>
function PageXaml(const AClassName, ATitle: string): string;
/// <summary>The unit AUnitName with the page class AClassName.</summary>
function PageUnit(const AUnitName, AClassName: string): string;
/// <summary>The XAML of a new user control class AClassName.</summary>
function UserControlXaml(const AClassName, ACaption: string): string;
/// <summary>The unit AUnitName with the user control class AClassName and one property.</summary>
function UserControlUnit(const AUnitName, AClassName: string): string;
/// <summary>
///   Writes AUnitName.xaml and AUnitName.pas (class T + AUnitName) of a window,
///   page or user control in ADirectory, XamlCodeGen generates AUnitName.Xaml.pas.
///   fkResource writes Strings\<AUnitName>\Resources.resw, a copy of the en-US one
///   to translate when the project has it.
/// </summary>
procedure WriteNewFile(const ADirectory, AUnitName: string; AKind: TWizardFileKind);
/// <summary>The path of the Resources.resw of ALanguage in a project folder.</summary>
function ResourceFilePath(const ADirectory, ALanguage: string): string;

/// <summary>Writes the project files, returns the .dproj path. MainWindow.Xaml.pas comes from XamlCodeGenCommand.</summary>
function WriteProject(const AProject: TWizardProject): string;

/// <summary>The SDK release recorded in Root\build\WindowsAppSDK.json ("release").</summary>
function ReadSdkRelease(const ARoot: string): string;

implementation

uses
  Winapi.Windows,
  System.IOUtils,
  System.StrUtils,
  System.RegularExpressions,
  System.JSON;

const
  CRLF = #13#10;

function Lines(const AText: array of string): string;
var
  S: string;
begin
  Result := '';
  for S in AText do
    Result := Result + S + CRLF;
end;

function XmlEscape(const S: string): string;
begin
  Result := S.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;').Replace('"', '&quot;');
end;

function IsIdentifier(const S: string): Boolean;
var
  I: Integer;
begin
  Result := (S <> '') and CharInSet(S[1], ['A'..'Z', 'a'..'z', '_']);
  for I := 2 to Length(S) do
    Result := Result and CharInSet(S[I], ['A'..'Z', 'a'..'z', '0'..'9', '_']);
end;

function CodeGenExe(const ARoot: string): string;
begin
  Result := TPath.Combine(ARoot, 'bin\XamlCodeGen.exe');
end;

const
  DefaultTitle = 'RADWinUI Application';
  // Where EmptyContentXaml leaves the content panel open for AI
  AIMarker = '<!--RADWinUI:AI-->';
  // Event attributes an AI answer may use, each gets an empty handler (Sender: TObject)
  KnownEvents: array[0..25] of string = ('Click', 'Checked', 'Unchecked', 'Indeterminate', 'Toggled',
    'SelectionChanged', 'TextChanged', 'ValueChanged', 'Tapped', 'DoubleTapped', 'RightTapped', 'ItemClick',
    'ItemInvoked', 'DateChanged', 'SelectedDateChanged', 'TimeChanged', 'SelectedTimeChanged', 'QuerySubmitted',
    'SuggestionChosen', 'Loaded', 'KeyDown', 'GotFocus', 'LostFocus', 'Opened', 'Closed', 'Invoked');

/// An open array as a dynamic array, to join lists with +
function Strs(const AItems: array of string): TArray<string>;
var
  I: Integer;
begin
  SetLength(Result, Length(AItems));
  for I := 0 to High(AItems) do
    Result[I] := AItems[I];
end;

function Pick(ACondition: Boolean; const AYes: TArray<string>): TArray<string>;
begin
  if ACondition then
    Result := AYes
  else
    Result := nil;
end;

function ValidateOptions(const AOptions: TWizardOptions): string;
var
  Language: string;
  Known: Boolean;
  Preset: string;
begin
  if (AOptions.Width < 0) or (AOptions.Height < 0) or (AOptions.MinWidth < 0) or (AOptions.MinHeight < 0) or
    (AOptions.Width > 10000) or (AOptions.Height > 10000) then
    Exit('The window size must be a number from 0 to 10000 (0 for the template''s size).');
  if ((AOptions.Width > 0) and (AOptions.Width < 160)) or ((AOptions.Height > 0) and (AOptions.Height < 120)) then
    Exit('The window must be at least 160 x 120.');
  if ((AOptions.Width > 0) and (AOptions.MinWidth > AOptions.Width)) or
    ((AOptions.Height > 0) and (AOptions.MinHeight > AOptions.Height)) then
    Exit('The smallest window size cannot be larger than the window size.');
  if AOptions.SettingsPage and (AOptions.Template = wtBlank) then
    Exit('A settings page needs the Navigation or the Tabs template.');
  if AOptions.StylePreset <> '' then
  begin
    Known := False;
    for Preset in WizardStylePresets do
      Known := Known or SameText(Preset, AOptions.StylePreset);
    if not Known then
      Exit(AOptions.StylePreset + ' is not a style of the Styler.');
  end;
  if AOptions.AccentColor <> '' then
  begin
    if not AOptions.Styler then
      Exit('A fixed accent colour needs the Styler.');
    if (Length(AOptions.AccentColor) <> 7) or (AOptions.AccentColor[1] <> '#') or
      (StrToIntDef('$' + Copy(AOptions.AccentColor, 2, 6), -1) < 0) then
      Exit('Write the accent colour as #RRGGBB, for example #0078D4.');
  end;
  for Language in WizardLanguages(AOptions) do
    if not IsValidLocaleName(PChar(Language)) then
      Exit(Language + ' is not a language. Name languages such as en-US, de-DE or fr-FR, separated by commas.');
  if AOptions.IconFile <> '' then
  begin
    if not SameText(ExtractFileExt(AOptions.IconFile), '.ico') then
      Exit('The app icon must be an .ico file.');
    if not FileExists(AOptions.IconFile) then
      Exit('The icon ' + AOptions.IconFile + ' does not exist.');
  end;
  Result := '';
end;

function ValidateProject(const AProject: TWizardProject): string;
const
  OwnUnits: array[0..4] of string = ('MainWindow', 'MainViewModel', 'HomePage', 'SettingsPage', 'AppDataModule');
var
  OwnUnit: string;
begin
  if not IsIdentifier(AProject.Name) then
    Exit('The project name must be a Pascal identifier (letters, digits, underscore).');
  for OwnUnit in OwnUnits do
    if SameText(AProject.Name, OwnUnit) then
      Exit(AProject.Name + ' is the name of a unit of the project; choose another project name.');
  if AProject.Directory = '' then
    Exit('Choose a folder for the project.');
  if FileExists(TPath.Combine(AProject.Directory, AProject.Name + '.dproj')) then
    Exit('The folder already has a project with these files.');
  for OwnUnit in OwnUnits do
    if FileExists(TPath.Combine(AProject.Directory, OwnUnit + '.pas')) then
      Exit('The folder already has a project with these files.');
  if not FileExists(CodeGenExe(AProject.Root)) then
    Exit('RADWinUI at ' + AProject.Root + ' is not built: bin\XamlCodeGen.exe is missing. ' +
      'Open ' + RADWinUIGroup + ' there and use Build All, then try again.');
  Result := ValidateOptions(AProject.Options);
end;

function FreeProjectName(const ALocation, ABase: string): string;
var
  I: Integer;
begin
  for I := 1 to 9999 do
  begin
    Result := ABase + IntToStr(I);
    if (ALocation = '') or not TDirectory.Exists(TPath.Combine(ALocation, Result)) then
      Exit;
  end;
end;

procedure TemplateSize(ATemplate: TWizardTemplate; out AWidth, AHeight, AMinWidth, AMinHeight: Integer);
begin
  if ATemplate = wtBlank then
  begin
    AWidth := 480;
    AHeight := 320;
    AMinWidth := 0;
    AMinHeight := 0;
  end
  else
  begin
    AWidth := 1000;
    AHeight := 680;
    AMinWidth := 640;
    AMinHeight := 480;
  end;
end;

function WizardLanguages(const AOptions: TWizardOptions): TArray<string>;
var
  Part, Language, Known: string;
  Seen: Boolean;
begin
  Result := nil;
  for Part in AOptions.Languages.Split([',', ';', ' ']) do
  begin
    Language := Part.Trim;
    if Language = '' then
      Continue;
    Seen := False;
    for Known in Result do
      Seen := Seen or SameText(Known, Language);
    if Seen then
      Continue;
    // The default language of RADWinUI.Resources goes first: the others start as its copy
    if SameText(Language, 'en-US') then
      Result := Strs(['en-US']) + Result
    else
      Result := Result + [Language];
  end;
end;

function SearchPath(const ARoot: string): string;
begin
  Result := TPath.Combine(ARoot, 'src\Interop') + ';' + TPath.Combine(ARoot, 'src\Generated') + ';' +
    TPath.Combine(ARoot, 'src\Runtime') + ';' + TPath.Combine(ARoot, 'src\Framework');
end;

/// The bootstrap DLL of the SDK for AArch, win-x64 or win-x86
function BootstrapDll(const AProject: TWizardProject; const AArch: string): string;
begin
  Result := TPath.Combine(AProject.Root, 'third_party\WindowsAppSDK\' + AProject.SdkRelease +
    '\Microsoft.WindowsAppSDK.Foundation\runtimes\' + AArch + '\native\Microsoft.WindowsAppRuntime.Bootstrap.dll');
end;

function ReadSdkRelease(const ARoot: string): string;
var
  Json: TJSONValue;
begin
  Json := TJSONObject.ParseJSONValue(TFile.ReadAllText(TPath.Combine(ARoot, 'build\WindowsAppSDK.json')));
  try
    if (Json = nil) or not Json.TryGetValue<string>('release', Result) then
      raise Exception.Create('build\WindowsAppSDK.json has no "release"');
  finally
    Json.Free;
  end;
end;

function HasPages(const AOptions: TWizardOptions): Boolean;
begin
  Result := AOptions.Template <> wtBlank;
end;

function HasSettings(const AOptions: TWizardOptions): Boolean;
begin
  Result := HasPages(AOptions) and AOptions.SettingsPage;
end;

function ContentUnit(const AOptions: TWizardOptions): string;
begin
  if HasPages(AOptions) then
    Result := 'HomePage'
  else
    Result := 'MainWindow';
end;

function WindowTitle(const AOptions: TWizardOptions): string;
begin
  Result := AOptions.Title.Trim;
  if Result = '' then
    Result := DefaultTitle;
end;

function PresetName(const AOptions: TWizardOptions): string;
var
  Preset: string;
begin
  Result := 'Fluent';
  for Preset in WizardStylePresets do
    if SameText(Preset, AOptions.StylePreset) then
      Result := Preset;
end;

/// The lines of a list, the last one closed with AClose
function CloseLast(const ALines: TArray<string>; const AClose: string): TArray<string>;
begin
  Result := Copy(ALines);
  if Length(Result) > 0 then
    Result[High(Result)] := Result[High(Result)] + AClose;
end;

function Indented(const ALines: TArray<string>; const AIndent: string): TArray<string>;
var
  I: Integer;
begin
  SetLength(Result, Length(ALines));
  for I := 0 to High(ALines) do
    if ALines[I] = '' then
      Result[I] := ''
    else
      Result[I] := AIndent + ALines[I];
end;

/// The XML namespaces of a new file, and RADWinUI's own with the Styler
function Namespaces(AWithOwnControls: Boolean): TArray<string>;
begin
  Result := [
    '    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"',
    '    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"',
    '    xmlns:d="http://schemas.microsoft.com/expression/blend/2008"',
    '    xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"'];
  if AWithOwnControls then
    Result := Result + ['    xmlns:rw="using:RADWinUI.Controls"'];
  Result := Result + ['    mc:Ignorable="d"'];
end;

/// The counter of the templates: a TextBlock bound to the view model and a button, placed by Margin
function CounterLines(const AOptions: TWizardOptions): TArray<string>;
var
  Uid: string;
begin
  Uid := '';
  if Length(WizardLanguages(AOptions)) > 0 then
    Uid := ' x:Uid="IncrementButton"'; // its Content comes from Strings\<language>\Resources.resw
  Result := [
    '<!-- {Binding} paths and converters are checked when the project builds;',
    '     d:Text is what Tools > RADWinUI Preview shows (the app ignores it) -->',
    '<TextBlock x:Name="CounterText" FontSize="32"',
    '           HorizontalAlignment="Left" VerticalAlignment="Top" Margin="32,32,0,0"',
    '           Text="{Binding Count, Converter={StaticResource Format}, ConverterParameter=''Count: %s''}"',
    '           d:Text="Count: 42"/>',
    '<Button x:Name="IncrementButton"' + Uid + ' Content="Increment"',
    '        HorizontalAlignment="Left" VerticalAlignment="Top" Margin="32,100,0,0"/>'];
end;

/// The children of the content panel: the counter, or AI's place
function ContentLines(const AOptions: TWizardOptions; AEmpty: Boolean): TArray<string>;
begin
  if AEmpty then
    Result := [AIMarker]
  else
    Result := CounterLines(AOptions);
end;

function RootBackground(const AOptions: TWizardOptions): string;
begin
  if AOptions.Backdrop <> wbNone then
    Result := 'Transparent' // the backdrop shows through
  else if AOptions.Styler then
    Result := '{ThemeResource StylerBaseBrush}'
  else
    Result := '{ThemeResource ApplicationPageBackgroundThemeBrush}';
end;

function StylerLine(const AOptions: TWizardOptions; const ARowAttribute: string): string;
const
  Themes: array[TWizardTheme] of string = ('SystemDefault', 'Dark', 'Light');
begin
  Result := '<rw:Styler x:Name="AppStyler"' + ARowAttribute + ' Theme="' + Themes[AOptions.Theme] + '" Preset="' +
    PresetName(AOptions) + '"';
  if AOptions.AccentColor <> '' then
    Result := Result + ' AccentMode="Manual" AccentColor="' + AOptions.AccentColor.ToUpper + '"';
  // The user's choice on the settings page is kept for the next start
  if HasSettings(AOptions) then
    Result := Result + ' RememberChoice="True"';
  Result := Result + ' StyledTitleBar="True"/>';
end;

function WindowStart(const AOptions: TWizardOptions): TArray<string>;
const
  Backdrops: array[TWizardBackdrop] of string = ('', 'Mica', 'MicaAlt', 'Acrylic');
var
  Width, Height, MinWidth, MinHeight: Integer;
  Size: string;
begin
  TemplateSize(AOptions.Template, Width, Height, MinWidth, MinHeight);
  if AOptions.Width > 0 then
    Width := AOptions.Width;
  if AOptions.Height > 0 then
    Height := AOptions.Height;
  if (AOptions.MinWidth > 0) or (AOptions.MinHeight > 0) then
  begin
    MinWidth := AOptions.MinWidth;
    MinHeight := AOptions.MinHeight;
  end;
  Size := '    Title="' + XmlEscape(WindowTitle(AOptions)) + '" Width="' + IntToStr(Width) + '" Height="' +
    IntToStr(Height) + '"';
  if MinWidth > 0 then
    Size := Size + ' MinWidth="' + IntToStr(MinWidth) + '"';
  if MinHeight > 0 then
    Size := Size + ' MinHeight="' + IntToStr(MinHeight) + '"';
  Result := Strs(['<Window']) + Namespaces(AOptions.Styler) + ['    x:Class="TMainWindow"', Size];
  if AOptions.Start = wsCenterScreen then
    Result := Result + ['    WindowStartupLocation="CenterScreen"'];
  if AOptions.Backdrop <> wbNone then
    Result := Result + ['    Backdrop="' + Backdrops[AOptions.Backdrop] + '"'];
  if AOptions.CustomTitleBar then
    Result := Result + ['    TitleBar="AppTitleBar"'];
  if not HasPages(AOptions) then
    Result := Result + ['    DataContextType="TMainViewModel"'];
  Result := CloseLast(Result, '>');
end;

/// The root Grid of the main window around AContent: the title bar row, the content, the Styler
function WindowBody(const AOptions: TWizardOptions; const AContent: TArray<string>;
  const AComment: TArray<string>): TArray<string>;
var
  Row: string;
begin
  Result := AComment + Strs(['<Grid RequestedTheme="Default" Background="' + RootBackground(AOptions) + '">']);
  Row := '';
  if AOptions.CustomTitleBar then
  begin
    Result := Result + Indented(Strs([
      '<Grid.RowDefinitions>',
      '    <RowDefinition Height="Auto"/>',
      '    <RowDefinition Height="*"/>',
      '</Grid.RowDefinitions>',
      '<!-- The window''s title bar: drags the window, the caption buttons stay on the right -->',
      '<TitleBar x:Name="AppTitleBar" Title="' + XmlEscape(WindowTitle(AOptions)) + '"/>']), '    ');
    Row := ' Grid.Row="1"';
  end;
  Result := Result + Indented(AContent, '    ');
  if AOptions.Styler then
    Result := Result + Indented(Strs([
      '<!-- The look of the whole app: non-visual, shown as an icon in the designer only -->',
      StylerLine(AOptions, Row)]), '    ');
  Result := Result + ['</Grid>'];
end;

function MainWindowLines(const AProject: TWizardProject; AEmpty: Boolean): TArray<string>;
var
  O: TWizardOptions;
  Content: TArray<string>;
  Row: string;
begin
  O := AProject.Options;
  Row := '';
  if O.CustomTitleBar then
    Row := ' Grid.Row="1"';
  case O.Template of
    wtNavigation:
      begin
        // The menu items name their page class in Tag, the frame shows one page at a time
        Content := Strs([
          '<!-- The menu items name their page class in Tag, the frame shows one page at a time -->',
          '<NavigationView x:Name="Nav"' + Row + ' PaneDisplayMode="Left" IsBackButtonVisible="Visible"',
          '                OpenPaneLength="220" PaneTitle="' + XmlEscape(WindowTitle(O)) + '"' +
            IfThen(HasSettings(O), '', ' IsSettingsVisible="False"') + '>',
          '    <NavigationView.MenuItems>',
          '        <NavigationViewItem Content="Home" Tag="THomePage">',
          '            <NavigationViewItem.Icon><FontIcon Glyph="&#xE80F;"/></NavigationViewItem.Icon>',
          '        </NavigationViewItem>',
          '    </NavigationView.MenuItems>',
          '    <Frame x:Name="ContentFrame" Padding="32,24,32,24"/>',
          '</NavigationView>']);
        Result := WindowStart(O) + Indented(WindowBody(O, Content, nil), '    ') + ['</Window>'];
      end;
    wtTabs:
      begin
        Content := Strs([
          '<!-- Each tab shows a page in its own frame -->',
          '<TabView x:Name="Tabs"' + Row + ' IsAddTabButtonVisible="False">',
          '    <TabViewItem Header="Home" IsClosable="False">',
          '        <Frame x:Name="HomeFrame" Padding="32,24,32,24"/>',
          '    </TabViewItem>']);
        if HasSettings(O) then
          Content := Content + [
            '    <TabViewItem Header="Settings" IsClosable="False">',
            '        <Frame x:Name="SettingsFrame" Padding="32,24,32,24"/>',
            '    </TabViewItem>'];
        Content := Content + ['</TabView>'];
        Result := WindowStart(O) + Indented(WindowBody(O, Content, nil), '    ') + ['</Window>'];
      end;
  else
    if O.CustomTitleBar then
      Content := Strs(['<!-- A Grid: in the RADWinUI designer, controls go where you drop them (Margin) -->',
        '<Grid Grid.Row="1">']) + Indented(ContentLines(O, AEmpty), '    ') + ['</Grid>']
    else
      Content := ContentLines(O, AEmpty);
    if O.CustomTitleBar then
      Result := WindowStart(O) + Indented(WindowBody(O, Content, nil), '    ') + ['</Window>']
    else
      Result := WindowStart(O) + Indented(WindowBody(O, Content,
        ['<!-- A Grid: in the RADWinUI designer, controls go where you drop them (Margin) -->']), '    ') +
        ['</Window>'];
  end;
end;

function HomePageLines(const AProject: TWizardProject; AEmpty: Boolean): TArray<string>;
begin
  Result := Strs(['<Page']) + Namespaces(False) + [
    '    x:Class="THomePage"',
    '    DataContextType="TMainViewModel">',
    '    <!-- A Grid: in the RADWinUI designer, controls go where you drop them (Margin) -->',
    '    <Grid>'] + Indented(ContentLines(AProject.Options, AEmpty), '        ') + [
    '    </Grid>',
    '</Page>'];
end;

function JoinLines(const ALines: TArray<string>): string;
begin
  Result := Lines(ALines);
end;

function EmptyContentXaml(const AProject: TWizardProject; out ACursor: Integer): string;
begin
  if HasPages(AProject.Options) then
    Result := JoinLines(HomePageLines(AProject, True))
  else
    Result := JoinLines(MainWindowLines(AProject, True));
  ACursor := Pos(AIMarker, Result) - 1;
  // The marker's line stays, empty, as the place inside the panel
  Result := StringReplace(Result, AIMarker, '', []);
end;

function PrepareAIContent(const AXaml: string; out AHandlers: TArray<string>): string;
var
  Match: TMatch;
  Event, Name, Known: string;
  Seen: Boolean;
begin
  // {Binding} to anything but the view model's Count would stop the build (unknown path)
  Result := TRegEx.Replace(AXaml, '\s+[A-Za-z_][\w.:]*="\{Binding\s+(?!Count[\s,}])[^"]*"', '');
  AHandlers := nil;
  for Match in TRegEx.Matches(Result, '\s([A-Za-z]+)="([A-Za-z_]\w*)"') do
  begin
    Name := Match.Groups[2].Value;
    for Event in KnownEvents do
      if Match.Groups[1].Value = Event then
      begin
        Seen := False;
        for Known in AHandlers do
          Seen := Seen or SameText(Known, Name);
        if not Seen then
          AHandlers := AHandlers + [Name];
      end;
  end;
end;

function ProjectSource(const AProject: TWizardProject): string;
var
  Units, Body: TArray<string>;
begin
  Units := Strs(['  RADWinUI.Runtime.Bootstrap,', '  RADWinUI.Forms,', '  MainViewModel in ''MainViewModel.pas'',']);
  if AProject.Options.DataModule then
    Units := Units + ['  AppDataModule in ''AppDataModule.pas'' {AppData: TDataModule},'];
  if HasPages(AProject.Options) then
    Units := Units + ['  HomePage.Xaml in ''HomePage.Xaml.pas'',', '  HomePage in ''HomePage.pas'','];
  if HasSettings(AProject.Options) then
    Units := Units + ['  SettingsPage.Xaml in ''SettingsPage.Xaml.pas'',', '  SettingsPage in ''SettingsPage.pas'','];
  Units := Units + ['  MainWindow.Xaml in ''MainWindow.Xaml.pas'',', '  MainWindow in ''MainWindow.pas'';'];
  if AProject.Options.DataModule then
    Body := [
      '  // The data module first, so the window finds its data sources by name',
      '  AppData := TAppData.Create(nil);',
      '  try',
      '    TWinUIApp.Run(TMainWindow);',
      '  finally',
      '    AppData.Free;',
      '  end;']
  else
    Body := ['  TWinUIApp.Run(TMainWindow);'];
  // {$R *.res} like a VCL project: the IDE and MSBuild write <Name>.res from Icon_MainIcon
  Result := Lines(Strs([
    'program ' + AProject.Name + ';',
    '',
    '{ A RADWinUI application. The window is MainWindow.xaml with its code in MainWindow.pas. }',
    '',
    'uses']) + Units + [
    '',
    '{$R *.res}',
    '',
    'begin',
    '  {$IFDEF DEBUG}',
    '  ReportMemoryLeaksOnShutdown := True;',
    '  // When the post-build copy did not run, load the bootstrap DLL from RADWinUI',
    '  TWinAppRuntime.FallbackFolder := ''' + ExtractFileDir(ExtractFileDir(ExtractFileDir(BootstrapDll(AProject, 'win-x64')))) +
      '\'' + {$IFDEF CPUX86}''win-x86''{$ELSE}''win-x64''{$ENDIF} + ''\native'';',
    '  {$ENDIF}'] + Body + [
    'end.']);
end;

function MainWindowXaml(const AProject: TWizardProject): string;
begin
  if (AProject.Options.AIContent <> '') and not HasPages(AProject.Options) then
    Exit(AProject.Options.AIContent);
  Result := JoinLines(MainWindowLines(AProject, False));
end;

function HomePageXaml(const AProject: TWizardProject): string;
begin
  if AProject.Options.AIContent <> '' then
    Exit(AProject.Options.AIContent);
  Result := JoinLines(HomePageLines(AProject, False));
end;

/// The published handlers of a content unit: the counter's, or those an AI answer names
procedure ContentHandlers(const AProject: TWizardProject; AIsContent: Boolean; out ADeclarations,
  AImplementations: TArray<string>; const AClassName: string);
var
  Handlers: TArray<string>;
  Handler: string;
begin
  ADeclarations := [];
  AImplementations := [];
  if not AIsContent then
    Exit;
  if AProject.Options.AIContent = '' then
  begin
    ADeclarations := [
      '    // Published methods named <x:Name><Event> are wired automatically;',
      '    // Click="MethodName" in the XAML works too.',
      '    procedure IncrementButtonClick(Sender: TObject);'];
    AImplementations := [
      'procedure ' + AClassName + '.IncrementButtonClick(Sender: TObject);',
      'begin',
      '  ViewModel.Count := ViewModel.Count + 1; // the bound TextBlock follows',
      'end;',
      ''];
    Exit;
  end;
  PrepareAIContent(AProject.Options.AIContent, Handlers);
  if Length(Handlers) > 0 then
    ADeclarations := ['    // The event attributes of the XAML name these methods'];
  for Handler in Handlers do
  begin
    ADeclarations := ADeclarations + ['    procedure ' + Handler + '(Sender: TObject);'];
    AImplementations := AImplementations + [
      'procedure ' + AClassName + '.' + Handler + '(Sender: TObject);',
      'begin',
      '  // ' + Handler + ' of ' + ContentUnit(AProject.Options) + '.xaml',
      'end;',
      ''];
  end;
end;

function MainWindowUnit(const AProject: TWizardProject): string;
const
  ElementThemes: array[TWizardTheme] of string = ('', 'TWinUIElementTheme.Dark', 'TWinUIElementTheme.Light');
var
  O: TWizardOptions;
  Interfaces, Body, Declarations, Implementations, Fields, Destroying: TArray<string>;
begin
  O := AProject.Options;
  ContentHandlers(AProject, not HasPages(O), Declarations, Implementations, 'TMainWindow');
  Interfaces := Strs(['  RADWinUI.Xaml,', '  RADWinUI.Dialogs,   // ShowMessage, MessageDlg, InputBox... as in Vcl.Dialogs']);
  if not HasPages(O) then
    Interfaces := Interfaces + ['  MainViewModel,'];
  Interfaces := Interfaces + ['  MainWindow.Xaml;'];
  Body := Strs(['  AppWindow.TitleBar.PreferredTheme := TWinUITitleBarTheme.UseDefaultAppMode;']);
  // Without a Styler the window keeps the theme itself, the Styler's Theme does it otherwise
  if not O.Styler and (O.Theme <> wthSystem) then
    Body := Body + ['  Theme := ' + ElementThemes[O.Theme] + ';'];
  Destroying := [];
  case O.Template of
    wtNavigation:
      if HasSettings(O) then
        Body := Body + [
          '  // Menu clicks, the settings item and the back button drive the frame',
          '  ContentFrame.AttachNavigationView(Nav, [THomePage], TSettingsPage);',
          '  ContentFrame.Navigate(THomePage);']
      else
        Body := Body + [
          '  // Menu clicks and the back button drive the frame',
          '  ContentFrame.AttachNavigationView(Nav, [THomePage]);',
          '  ContentFrame.Navigate(THomePage);'];
    wtTabs:
      begin
        Body := Body + ['  HomeFrame.Navigate(THomePage);'];
        if HasSettings(O) then
          Body := Body + [
            '  // Once TWinUIApp.MainWindow is set: the settings page reads its Theme',
            '  TWinUIApp.Queue(',
            '    procedure',
            '    begin',
            '      SettingsFrame.Navigate(TSettingsPage);',
            '    end);'];
      end;
  else
    Body := Body + ['  ViewModel := TMainViewModel.Create; // typed by DataContextType; also sets DataContext'];
    Destroying := ['  ViewModel.Free;'];
  end;
  Fields := Strs(['    constructor Create; override;']);
  if Length(Destroying) > 0 then
    Fields := Fields + ['    destructor Destroy; override;'];
  Result := Lines(Strs([
    'unit MainWindow;',
    '',
    'interface',
    '',
    'uses']) + Interfaces + [
    '',
    'type',
    '  TMainWindow = class(TMainWindowBase)   // TMainWindowBase is generated from MainWindow.xaml',
    '  public'] + Fields + Pick(Length(Declarations) > 0, Strs(['  published'])) + Declarations + [
    '  end;',
    '',
    'implementation',
    ''] + Pick(HasPages(O), Strs(['uses', '  HomePage' + IfThen(HasSettings(O), ',' + CRLF + '  SettingsPage', '') +
    IfThen((O.Template = wtTabs) and HasSettings(O), ',' + CRLF + '  RADWinUI.Forms', '') + ';',
    ''])) + [
    'constructor TMainWindow.Create;',
    'begin',
    '  inherited;'] + Body + [
    'end;',
    ''] + Pick(Length(Destroying) > 0, Strs(['destructor TMainWindow.Destroy;', 'begin']) + Destroying +
    ['  inherited;', 'end;', '']) + Implementations + [
    'end.']);
end;

function HomePageUnit(const AProject: TWizardProject): string;
var
  Declarations, Implementations: TArray<string>;
begin
  ContentHandlers(AProject, True, Declarations, Implementations, 'THomePage');
  Result := Lines(Strs([
    'unit HomePage;',
    '',
    'interface',
    '',
    'uses',
    '  RADWinUI.Xaml,',
    '  RADWinUI.Dialogs,   // ShowMessage, MessageDlg, InputBox... as in Vcl.Dialogs',
    '  MainViewModel,',
    '  HomePage.Xaml;',
    '',
    'type',
    '  // Shown by a frame: Frame.Navigate(THomePage)',
    '  THomePage = class(THomePageBase)   // generated from HomePage.xaml',
    '  public',
    '    constructor Create; override;',
    '    destructor Destroy; override;']) + Pick(Length(Declarations) > 0, Strs(['  published'])) + Declarations + [
    '  end;',
    '',
    'implementation',
    '',
    'constructor THomePage.Create;',
    'begin',
    '  inherited;',
    '  KeepAlive := True; // the frame shows this instance again, with its view model',
    '  ViewModel := TMainViewModel.Create; // typed by DataContextType; also sets DataContext',
    'end;',
    '',
    'destructor THomePage.Destroy;',
    'begin',
    '  ViewModel.Free;',
    '  inherited;',
    'end;',
    ''] + Implementations + [
    'end.']);
end;

function SettingsPageXaml(const AProject: TWizardProject): string;
var
  Styles: TArray<string>;
  Preset: string;
begin
  Styles := [];
  if AProject.Options.Styler then
  begin
    Styles := Strs(['        <ComboBox x:Name="StyleChoice" Header="Style" MinWidth="240" SelectionChanged="StyleChoiceChanged">']);
    for Preset in WizardStylePresets do
      Styles := Styles + ['            <ComboBoxItem Content="' + Preset + '"/>'];
    Styles := Styles + ['        </ComboBox>'];
  end;
  Result := Lines(Strs(['<Page']) + Namespaces(False) + [
    '    x:Class="TSettingsPage">',
    '    <StackPanel Spacing="16" MaxWidth="560" HorizontalAlignment="Left">',
    '        <TextBlock Text="Settings" Style="{StaticResource TitleTextBlockStyle}"/>',
    '        <RadioButtons x:Name="ThemeChoice" Header="Theme" SelectionChanged="ThemeChoiceChanged">',
    '            <RadioButton Content="System default"/>',
    '            <RadioButton Content="Dark"/>',
    '            <RadioButton Content="Light"/>',
    '        </RadioButtons>'] + Styles + [
    '        <TextBlock TextWrapping="Wrap" Opacity="0.7"',
    '                   Text="' + XmlEscape(WindowTitle(AProject.Options)) + ' is a RADWinUI application."/>',
    '    </StackPanel>',
    '</Page>']);
end;

function SettingsPageUnit(const AProject: TWizardProject): string;
begin
  if AProject.Options.Styler then
    Result := Lines([
      'unit SettingsPage;',
      '',
      'interface',
      '',
      'uses',
      '  RADWinUI.Xaml,',
      '  RADWinUI.Pages,',
      '  RADWinUI.Styler,',
      '  SettingsPage.Xaml;',
      '',
      'type',
      '  // The theme and the style of the app, through the main window''s Styler',
      '  TSettingsPage = class(TSettingsPageBase)   // generated from SettingsPage.xaml',
      '  protected',
      '    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;',
      '  published',
      '    procedure ThemeChoiceChanged(Sender: TObject);',
      '    procedure StyleChoiceChanged(Sender: TObject);',
      '  end;',
      '',
      'implementation',
      '',
      'procedure TSettingsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);',
      'begin',
      '  if TWinUIStyler.Current = nil then',
      '    Exit;',
      '  // The items are in the order of TWinUIStylerTheme and TWinUIStylerPreset',
      '  ThemeChoice.SelectedIndex := Ord(TWinUIStyler.Current.Theme);',
      '  if TWinUIStyler.Current.Preset <> TWinUIStylerPreset.Custom then',
      '    StyleChoice.SelectedIndex := Ord(TWinUIStyler.Current.Preset);',
      'end;',
      '',
      'procedure TSettingsPage.ThemeChoiceChanged(Sender: TObject);',
      'begin',
      '  if (TWinUIStyler.Current <> nil) and (ThemeChoice.SelectedIndex >= 0) then',
      '    TWinUIStyler.Current.Theme := TWinUIStylerTheme(ThemeChoice.SelectedIndex);',
      'end;',
      '',
      'procedure TSettingsPage.StyleChoiceChanged(Sender: TObject);',
      'begin',
      '  if (TWinUIStyler.Current <> nil) and (StyleChoice.SelectedIndex >= 0) then',
      '    TWinUIStyler.Current.Preset := TWinUIStylerPreset(StyleChoice.SelectedIndex);',
      'end;',
      '',
      'end.'])
  else
    Result := Lines([
      'unit SettingsPage;',
      '',
      'interface',
      '',
      'uses',
      '  RADWinUI.Xaml,',
      '  RADWinUI.Forms,',
      '  RADWinUI.Pages,',
      '  SettingsPage.Xaml;',
      '',
      'type',
      '  // The theme of the app: the main window''s Theme',
      '  TSettingsPage = class(TSettingsPageBase)   // generated from SettingsPage.xaml',
      '  protected',
      '    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;',
      '  published',
      '    procedure ThemeChoiceChanged(Sender: TObject);',
      '  end;',
      '',
      'implementation',
      '',
      'const',
      '  // In the order of the radio buttons',
      '  Themes: array[0..2] of TWinUIElementTheme = (TWinUIElementTheme.Default, TWinUIElementTheme.Dark,',
      '    TWinUIElementTheme.Light);',
      '',
      'procedure TSettingsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);',
      'var',
      '  I: Integer;',
      'begin',
      '  for I := Low(Themes) to High(Themes) do',
      '    if TWinUIApp.MainWindow.Theme = Themes[I] then',
      '      ThemeChoice.SelectedIndex := I;',
      'end;',
      '',
      'procedure TSettingsPage.ThemeChoiceChanged(Sender: TObject);',
      'begin',
      '  if ThemeChoice.SelectedIndex >= 0 then',
      '    TWinUIApp.MainWindow.Theme := Themes[ThemeChoice.SelectedIndex];',
      'end;',
      '',
      'end.']);
end;

function DataModuleUnit: string;
begin
  Result := Lines([
    'unit AppDataModule;',
    '',
    '{',
    '  The data of the app: a FireDAC connection, a query and a data source for',
    '  the Data Controls (DataSource="QuerySource" in the XAML). Double-click',
    '  Connection to choose a database, then set the SQL of Query.',
    '}',
    '',
    'interface',
    '',
    'uses',
    '  System.SysUtils,',
    '  System.Classes,',
    '  Data.DB,',
    '  FireDAC.Stan.Intf,',
    '  FireDAC.Stan.Option,',
    '  FireDAC.Stan.Error,',
    '  FireDAC.UI.Intf,',
    '  FireDAC.Phys.Intf,',
    '  FireDAC.Stan.Def,',
    '  FireDAC.Stan.Pool,',
    '  FireDAC.Stan.Async,',
    '  FireDAC.Phys,',
    '  FireDAC.ConsoleUI.Wait,',
    '  FireDAC.Stan.Param,',
    '  FireDAC.DatS,',
    '  FireDAC.DApt.Intf,',
    '  FireDAC.DApt,',
    '  FireDAC.Comp.DataSet,',
    '  FireDAC.Comp.Client;',
    '',
    'type',
    '  TAppData = class(TDataModule)',
    '    Connection: TFDConnection;',
    '    Query: TFDQuery;',
    '    QuerySource: TDataSource;',
    '  end;',
    '',
    'var',
    '  AppData: TAppData;',
    '',
    'implementation',
    '',
    '{%CLASSGROUP ''System.Classes.TPersistent''}',
    '',
    '{$R *.dfm}',
    '',
    'initialization',
    '  // A WinUI app has no VCL: FireDAC shows its wait cursor through FireDAC.ConsoleUI.Wait',
    '  FFDGUIxProvider := ''Console'';',
    '',
    'end.']);
end;

function DataModuleForm: string;
begin
  Result := Lines([
    'object AppData: TAppData',
    '  Height = 240',
    '  Width = 420',
    '  object Connection: TFDConnection',
    '    LoginPrompt = False',
    '    Left = 48',
    '    Top = 32',
    '  end',
    '  object Query: TFDQuery',
    '    Connection = Connection',
    '    Left = 160',
    '    Top = 32',
    '  end',
    '  object QuerySource: TDataSource',
    '    DataSet = Query',
    '    Left = 272',
    '    Top = 32',
    '  end',
    'end']);
end;

/// Deploy.cmd: Deploy-App.ps1 of the RADWinUI folder for this project, in its deployment mode
function DeployScript(const AProject: TWizardProject): string;
const
  Modes: array[TWizardDeployment] of string = ('a small app (the exe and the bootstrap DLL; the user installs the ' +
    'Windows App Runtime once)', 'a self-contained app (the Windows App Runtime beside the exe; nothing to install)');
  Switches: array[TWizardDeployment] of string = ('', ' -SelfContained');
begin
  Result := Lines([
    '@echo off',
    'rem Builds ' + AProject.Name + ' in Release and writes the folder to ship in Deploy\<platform>:',
    'rem ' + Modes[AProject.Options.Deployment] + '.',
    'rem Usage: Deploy.cmd [Win64^|Win32]. See docs\DEPLOYMENT.md of RADWinUI; sign the exe afterwards.',
    'setlocal',
    'set "PLATFORM=%~1"',
    'if "%PLATFORM%"=="" set "PLATFORM=Win64"',
    'set "ROOT=%RADWINUI_ROOT%"',
    'if "%ROOT%"=="" set "ROOT=' + AProject.Root + '"',
    'powershell -NoProfile -ExecutionPolicy Bypass -File "%ROOT%\scripts\Deploy-App.ps1" -Project "%~dp0' +
      AProject.Name + '.dpr" -Platform %PLATFORM% -Out "%~dp0Deploy\%PLATFORM%"' +
      Switches[AProject.Options.Deployment],
    'exit /b %ERRORLEVEL%']);
end;

function MainViewModelUnit: string;
begin
  Result := Lines([
    'unit MainViewModel;',
    '',
    '{ What MainWindow.xaml binds to: published properties; Changed updates the bindings. }',
    '',
    'interface',
    '',
    'uses',
    '  RADWinUI.Binding;',
    '',
    'type',
    '  TMainViewModel = class(TWinUIBindableObject)',
    '  private',
    '    FCount: Integer;',
    '    procedure SetCount(AValue: Integer);',
    '  published',
    '    property Count: Integer read FCount write SetCount;',
    '  end;',
    '',
    'implementation',
    '',
    'procedure TMainViewModel.SetCount(AValue: Integer);',
    'begin',
    '  if FCount = AValue then',
    '    Exit;',
    '  FCount := AValue;',
    '  Changed(''Count'');',
    'end;',
    '',
    'end.']);
end;

function XamlCodeGenCommand(const AProject: TWizardProject): string;
begin
  // A folder argument means every .xaml file in it
  Result := '"' + CodeGenExe(AProject.Root) + '" "' + AProject.Directory + '"';
end;

function IconName(const AProject: TWizardProject): string;
begin
  Result := AProject.Name + '_Icon.ico';
end;

function ProjectFile(const AProject: TWizardProject): string;
const
  Previews: array[TWizardPreview] of string = ('', 'Win64', 'Win32');
var
  Name, PreBuild, PostBuild, Icon, Win32Enabled, Language: string;
  O: TWizardOptions;
  Items, Extra: TArray<string>;
begin
  Name := AProject.Name;
  O := AProject.Options;
  // The build events call the shared scripts of the RADWinUI folder: $(RADWinUIRoot) is the
  // folder the project was made with, unless RADWINUI_ROOT names another one. Paths start
  // from $(MSBuildProjectDirectory), which never ends with a backslash, in the IDE and in
  // MSBuild alike, $(PROJECTDIR) does in one and not in the other. Each event is one line,
  // because the IDE joins event lines with "&&".
  PreBuild := 'if not exist "$(RADWinUIRoot)\scripts\RADWinUI-PreBuild.cmd" (echo ' + MissingRootError +
    ' & exit 1) else call "$(RADWinUIRoot)\scripts\RADWinUI-PreBuild.cmd" "$(MSBuildProjectDirectory)"';
  // The DLL goes to the project's own exe folder, $(DCC_ExeOutput), created when missing,
  // in the architecture of $(Platform)
  PostBuild := 'call "$(RADWinUIRoot)\scripts\RADWinUI-PostBuild.cmd" "$(MSBuildProjectDirectory)\$(DCC_ExeOutput)" "$(MSBuildProjectDirectory)" "$(Platform)"';
  // The RAD Studio icon of a new VCL project, or the app's own; Project > Options > Application > Icon changes it
  if O.IconFile <> '' then
    Icon := IconName(AProject)
  else
    Icon := '$(BDS)\bin\delphi_PROJECTICON.ico';
  if O.Platforms = wpWin64 then
    Win32Enabled := 'False'
  else
    Win32Enabled := 'True';
  Extra := [];
  if O.Preview <> wpvAny then
    // Tools > RADWinUI Preview starts the preview host of this platform for the project
    Extra := Strs(['        <' + PreviewPlatformProperty + '>' + Previews[O.Preview] + '</' + PreviewPlatformProperty + '>']);
  Items := Strs(['        <DCCReference Include="MainViewModel.pas"/>']);
  if O.DataModule then
    Items := Items + [
      '        <DCCReference Include="AppDataModule.pas">',
      '            <Form>AppData</Form>',
      '            <FormType>dfm</FormType>',
      '            <DesignClass>TDataModule</DesignClass>',
      '        </DCCReference>'];
  if HasPages(O) then
    Items := Items + [
      '        <DCCReference Include="HomePage.Xaml.pas"/>',
      '        <DCCReference Include="HomePage.pas"/>',
      '        <None Include="HomePage.xaml"/>'];
  if HasSettings(O) then
    Items := Items + [
      '        <DCCReference Include="SettingsPage.Xaml.pas"/>',
      '        <DCCReference Include="SettingsPage.pas"/>',
      '        <None Include="SettingsPage.xaml"/>'];
  Items := Items + [
    '        <DCCReference Include="MainWindow.Xaml.pas"/>',
    '        <DCCReference Include="MainWindow.pas"/>',
    '        <None Include="MainWindow.xaml"/>'];
  for Language in WizardLanguages(O) do
    Items := Items + ['        <None Include="Strings\' + Language + '\Resources.resw"/>'];
  Items := Items + ['        <None Include="Deploy.cmd"/>'];
  Result := Lines(Strs([
    '<Project xmlns="http://schemas.microsoft.com/developer/msbuild/2003">',
    '    <PropertyGroup>',
    '        <ProjectGuid>' + TGUID.NewGuid.ToString + '</ProjectGuid>',
    '        <ProjectVersion>20.4</ProjectVersion>',
    '        <FrameworkType>VCL</FrameworkType>',
    '        <Base>True</Base>',
    '        <Config Condition="''$(Config)''==''''">Debug</Config>',
    '        <Platform Condition="''$(Platform)''==''''">Win64</Platform>',
    '        <ProjectName Condition="''$(ProjectName)''==''''">' + Name + '</ProjectName>',
    // A bit per platform: 1 Win32, 2 Win64
    '        <TargetedPlatforms>' + IfThen(O.Platforms = wpWin64, '2', '3') + '</TargetedPlatforms>',
    '        <AppType>Application</AppType>',
    '        <MainSource>' + Name + '.dpr</MainSource>',
    '    </PropertyGroup>',
    '    <PropertyGroup>',
    '        <RADWinUIRoot Condition="''$(RADWinUIRoot)''=='''' and ''$(RADWINUI_ROOT)''!=''''">$(RADWINUI_ROOT)</RADWinUIRoot>',
    '        <RADWinUIRoot Condition="''$(RADWinUIRoot)''==''''">' + XmlEscape(AProject.Root) + '</RADWinUIRoot>']) +
    Extra + [
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Config)''==''Base'' or ''$(Base)''!=''''">',
    '        <Base>true</Base>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="(''$(Platform)''==''Win32'' and ''$(Base)''==''true'') or ''$(Base_Win32)''!=''''">',
    '        <Base_Win32>true</Base_Win32>',
    '        <CfgParent>Base</CfgParent>',
    '        <Base>true</Base>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="(''$(Platform)''==''Win64'' and ''$(Base)''==''true'') or ''$(Base_Win64)''!=''''">',
    '        <Base_Win64>true</Base_Win64>',
    '        <CfgParent>Base</CfgParent>',
    '        <Base>true</Base>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Config)''==''Debug'' or ''$(Cfg_1)''!=''''">',
    '        <Cfg_1>true</Cfg_1>',
    '        <CfgParent>Base</CfgParent>',
    '        <Base>true</Base>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Config)''==''Release'' or ''$(Cfg_2)''!=''''">',
    '        <Cfg_2>true</Cfg_2>',
    '        <CfgParent>Base</CfgParent>',
    '        <Base>true</Base>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Base)''!=''''">',
    '        <SanitizedProjectName>' + Name + '</SanitizedProjectName>',
    '        <Icon_MainIcon>' + Icon + '</Icon_MainIcon>',
    '        <DCC_DcuOutput>.\$(Platform)\$(Config)\dcu</DCC_DcuOutput>',
    '        <DCC_ExeOutput>.\$(Platform)\$(Config)</DCC_ExeOutput>',
    '        <DCC_Namespace>System;Winapi;System.Win;$(DCC_Namespace)</DCC_Namespace>',
    '        <DCC_UnitSearchPath>' + XmlEscape(SearchPath('$(RADWinUIRoot)')) + ';$(DCC_UnitSearchPath)</DCC_UnitSearchPath>',
    '        <DCC_UsePackage></DCC_UsePackage>',
    '        <PreBuildEvent><![CDATA[' + PreBuild + ']]></PreBuildEvent>',
    '        <PreBuildEventIgnoreExitCode>False</PreBuildEventIgnoreExitCode>',
    '        <PostBuildEvent><![CDATA[' + PostBuild + ']]></PostBuildEvent>',
    '        <PostBuildEventIgnoreExitCode>False</PostBuildEventIgnoreExitCode>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Base_Win32)''!=''''">',
    '        <AppDPIAwarenessMode>PerMonitorV2</AppDPIAwarenessMode>',
    '        <Manifest_File>$(BDS)\bin\default_app.manifest</Manifest_File>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Base_Win64)''!=''''">',
    '        <AppDPIAwarenessMode>PerMonitorV2</AppDPIAwarenessMode>',
    '        <Manifest_File>$(BDS)\bin\default_app.manifest</Manifest_File>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Cfg_1)''!=''''">',
    '        <DCC_Define>DEBUG;$(DCC_Define)</DCC_Define>',
    '        <DCC_DebugDCUs>true</DCC_DebugDCUs>',
    '        <DCC_Optimize>false</DCC_Optimize>',
    '        <DCC_GenerateStackFrames>true</DCC_GenerateStackFrames>',
    '        <DCC_DebugInfoInExe>true</DCC_DebugInfoInExe>',
    '    </PropertyGroup>',
    '    <PropertyGroup Condition="''$(Cfg_2)''!=''''">',
    '        <DCC_LocalDebugSymbols>false</DCC_LocalDebugSymbols>',
    '        <DCC_Define>RELEASE;$(DCC_Define)</DCC_Define>',
    '        <DCC_SymbolReferenceInfo>0</DCC_SymbolReferenceInfo>',
    '        <DCC_DebugInformation>0</DCC_DebugInformation>',
    '    </PropertyGroup>',
    '    <ItemGroup>',
    '        <DelphiCompile Include="$(MainSource)">',
    '            <MainSource>MainSource</MainSource>',
    '        </DelphiCompile>'] + Items + [
    '        <BuildConfiguration Include="Base">',
    '            <Key>Base</Key>',
    '        </BuildConfiguration>',
    '        <BuildConfiguration Include="Debug">',
    '            <Key>Cfg_1</Key>',
    '            <CfgParent>Base</CfgParent>',
    '        </BuildConfiguration>',
    '        <BuildConfiguration Include="Release">',
    '            <Key>Cfg_2</Key>',
    '            <CfgParent>Base</CfgParent>',
    '        </BuildConfiguration>',
    '    </ItemGroup>',
    '    <ProjectExtensions>',
    '        <Borland.Personality>Delphi.Personality.12</Borland.Personality>',
    '        <Borland.ProjectType>Application</Borland.ProjectType>',
    '        <BorlandProject>',
    '            <Delphi.Personality>',
    '                <Source>',
    '                    <Source Name="MainSource">' + Name + '.dpr</Source>',
    '                </Source>',
    '            </Delphi.Personality>',
    '            <Platforms>',
    '                <Platform value="Win32">' + Win32Enabled + '</Platform>',
    '                <Platform value="Win64">True</Platform>',
    '            </Platforms>',
    '        </BorlandProject>',
    '        <ProjectFileVersion>12</ProjectFileVersion>',
    '    </ProjectExtensions>',
    '    <Import Project="$(BDS)\Bin\CodeGear.Delphi.Targets" Condition="Exists(''$(BDS)\Bin\CodeGear.Delphi.Targets'')"/>',
    '    <Import Project="$(APPDATA)\Embarcadero\$(BDSAPPDATABASEDIR)\$(PRODUCTVERSION)\UserTools.proj" Condition="Exists(''$(APPDATA)\Embarcadero\$(BDSAPPDATABASEDIR)\$(PRODUCTVERSION)\UserTools.proj'')"/>',
    '</Project>']);
end;

function ValidateWindow(const ADirectory, AUnitName: string): string;
begin
  Result := ValidateNewFile(ADirectory, AUnitName, fkWindow);
end;

function WindowXaml(const AClassName, ATitle: string): string;
begin
  Result := Lines([
    '<Window',
    '    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"',
    '    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"',
    '    x:Class="' + AClassName + '"',
    '    Title="' + XmlEscape(ATitle) + '" Width="400" Height="240"',
    '    WindowStartupLocation="CenterScreen">',
    '    <Grid RequestedTheme="Default" Background="{ThemeResource ApplicationPageBackgroundThemeBrush}">',
    '        <TextBlock x:Name="Message" Text="' + XmlEscape(ATitle) + '" FontSize="24"',
    '                   HorizontalAlignment="Left" VerticalAlignment="Top" Margin="32,32,0,0"/>',
    '        <Button x:Name="CloseButton" Content="Close"',
    '                HorizontalAlignment="Left" VerticalAlignment="Top" Margin="32,88,0,0"/>',
    '    </Grid>',
    '</Window>']);
end;

function WindowUnit(const AUnitName, AClassName: string): string;
begin
  Result := Lines([
    'unit ' + AUnitName + ';',
    '',
    'interface',
    '',
    'uses',
    '  RADWinUI.Xaml,',
    '  RADWinUI.Dialogs,   // ShowMessage, MessageDlg, InputBox... as in Vcl.Dialogs',
    '  ' + AUnitName + '.Xaml;',
    '',
    'type',
    '  ' + AClassName + ' = class(' + AClassName + 'Base)   // generated from ' + AUnitName + '.xaml',
    '  public',
    '    constructor Create; override;',
    '  published',
    '    procedure CloseButtonClick(Sender: TObject);',
    '  end;',
    '',
    'implementation',
    '',
    'constructor ' + AClassName + '.Create;',
    'begin',
    '  inherited;',
    '  AppWindow.TitleBar.PreferredTheme := TWinUITitleBarTheme.UseDefaultAppMode;',
    'end;',
    '',
    'procedure ' + AClassName + '.CloseButtonClick(Sender: TObject);',
    'begin',
    '  Close;',
    'end;',
    '',
    'end.']);
end;

procedure WriteWindow(const ADirectory, AUnitName: string);
var
  Error: string;
  Utf8: TEncoding;
begin
  Error := ValidateWindow(ADirectory, AUnitName);
  if Error <> '' then
    raise EArgumentException.Create(Error);
  Utf8 := TUTF8Encoding.Create(False);
  try
    TFile.WriteAllText(TPath.Combine(ADirectory, AUnitName + '.xaml'), WindowXaml('T' + AUnitName, AUnitName), Utf8);
    TFile.WriteAllText(TPath.Combine(ADirectory, AUnitName + '.pas'), WindowUnit(AUnitName, 'T' + AUnitName), Utf8);
  finally
    Utf8.Free;
  end;
end;

function ValidateNewFile(const ADirectory, AUnitName: string; AKind: TWizardFileKind): string;
const
  Nouns: array[TWizardFileKind] of string = ('window', 'page', 'user control', 'resource');
begin
  if AKind = fkResource then
  begin
    if (AUnitName = '') or not IsValidLocaleName(PChar(AUnitName)) then
      Exit('Name a language such as en-US, de-DE or fa-IR.');
    if FileExists(ResourceFilePath(ADirectory, AUnitName)) then
      Exit('The project already has ' + ExtractRelativePath(IncludeTrailingPathDelimiter(ADirectory),
        ResourceFilePath(ADirectory, AUnitName)) + '.');
    Exit('');
  end;
  if not IsIdentifier(AUnitName) then
    Exit('The ' + Nouns[AKind] + ' unit name must be a Pascal identifier (letters, digits, underscore).');
  if FileExists(TPath.Combine(ADirectory, AUnitName + '.pas')) or
    FileExists(TPath.Combine(ADirectory, AUnitName + '.xaml')) then
    Exit('The project folder already has ' + AUnitName + '.pas or ' + AUnitName + '.xaml.');
  Result := '';
end;

function PageXaml(const AClassName, ATitle: string): string;
begin
  Result := Lines([
    '<Page',
    '    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"',
    '    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"',
    '    x:Class="' + AClassName + '">',
    '    <StackPanel Spacing="12" Margin="32">',
    '        <TextBlock x:Name="PageTitle" Text="' + XmlEscape(ATitle) + '" Style="{StaticResource TitleTextBlockStyle}"/>',
    '        <TextBlock x:Name="ParameterText" Opacity="0.7"/>',
    '        <Button x:Name="BackButton" Content="Back"/>',
    '    </StackPanel>',
    '</Page>']);
end;

function PageUnit(const AUnitName, AClassName: string): string;
begin
  Result := Lines([
    'unit ' + AUnitName + ';',
    '',
    'interface',
    '',
    'uses',
    '  RADWinUI.Xaml,',
    '  RADWinUI.Dialogs,   // ShowMessage, MessageDlg, InputBox... as in Vcl.Dialogs',
    '  RADWinUI.Pages,',
    '  ' + AUnitName + '.Xaml;',
    '',
    'type',
    '  // Shown by a frame: ContentFrame.Navigate(' + AClassName + ') or Navigate(' + AClassName + ', Parameter)',
    '  ' + AClassName + ' = class(' + AClassName + 'Base)   // generated from ' + AUnitName + '.xaml',
    '  protected',
    '    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;',
    '  published',
    '    procedure BackButtonClick(Sender: TObject);',
    '  end;',
    '',
    'implementation',
    '',
    'procedure ' + AClassName + '.NavigatedTo(const AArgs: TWinUINavigationArgs);',
    'begin',
    '  ParameterText.Text := AArgs.Parameter.AsString;',
    '  BackButton.IsEnabled := Frame.CanGoBack;',
    'end;',
    '',
    'procedure ' + AClassName + '.BackButtonClick(Sender: TObject);',
    'begin',
    '  Frame.GoBack;',
    'end;',
    '',
    'end.']);
end;

function UserControlXaml(const AClassName, ACaption: string): string;
begin
  Result := Lines([
    '<UserControl',
    '    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"',
    '    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"',
    '    x:Class="' + AClassName + '">',
    '    <Border Padding="16,12" CornerRadius="8" BorderThickness="1"',
    '            Background="{ThemeResource CardBackgroundFillColorDefaultBrush}"',
    '            BorderBrush="{ThemeResource CardStrokeColorDefaultBrush}">',
    '        <TextBlock x:Name="CaptionText" Text="' + XmlEscape(ACaption) + '"/>',
    '    </Border>',
    '</UserControl>']);
end;

function UserControlUnit(const AUnitName, AClassName: string): string;
var
  XamlName: string;
begin
  XamlName := AClassName.Substring(1);
  Result := Lines([
    'unit ' + AUnitName + ';',
    '',
    'interface',
    '',
    'uses',
    '  RADWinUI.Framework,',
    '  RADWinUI.Xaml,',
    '  RADWinUI.CustomControls,',
    '  ' + AUnitName + '.Xaml;',
    '',
    'type',
    '  // In other XAML of the project: xmlns:local="using:MyApp" and <local:' + XamlName + ' Caption="Hello"/>',
    '  ' + AClassName + ' = class(' + AClassName + 'Base)   // generated from ' + AUnitName + '.xaml',
    '  protected',
    '    // One AddProperty per published property below, the index is its position',
    '    class procedure DefineType(AType: TWinUICustomType); override;',
    '    procedure PropertyChanged(AIndex: Integer); override;',
    '  published',
    '    property Caption: string index 0 read GetText write SetText;',
    '  end;',
    '',
    'implementation',
    '',
    'class procedure ' + AClassName + '.DefineType(AType: TWinUICustomType);',
    'begin',
    '  inherited;',
    '  AType.AddProperty(''Caption'', TWinUIPropertyKind.Text);',
    'end;',
    '',
    'procedure ' + AClassName + '.PropertyChanged(AIndex: Integer);',
    'begin',
    '  CaptionText.Text := Caption;',
    'end;',
    '',
    'end.']);
end;

function ResourceFilePath(const ADirectory, ALanguage: string): string;
begin
  Result := TPath.Combine(ADirectory, 'Strings\' + ALanguage + '\Resources.resw');
end;

procedure WriteResourceFile(const ADirectory, ALanguage: string; const AExtra: string = '');
var
  Default, Path: string;
  Utf8: TEncoding;
begin
  Path := ResourceFilePath(ADirectory, ALanguage);
  ForceDirectories(ExtractFileDir(Path));
  // Another language starts as a copy of the default one, its values to translate
  Default := ResourceFilePath(ADirectory, 'en-US');
  if FileExists(Default) then
  begin
    TFile.Copy(Default, Path);
    Exit;
  end;
  // With a BOM: the IDE editor opens the file as UTF-8, so translations keep their letters
  Utf8 := TUTF8Encoding.Create(True);
  try
    TFile.WriteAllText(Path, Lines([
      '<?xml version="1.0" encoding="utf-8"?>',
      '<root>',
      '  <resheader name="resmimetype"><value>text/microsoft-resx</value></resheader>',
      '  <resheader name="version"><value>2.0</value></resheader>',
      '  <resheader name="reader"><value>System.Resources.ResXResourceReader, System.Windows.Forms, Version=4.0.0.0, ' +
        'Culture=neutral, PublicKeyToken=b77a5c561934e089</value></resheader>',
      '  <resheader name="writer"><value>System.Resources.ResXResourceWriter, System.Windows.Forms, Version=4.0.0.0, ' +
        'Culture=neutral, PublicKeyToken=b77a5c561934e089</value></resheader>',
      '  <!-- <TextBlock x:Uid="Greeting"/> shows Greeting.Text, code reads plain keys:',
      '       TWinUIResources.GetString(''AppName'') -->',
      '  <data name="AppName" xml:space="preserve"><value>' + XmlEscape(ExtractFileName(ExcludeTrailingPathDelimiter(
        ADirectory))) + '</value></data>' + AExtra,
      '</root>']), Utf8);
  finally
    Utf8.Free;
  end;
end;

procedure WriteNewFile(const ADirectory, AUnitName: string; AKind: TWizardFileKind);
var
  Error, ClassName, Xaml, Code: string;
  Utf8: TEncoding;
begin
  Error := ValidateNewFile(ADirectory, AUnitName, AKind);
  if Error <> '' then
    raise EArgumentException.Create(Error);
  if AKind = fkResource then
  begin
    WriteResourceFile(ADirectory, AUnitName);
    Exit;
  end;
  ClassName := 'T' + AUnitName;
  case AKind of
    fkPage:
      begin
        Xaml := PageXaml(ClassName, AUnitName);
        Code := PageUnit(AUnitName, ClassName);
      end;
    fkUserControl:
      begin
        Xaml := UserControlXaml(ClassName, AUnitName);
        Code := UserControlUnit(AUnitName, ClassName);
      end;
  else
    Xaml := WindowXaml(ClassName, AUnitName);
    Code := WindowUnit(AUnitName, ClassName);
  end;
  Utf8 := TUTF8Encoding.Create(False);
  try
    TFile.WriteAllText(TPath.Combine(ADirectory, AUnitName + '.xaml'), Xaml, Utf8);
    TFile.WriteAllText(TPath.Combine(ADirectory, AUnitName + '.pas'), Code, Utf8);
  finally
    Utf8.Free;
  end;
end;
procedure AddWindowToProjectFiles(const ADProjPath, AUnitName: string);
const
  Anchor = '        <BuildConfiguration Include="Base">';
var
  Dpr, DProj, Units: string;
  UsesEnd: Integer;
  Utf8: TEncoding;
begin
  Utf8 := TUTF8Encoding.Create(False);
  try
    // .dpr: append the two units to the uses clause
    Dpr := TFile.ReadAllText(ChangeFileExt(ADProjPath, '.dpr'));
    UsesEnd := Pos(';', Dpr, Pos('uses', Dpr));
    if (Pos('uses', Dpr) = 0) or (UsesEnd = 0) then
      raise Exception.Create('No uses clause in ' + ChangeFileExt(ADProjPath, '.dpr'));
    Units := ',' + CRLF + '  ' + AUnitName + '.Xaml in ''' + AUnitName + '.Xaml.pas'',' + CRLF +
      '  ' + AUnitName + ' in ''' + AUnitName + '.pas''';
    Insert(Units, Dpr, UsesEnd);
    TFile.WriteAllText(ChangeFileExt(ADProjPath, '.dpr'), Dpr, Utf8);
    // .dproj: the units and the XAML file
    DProj := TFile.ReadAllText(ADProjPath);
    if Pos(Anchor, DProj) = 0 then
      raise Exception.Create('Unexpected .dproj layout: ' + ADProjPath);
    DProj := DProj.Replace(Anchor,
      '        <DCCReference Include="' + AUnitName + '.Xaml.pas"/>' + CRLF +
      '        <DCCReference Include="' + AUnitName + '.pas"/>' + CRLF +
      '        <None Include="' + AUnitName + '.xaml"/>' + CRLF + Anchor);
    TFile.WriteAllText(ADProjPath, DProj, Utf8);
  finally
    Utf8.Free;
  end;
end;

function WriteProject(const AProject: TWizardProject): string;
var
  Error, Language, Dir: string;
  Utf8: TEncoding;
  TargetPlatform, Config: string;
  Platforms: TArray<string>;
  Extra: string;

  procedure Put(const AFile, AText: string);
  begin
    TFile.WriteAllText(TPath.Combine(Dir, AFile), AText, Utf8);
  end;

const
  Arch: array[Boolean] of string = ('win-x64', 'win-x86');
begin
  Error := ValidateProject(AProject);
  if Error <> '' then
    raise EArgumentException.Create(Error);
  Dir := AProject.Directory;
  ForceDirectories(Dir);
  Utf8 := TUTF8Encoding.Create(False); // no BOM, like the files the samples use
  try
    Put(AProject.Name + '.dpr', ProjectSource(AProject));
    Put('MainWindow.xaml', MainWindowXaml(AProject));
    Put('MainWindow.pas', MainWindowUnit(AProject));
    Put('MainViewModel.pas', MainViewModelUnit);
    if HasPages(AProject.Options) then
    begin
      Put('HomePage.xaml', HomePageXaml(AProject));
      Put('HomePage.pas', HomePageUnit(AProject));
    end;
    if HasSettings(AProject.Options) then
    begin
      Put('SettingsPage.xaml', SettingsPageXaml(AProject));
      Put('SettingsPage.pas', SettingsPageUnit(AProject));
    end;
    if AProject.Options.DataModule then
    begin
      Put('AppDataModule.pas', DataModuleUnit);
      Put('AppDataModule.dfm', DataModuleForm);
    end;
    Put('Deploy.cmd', DeployScript(AProject));
    if AProject.Options.IconFile <> '' then
      TFile.Copy(AProject.Options.IconFile, TPath.Combine(Dir, IconName(AProject)), True);
    // en-US is written, the other languages start as its copy to translate
    Extra := '';
    if AProject.Options.AIContent = '' then
      Extra := CRLF + '  <data name="IncrementButton.Content" xml:space="preserve"><value>Increment</value></data>';
    for Language in WizardLanguages(AProject.Options) do
      WriteResourceFile(Dir, Language, Extra);
    Result := TPath.Combine(Dir, AProject.Name + '.dproj');
    TFile.WriteAllText(Result, ProjectFile(AProject), Utf8);
    // The exe folders get the bootstrap DLL now, so a first Run works even when the IDE
    // does not run the post-build event (an up-to-date target).
    if AProject.Options.Platforms = wpWin64 then
      Platforms := ['Win64']
    else
      Platforms := ['Win64', 'Win32'];
    for TargetPlatform in Platforms do
      for Config in ['Debug', 'Release'] do
        if FileExists(BootstrapDll(AProject, Arch[TargetPlatform = 'Win32'])) then
        begin
          ForceDirectories(TPath.Combine(Dir, TargetPlatform + '\' + Config));
          TFile.Copy(BootstrapDll(AProject, Arch[TargetPlatform = 'Win32']), TPath.Combine(Dir,
            TargetPlatform + '\' + Config + '\Microsoft.WindowsAppRuntime.Bootstrap.dll'), True);
        end;
  finally
    Utf8.Free;
  end;
end;

end.
