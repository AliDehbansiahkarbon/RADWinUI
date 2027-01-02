program WizardTest;

{
  Checks the File > New wizard templates outside the IDE:
  validation rules, then writes a project with WriteProject.

    WizardTest <RADWinUI root> <output folder> <project name>
    WizardTest <RADWinUI root> <output folder> <project name> <variant>

  The variant (navigation, tabs or blank-options) writes a project with the
  wizard's options instead. scripts\Test-Wizard.ps1 builds and runs them.
}

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  System.IOUtils,
  RADWinUI.Wizard.Templates in '..\..\src\IDE\Wizard\RADWinUI.Wizard.Templates.pas';

var
  Failures: Integer;

procedure Check(ACondition: Boolean; const AWhat: string);
begin
  if ACondition then
    Writeln('  [ok] ', AWhat)
  else
  begin
    Writeln('  [failed] ', AWhat);
    Inc(Failures);
  end;
end;

function Contains(const AFile, AText: string): Boolean;
begin
  Result := FileExists(AFile) and (Pos(AText, TFile.ReadAllText(AFile)) > 0);
end;

function HasUtf8Bom(const AFile: string): Boolean;
var
  Bytes: TBytes;
begin
  Result := FileExists(AFile);
  if Result then
  begin
    Bytes := TFile.ReadAllBytes(AFile);
    Result := (Length(Bytes) >= 3) and (Bytes[0] = $EF) and (Bytes[1] = $BB) and (Bytes[2] = $BF);
  end;
end;

/// A project with the wizard's options: AVariant names the set
procedure WriteVariant(const P: TWizardProject; const AVariant: string);
var
  V: TWizardProject;
  DProj, Dir: string;
  Handlers: TArray<string>;
  Cursor: Integer;
begin
  V := P;
  V.Options := Default(TWizardOptions);
  V.Options.Title := 'Variant ' + AVariant;
  V.Options.Preview := wpvWin32;
  if AVariant = 'navigation' then
  begin
    V.Options.Template := wtNavigation;
    V.Options.SettingsPage := True;
    V.Options.Styler := True;
    V.Options.StylePreset := 'Emerald';
    V.Options.Backdrop := wbMica;
    V.Options.CustomTitleBar := True;
    V.Options.DataModule := True;
    V.Options.Languages := 'de-DE, en-US';
    V.Options.IconFile := TPath.Combine(P.Root, 'src\Framework\RADWinUI.ico');
    V.Options.Platforms := wpWin64;
    V.Options.Deployment := wdSelfContained;
  end
  else if AVariant = 'tabs' then
  begin
    V.Options.Template := wtTabs;
    V.Options.SettingsPage := True;
    V.Options.Theme := wthDark;
    V.Options.Backdrop := wbAcrylic;
    V.Options.Start := wsDefault;
  end
  else if AVariant = 'blank-options' then
  begin
    V.Options.Styler := True;
    V.Options.AccentColor := '#C2410C';
    V.Options.Theme := wthLight;
    V.Options.CustomTitleBar := True;
    V.Options.Width := 640;
    V.Options.Height := 420;
    V.Options.MinWidth := 400;
    V.Options.MinHeight := 300;
    // As the AI answer comes back: the content panel filled, with a handler and a binding it may not use
    V.Options.AIContent := EmptyContentXaml(V, Cursor);
    Check(Cursor > 0, 'AI: the empty content has a place inside its panel');
    V.Options.AIContent := Copy(V.Options.AIContent, 1, Cursor) +
      '<StackPanel Spacing="12" Margin="32"><TextBlock x:Name="Greeting" Text="Hello" ' +
      'Tag="{Binding Missing}"/><Button x:Name="SayButton" Content="Say hello" Click="SayClick"/></StackPanel>' +
      Copy(V.Options.AIContent, Cursor + 1, MaxInt);
    V.Options.AIContent := PrepareAIContent(V.Options.AIContent, Handlers);
    Check((Length(Handlers) = 1) and (Handlers[0] = 'SayClick'), 'AI: the Click attribute names one handler');
    Check(Pos('{Binding Missing}', V.Options.AIContent) = 0, 'AI: a binding the view model cannot serve is removed');
  end
  else
  begin
    Writeln('unknown variant ', AVariant);
    Halt(2);
  end;
  Check(ValidateOptions(V.Options) = '', AVariant + ': the options are valid');
  DProj := WriteProject(V);
  Dir := V.Directory;
  Check(Contains(DProj, '<RADWinUIPreviewPlatform>Win32</RADWinUIPreviewPlatform>'), AVariant + ': .dproj names the 32-bit preview');
  Check(FileExists(TPath.Combine(Dir, 'Deploy.cmd')), AVariant + ': writes Deploy.cmd');
  if AVariant = 'navigation' then
  begin
    Check(Contains(TPath.Combine(Dir, 'MainWindow.xaml'), '<NavigationView x:Name="Nav"'), 'navigation: a NavigationView');
    Check(Contains(TPath.Combine(Dir, 'MainWindow.xaml'), '<rw:Styler x:Name="AppStyler"') and
      Contains(TPath.Combine(Dir, 'MainWindow.xaml'), 'Preset="Emerald"'), 'navigation: the Styler with Emerald');
    Check(Contains(TPath.Combine(Dir, 'MainWindow.xaml'), 'TitleBar="AppTitleBar"'), 'navigation: a custom title bar');
    Check(Contains(TPath.Combine(Dir, 'MainWindow.xaml'), 'Backdrop="Mica"'), 'navigation: Mica');
    Check(Contains(TPath.Combine(Dir, 'HomePage.xaml'), 'DataContextType="TMainViewModel"'), 'navigation: the home page binds');
    Check(Contains(TPath.Combine(Dir, 'SettingsPage.pas'), 'TWinUIStyler.Current.Theme'), 'navigation: settings use the Styler');
    Check(FileExists(TPath.Combine(Dir, 'AppDataModule.dfm')) and Contains(ChangeFileExt(DProj, '.dpr'),
      '{AppData: TDataModule}'), 'navigation: the data module');
    Check(Contains(TPath.Combine(Dir, 'AppDataModule.pas'), 'FFDGUIxProvider := ''Console'';'),
      'navigation: the data module uses the console wait cursor');
    Check(FileExists(ResourceFilePath(Dir, 'en-US')) and FileExists(ResourceFilePath(Dir, 'de-DE')) and
      Contains(ResourceFilePath(Dir, 'de-DE'), 'IncrementButton.Content'), 'navigation: en-US and de-DE strings');
    Check(HasUtf8Bom(ResourceFilePath(Dir, 'en-US')) and HasUtf8Bom(ResourceFilePath(Dir, 'de-DE')),
      'navigation: the strings are UTF-8 with a BOM, so the IDE editor keeps their letters');
    Check(FileExists(TPath.Combine(Dir, P.Name + '_Icon.ico')) and Contains(DProj, '<Icon_MainIcon>' + P.Name +
      '_Icon.ico</Icon_MainIcon>'), 'navigation: the app icon');
    Check(Contains(DProj, '<Platform value="Win32">False</Platform>') and Contains(DProj,
      '<TargetedPlatforms>2</TargetedPlatforms>'), 'navigation: Win64 only');
    Check(Contains(TPath.Combine(Dir, 'Deploy.cmd'), '-SelfContained'), 'navigation: Deploy.cmd is self-contained');
    Check(not TDirectory.Exists(TPath.Combine(Dir, 'Win32')), 'navigation: no Win32 exe folder');
  end
  else if AVariant = 'tabs' then
  begin
    Check(Contains(TPath.Combine(Dir, 'MainWindow.xaml'), '<TabView x:Name="Tabs"'), 'tabs: a TabView');
    Check(Contains(TPath.Combine(Dir, 'MainWindow.pas'), 'Theme := TWinUIElementTheme.Dark;'), 'tabs: the dark theme');
    Check(Contains(TPath.Combine(Dir, 'SettingsPage.pas'), 'TWinUIApp.MainWindow.Theme'), 'tabs: settings set the window theme');
    Check(not Contains(TPath.Combine(Dir, 'MainWindow.xaml'), 'WindowStartupLocation'), 'tabs: Windows places the window');
  end
  else
  begin
    Check(Contains(TPath.Combine(Dir, 'MainWindow.xaml'), 'AccentMode="Manual" AccentColor="#C2410C"'),
      'blank-options: the fixed accent');
    Check(Contains(TPath.Combine(Dir, 'MainWindow.xaml'), 'MinWidth="400" MinHeight="300"'), 'blank-options: the smallest size');
    Check(Contains(TPath.Combine(Dir, 'MainWindow.pas'), 'procedure SayClick(Sender: TObject);'),
      'blank-options: the AI handler is in the unit');
    Check(not Contains(TPath.Combine(Dir, 'MainWindow.pas'), 'IncrementButtonClick'), 'blank-options: no counter handler');
  end;
end;

var
  P, Bad: TWizardProject;
  DProj: string;
begin
  if not (ParamCount in [3, 4]) then
  begin
    Writeln('usage: WizardTest <RADWinUI root> <output folder> <project name> [variant]');
    Halt(2);
  end;
  P := Default(TWizardProject);
  P.Root := ExpandFileName(ParamStr(1));
  P.Directory := ExpandFileName(ParamStr(2));
  P.Name := ParamStr(3);
  P.SdkRelease := ReadSdkRelease(P.Root);
  if ParamCount = 4 then
  begin
    Writeln('Wizard templates, ', ParamStr(4));
    WriteVariant(P, ParamStr(4));
    if Failures > 0 then
    begin
      Writeln('Result: FAIL (', Failures, ')');
      Halt(1);
    end;
    Writeln('Result: PASS');
    Exit;
  end;
  Writeln('Wizard templates');

  Bad := P;
  Bad.Name := '1st App';
  Check(ValidateProject(Bad) <> '', 'rejects a name that is not an identifier');
  Bad.Name := 'MainWindow';
  Check(ValidateProject(Bad) <> '', 'rejects MainWindow as project name');
  Bad := P;
  Bad.Root := TPath.Combine(P.Directory, 'nowhere');
  Check(ValidateProject(Bad) <> '', 'rejects a folder without RADWinUI');
  Check(ValidateProject(P) = '', 'accepts ' + P.Name + ' in an empty folder');
  Bad := P;
  Bad.Options.SettingsPage := True;
  Check(ValidateProject(Bad) <> '', 'rejects a settings page for the blank window');
  Bad := P;
  Bad.Options.AccentColor := '#112233';
  Check(ValidateProject(Bad) <> '', 'rejects a fixed accent without the Styler');
  Bad := P;
  Bad.Options.Languages := 'en-US, xx-nowhere';
  Check(ValidateProject(Bad) <> '', 'rejects a language that is none');
  Check(FreeProjectName(TPath.GetTempPath, 'NoSuchRADWinUIApp') = 'NoSuchRADWinUIApp1', 'a free name starts at 1');

  DProj := WriteProject(P);
  Check(FileExists(DProj), 'writes ' + ExtractFileName(DProj));
  Check(FileExists(TPath.Combine(P.Directory, P.Name + '.dpr')), 'writes the .dpr');
  Check(Pos('<Platform value="Win64">True</Platform>', TFile.ReadAllText(DProj)) > 0, '.dproj targets Win64');
  Check(Pos('<Platform value="Win32">True</Platform>', TFile.ReadAllText(DProj)) > 0, '.dproj targets Win32');
  Check(Pos('<Platform Condition="''$(Platform)''==''''">Win64</Platform>', TFile.ReadAllText(DProj)) > 0,
    'Win64 is the default platform');
  Check(Pos('scripts\RADWinUI-PreBuild.cmd', TFile.ReadAllText(DProj)) > 0, '.dproj runs XamlCodeGen before building');
  Check(Pos('scripts\RADWinUI-PostBuild.cmd', TFile.ReadAllText(DProj)) > 0, '.dproj copies the bootstrap DLL after building');
  Check(Pos('py -3', TFile.ReadAllText(DProj)) = 0, '.dproj needs no Python');
  Check(Pos('<Icon_MainIcon>$(BDS)\bin\delphi_PROJECTICON.ico</Icon_MainIcon>', TFile.ReadAllText(DProj)) > 0,
    '.dproj has the RAD Studio project icon, like a VCL project');
  Check(Pos('{$R *.res}', TFile.ReadAllText(ChangeFileExt(DProj, '.dpr'))) > 0, '.dpr links ' + P.Name + '.res');
  Check(ValidateProject(P) <> '', 'refuses to overwrite the written project');

  // RADWinUI Window: a second window added to the project
  Check(ValidateWindow(P.Directory, 'Second Window') <> '', 'window: rejects a name that is not an identifier');
  Check(ValidateWindow(P.Directory, 'MainWindow') <> '', 'window: rejects an existing unit');
  WriteWindow(P.Directory, 'SecondWindow');
  Check(FileExists(TPath.Combine(P.Directory, 'SecondWindow.xaml')) and
    FileExists(TPath.Combine(P.Directory, 'SecondWindow.pas')), 'window: writes SecondWindow.xaml and .pas');
  AddWindowToProjectFiles(DProj, 'SecondWindow');
  Check(Pos('SecondWindow in ''SecondWindow.pas''', TFile.ReadAllText(ChangeFileExt(DProj, '.dpr'))) > 0,
    'window: added to the .dpr uses clause');
  Check(Pos('<DCCReference Include="SecondWindow.Xaml.pas"/>', TFile.ReadAllText(DProj)) > 0,
    'window: added to the .dproj');

  // RADWinUI Page and RADWinUI User Control
  Check(ValidateNewFile(P.Directory, 'SecondWindow', fkPage) <> '', 'page: rejects an existing unit');
  WriteNewFile(P.Directory, 'DetailsPage', fkPage);
  Check(TFile.ReadAllText(TPath.Combine(P.Directory, 'DetailsPage.xaml')).Contains('<Page') and
    TFile.ReadAllText(TPath.Combine(P.Directory, 'DetailsPage.pas')).Contains('TDetailsPage = class(TDetailsPageBase)'),
    'page: writes DetailsPage.xaml with a <Page> root and its unit');
  AddWindowToProjectFiles(DProj, 'DetailsPage');
  WriteNewFile(P.Directory, 'InfoCard', fkUserControl);
  Check(TFile.ReadAllText(TPath.Combine(P.Directory, 'InfoCard.xaml')).Contains('<UserControl') and
    TFile.ReadAllText(TPath.Combine(P.Directory, 'InfoCard.pas')).Contains('AType.AddProperty(''Caption'''),
    'user control: writes InfoCard.xaml with a <UserControl> root and a Caption property');
  AddWindowToProjectFiles(DProj, 'InfoCard');
  Check(Pos('InfoCard in ''InfoCard.pas''', TFile.ReadAllText(ChangeFileExt(DProj, '.dpr'))) > 0,
    'user control: added to the .dpr uses clause');

  // RADWinUI Resource File: Strings\<language>\Resources.resw, a new language copies en-US
  Check(ValidateNewFile(P.Directory, 'xx-not-a-language', fkResource) <> '', 'resource: rejects a name that is no language');
  WriteNewFile(P.Directory, 'en-US', fkResource);
  Check(TFile.ReadAllText(ResourceFilePath(P.Directory, 'en-US')).Contains('<data name="AppName"'),
    'resource: writes Strings\en-US\Resources.resw with an example key');
  Check(ValidateNewFile(P.Directory, 'en-US', fkResource) <> '', 'resource: rejects a language the project has');
  WriteNewFile(P.Directory, 'de-DE', fkResource);
  Check(TFile.ReadAllText(ResourceFilePath(P.Directory, 'de-DE')) = TFile.ReadAllText(ResourceFilePath(P.Directory, 'en-US')),
    'resource: a new language starts as a copy of en-US');

  if Failures > 0 then
  begin
    Writeln('Result: FAIL (', Failures, ')');
    Halt(1);
  end;
  Writeln('Result: PASS');
end.