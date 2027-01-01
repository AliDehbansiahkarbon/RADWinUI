unit RADWinUI.Wizard.Dialog;

{
  The dialogs of File > New > RADWinUI Application and RADWinUI Window: VCL
  forms drawn with the IDE theme, so they match the light and dark IDE styles.
  They show what is wrong with the values while they are typed, and Create stays
  disabled until they can be used. The folder button opens the Windows folder
  picker. Messages use the themed message box of RADWinUI.Designer.Dialogs.

  The application dialog also takes the project's options (template, look,
  platforms, deployment, preview host and more) and remembers them for the next
  time. With an AI engine in the IDE it can write the first screen from a
  prompt before the project is created.
}

interface

uses
  System.SysUtils,
  RADWinUI.Wizard.Templates;

type
  /// <summary>Returns '' when the values can be used, else the reason they cannot.</summary>
  TWizardValidator = reference to function(const AName, ALocation: string): string;

/// <summary>
///   Asks for a new application's name, the folder that will contain its
///   project folder and its options (AProject.Root and SdkRelease are kept).
///   With a prompt, AI writes the main content before the dialog closes.
///   False when cancelled. The folder and the options are remembered for the
///   next time. AAddToGroup: add the project to the open project group.
/// </summary>
function AskNewProject(var AProject: TWizardProject; out AAddToGroup: Boolean;
  const AValidate: TWizardValidator): Boolean;
/// <summary>Asks for a new window's unit name. False when cancelled.</summary>
function AskNewWindow(var AUnitName: string; const AValidate: TWizardValidator): Boolean;
/// <summary>Asks for the unit name of a new page or user control, ATitle and AText describe it.</summary>
function AskNewUnit(const ATitle, AText: string; var AUnitName: string; const AValidate: TWizardValidator): Boolean;
/// <summary>A message with a heading, drawn with the IDE theme.</summary>
procedure ShowWizardMessage(const ATitle, AHeading, AText: string; AWarning: Boolean);
/// <summary>The folder AskNewProject offers first: the last one used, else Documents.</summary>
function LastProjectFolder: string;

implementation

uses
  Winapi.Windows,
  System.Classes,
  System.IOUtils,
  System.Math,
  System.StrUtils,
  System.RegularExpressions,
  System.Win.Registry,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Dialogs,
  Vcl.Themes,
  ToolsAPI,
  ToolsAPI.AI,
  RADWinUI.Designer.Dialogs,
  RADWinUI.Designer.AICompletion,
  RADWinUI.Designer.XamlEdit,
  RADWinUI.Designer.StyleDesigner,
  RADWinUI.Preview.Command;

const
  SettingsValue = 'ProjectFolder';

type
  TWizardDialog = class(TForm)
  private
    FIntro: TLabel;
    FNameEdit: TEdit;
    FLocationEdit: TEdit;
    FBrowseButton: TButton;
    FTargetLabel: TLabel;
    FErrorLabel: TLabel;
    FCreateButton: TButton;
    FCancelButton: TButton;
    FValidate: TWizardValidator;
    FTargetCaption: string;
    FPPI: Integer;
    function Scale(AValue: Integer): Integer;
    function AddLabel(const ACaption: string; ATop: Integer): TLabel;
    function AddEdit(ATop, AWidth: Integer): TEdit;
    procedure BrowseClick(Sender: TObject);
    procedure ValuesChange(Sender: TObject);
    procedure ApplyIdeTheme;
  public
    constructor CreateDialog(const ATitle, AIntro, ANameCaption, ATargetCaption: string;
      AWithLocation: Boolean; const AValidate: TWizardValidator);
  end;

var
  ThemedClassRegistered, NewAppClassRegistered: Boolean;

function IdeTheming(out ATheming: IOTAIDEThemingServices): Boolean;
begin
  Result := Supports(BorlandIDEServices, IOTAIDEThemingServices, ATheming) and ATheming.IDEThemingEnabled;
end;

function IsDarkColor(AColor: TColor): Boolean;
var
  Rgb: Longint;
begin
  Rgb := ColorToRGB(AColor);
  Result := (GetRValue(Rgb) * 299 + GetGValue(Rgb) * 587 + GetBValue(Rgb) * 114) div 1000 < 128;
end;

function SettingsKey: string;
var
  Services: IOTAServices;
begin
  if Supports(BorlandIDEServices, IOTAServices, Services) then
    Result := Services.GetBaseRegistryKey + '\RADWinUI'
  else
    Result := 'Software\RADWinUI';
end;

function LastProjectFolder: string;
var
  Registry: TRegistry;
begin
  Result := '';
  Registry := TRegistry.Create(KEY_READ);
  try
    Registry.RootKey := HKEY_CURRENT_USER;
    if Registry.OpenKeyReadOnly(SettingsKey) and Registry.ValueExists(SettingsValue) then
      Result := Registry.ReadString(SettingsValue);
  finally
    Registry.Free;
  end;
  if (Result = '') or not TDirectory.Exists(Result) then
    Result := TPath.GetDocumentsPath;
end;

procedure SaveProjectFolder(const AFolder: string);
var
  Registry: TRegistry;
begin
  Registry := TRegistry.Create(KEY_WRITE);
  try
    Registry.RootKey := HKEY_CURRENT_USER;
    if Registry.OpenKey(SettingsKey, True) then
      Registry.WriteString(SettingsValue, AFolder);
  finally
    Registry.Free;
  end;
end;

{ TWizardDialog }

constructor TWizardDialog.CreateDialog(const ATitle, AIntro, ANameCaption, ATargetCaption: string;
  AWithLocation: Boolean; const AValidate: TWizardValidator);
var
  Margin, Inner, Top, ButtonWidth, ButtonHeight: Integer;
begin
  inherited CreateNew(nil);
  FValidate := AValidate;
  FTargetCaption := ATargetCaption;
  Caption := ATitle;
  BorderStyle := bsDialog;
  BorderIcons := [biSystemMenu];
  Position := poMainFormCenter;
  PopupMode := pmAuto;
  KeyPreview := True;
  // Laid out here at the DPI of the IDE window, sizes and font alike
  FPPI := DialogPPI;
  PrepareDialog(Self, FPPI);
  Margin := Scale(20);
  ButtonWidth := Scale(96);
  ButtonHeight := Scale(30);
  ClientWidth := Scale(520);
  Inner := ClientWidth - 2 * Margin;

  FIntro := AddLabel(AIntro, Margin);
  FIntro.WordWrap := True;
  FIntro.AutoSize := False;
  FIntro.Height := Scale(36);
  Top := FIntro.Top + FIntro.Height + Scale(12);

  AddLabel(ANameCaption, Top);
  FNameEdit := AddEdit(Top + Scale(20), Inner);
  Top := FNameEdit.Top + FNameEdit.Height + Scale(14);

  if AWithLocation then
  begin
    AddLabel('&Location', Top);
    FLocationEdit := AddEdit(Top + Scale(20), Inner - ButtonWidth - Scale(8));
    FBrowseButton := TButton.Create(Self);
    FBrowseButton.Parent := Self;
    FBrowseButton.Caption := '&Browse...';
    FBrowseButton.SetBounds(Margin + Inner - ButtonWidth, FLocationEdit.Top - Scale(1), ButtonWidth,
      FLocationEdit.Height + Scale(2));
    FBrowseButton.OnClick := BrowseClick;
    Top := FLocationEdit.Top + FLocationEdit.Height + Scale(14);
  end;

  FTargetLabel := AddLabel('', Top);
  FTargetLabel.AutoSize := False;
  FTargetLabel.Width := Inner;
  FTargetLabel.EllipsisPosition := epPathEllipsis;
  FTargetLabel.ShowAccelChar := False;
  Top := FTargetLabel.Top + FTargetLabel.Height + Scale(6);

  FErrorLabel := AddLabel('', Top);
  FErrorLabel.AutoSize := False;
  FErrorLabel.WordWrap := True;
  FErrorLabel.ShowAccelChar := False;
  FErrorLabel.Width := Inner;
  FErrorLabel.Height := Scale(36);
  // Its own colour, the theme would draw it like any other label
  FErrorLabel.StyleElements := FErrorLabel.StyleElements - [seFont];
  Top := FErrorLabel.Top + FErrorLabel.Height + Scale(12);

  FCancelButton := TButton.Create(Self);
  FCancelButton.Parent := Self;
  FCancelButton.Caption := 'Cancel';
  FCancelButton.Cancel := True;
  FCancelButton.ModalResult := mrCancel;
  FCancelButton.SetBounds(ClientWidth - Margin - ButtonWidth, Top, ButtonWidth, ButtonHeight);
  FCreateButton := TButton.Create(Self);
  FCreateButton.Parent := Self;
  FCreateButton.Caption := '&Create';
  FCreateButton.Default := True;
  FCreateButton.ModalResult := mrOk;
  FCreateButton.SetBounds(FCancelButton.Left - Scale(8) - ButtonWidth, Top, ButtonWidth, ButtonHeight);
  ClientHeight := Top + ButtonHeight + Margin;
  FitDialogFrame(Self, FPPI);

  ApplyIdeTheme;
  if IsDarkColor(Color) then
    FErrorLabel.Font.Color := RGB(255, 153, 164)
  else
    FErrorLabel.Font.Color := RGB(196, 43, 28);
  FNameEdit.OnChange := ValuesChange;
  if FLocationEdit <> nil then
    FLocationEdit.OnChange := ValuesChange;
  ActiveControl := FNameEdit;
end;

function TWizardDialog.Scale(AValue: Integer): Integer;
begin
  Result := DialogScale(AValue, FPPI);
end;

function TWizardDialog.AddLabel(const ACaption: string; ATop: Integer): TLabel;
begin
  Result := TLabel.Create(Self);
  Result.Parent := Self;
  Result.Caption := ACaption;
  Result.Left := Scale(20);
  Result.Top := ATop;
  Result.Width := ClientWidth - 2 * Scale(20);
end;

function TWizardDialog.AddEdit(ATop, AWidth: Integer): TEdit;
begin
  Result := TEdit.Create(Self);
  Result.Parent := Self;
  Result.SetBounds(Scale(20), ATop, AWidth, Result.Height);
  // The caption above names the field and moves the focus to it
  if (ControlCount >= 2) and (Controls[ControlCount - 2] is TLabel) then
    TLabel(Controls[ControlCount - 2]).FocusControl := Result;
end;

procedure TWizardDialog.ApplyIdeTheme;
var
  Theming: IOTAIDEThemingServices;
begin
  if not IdeTheming(Theming) then
    Exit;
  if not ThemedClassRegistered then
  begin
    Theming.RegisterFormClass(TCustomFormClass(ClassType));
    ThemedClassRegistered := True;
  end;
  Theming.ApplyTheme(Self);
end;

procedure TWizardDialog.BrowseClick(Sender: TObject);
var
  Picker: TFileOpenDialog;
begin
  Picker := TFileOpenDialog.Create(Self);
  try
    Picker.Title := 'Folder that will contain the project folder';
    Picker.Options := [fdoPickFolders, fdoPathMustExist, fdoForceFileSystem];
    Picker.OkButtonLabel := 'Select Folder';
    if TDirectory.Exists(FLocationEdit.Text) then
      Picker.DefaultFolder := FLocationEdit.Text;
    if Picker.Execute(Handle) then
      FLocationEdit.Text := Picker.FileName;
  finally
    Picker.Free;
  end;
end;

procedure TWizardDialog.ValuesChange(Sender: TObject);
var
  Name, Location, Error: string;
begin
  Name := Trim(FNameEdit.Text);
  if FLocationEdit <> nil then
    Location := Trim(FLocationEdit.Text);
  Error := FValidate(Name, Location);
  if FLocationEdit = nil then
    FTargetLabel.Caption := Format(FTargetCaption, [Name])
  else if (Error = '') or ((Name <> '') and (Location <> '')) then
    FTargetLabel.Caption := Format(FTargetCaption, [IncludeTrailingPathDelimiter(Location) + Name])
  else
    FTargetLabel.Caption := '';
  FErrorLabel.Caption := Error;
  FCreateButton.Enabled := Error = '';
end;

type
  TNewAppDialog = class;

  /// <summary>One request of the dialog to the IDE's AI engine.</summary>
  TWizardAIRequest = class(TNotifierObject, IOTAAIServicesNotifier)
  private
    FDialog: TNewAppDialog;
    FPlugin: IOTAAIPlugin;
    FNotifier: Integer;
    FID: TGUID;
    procedure Done(const AAnswer, AError: string; const ARequestID: TGUID);
  public
    procedure Detach;
    procedure Answer(const AMessage: string; const ARequestID: TGUID);
    procedure Error(const AMessage: string; const ARequestID: TGUID);
    procedure ModelsLoaded(const AModels: TArray<string>; const ARequestID: TGUID);
    procedure ImageLoaded(const AImage: TStream; const ARequestID: TGUID); overload;
    procedure ImageLoaded(const A64BitImages: TArray<string>; const ARequestID: TGUID); overload;
    procedure ImageURlLoaded(const AImageURls: TArray<string>; const ARequestID: TGUID);
    procedure SpeechLoaded(const ASpeech: TStream; const ARequestID: TGUID);
  end;

  /// <summary>File > New > RADWinUI Application: the name, the folder, the options and an AI prompt.</summary>
  TNewAppDialog = class(TForm)
  private
    FPPI: Integer;
    FProject: TWizardProject;
    FValidate: TWizardValidator;
    FNameEdit, FLocationEdit, FTitleEdit, FWidthEdit, FHeightEdit, FMinWidthEdit, FMinHeightEdit: TEdit;
    FIconEdit, FLanguagesEdit, FAccentEdit: TEdit;
    FBrowseButton, FIconButton, FAccentButton, FFreeNameButton, FCreateButton, FCancelButton: TButton;
    FTargetLabel, FErrorLabel, FAINote: TLabel;
    FTemplateBox, FStartBox, FThemeBox, FBackdropBox, FStyleBox, FPlatformsBox, FDeploymentBox, FPreviewBox: TComboBox;
    FTitleBarCheck, FSettingsCheck, FDataModuleCheck, FLanguagesCheck, FStylerCheck, FFollowAccentCheck,
      FGroupCheck: TCheckBox;
    FPrompt: TMemo;
    FAIProblem: string;
    FRequest: TWizardAIRequest;
    FRequestRef: IOTAAIServicesNotifier;
    FAIXaml: string;
    FAICursor: Integer;
    FFreeName: string;
    FHasGroup: Boolean;
    FAIOptions: TWizardOptions;
    FUpdating: Boolean;
    FBusy: Boolean;
    function Scale(AValue: Integer): Integer;
    function AddLabel(const ACaption: string; ALeft, ATop, AWidth: Integer): TLabel;
    function AddEdit(ALeft, ATop, AWidth: Integer): TEdit;
    function AddCombo(ALeft, ATop, AWidth: Integer; const AItems: array of string): TComboBox;
    function AddCheck(const ACaption: string; ALeft, ATop, AWidth: Integer): TCheckBox;
    function AddButton(const ACaption: string; ALeft, ATop, AWidth, AHeight: Integer): TButton;
    procedure ApplyIdeTheme;
    procedure BrowseClick(Sender: TObject);
    procedure IconClick(Sender: TObject);
    procedure AccentClick(Sender: TObject);
    procedure FreeNameClick(Sender: TObject);
    procedure CreateClick(Sender: TObject);
    procedure CancelClick(Sender: TObject);
    procedure TemplateChange(Sender: TObject);
    procedure ValuesChange(Sender: TObject);
    procedure UpdateEnabled;
    function ReadOptions(out AError: string): TWizardOptions;
    procedure ShowOptions(const AOptions: TWizardOptions);
    procedure SetBusy(ABusy: Boolean; const ANote: string);
    procedure StartAI;
    procedure AIAnswered(const AAnswer, AError: string);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  public
    constructor CreateDialog(const AProject: TWizardProject; const AValidate: TWizardValidator);
    destructor Destroy; override;
  end;

const
  OptionsKey = '\NewApplication';
  AIDefaultNote = 'Describe the first screen, for example "a recipe book: recipes on the left, the selected ' +
    'recipe on the right, a search box". AI writes its XAML with the options above, the project opens in the designer.';

{ Remembered choices }

procedure SaveOptions(const AOptions: TWizardOptions; AAddToGroup: Boolean);
var
  Registry: TRegistry;
begin
  Registry := TRegistry.Create(KEY_WRITE);
  try
    Registry.RootKey := HKEY_CURRENT_USER;
    if not Registry.OpenKey(SettingsKey + OptionsKey, True) then
      Exit;
    Registry.WriteInteger('Template', Ord(AOptions.Template));
    Registry.WriteInteger('Width', AOptions.Width);
    Registry.WriteInteger('Height', AOptions.Height);
    Registry.WriteInteger('MinWidth', AOptions.MinWidth);
    Registry.WriteInteger('MinHeight', AOptions.MinHeight);
    Registry.WriteInteger('Start', Ord(AOptions.Start));
    Registry.WriteInteger('Theme', Ord(AOptions.Theme));
    Registry.WriteInteger('Backdrop', Ord(AOptions.Backdrop));
    Registry.WriteBool('CustomTitleBar', AOptions.CustomTitleBar);
    Registry.WriteBool('SettingsPage', AOptions.SettingsPage);
    Registry.WriteBool('Styler', AOptions.Styler);
    Registry.WriteString('StylePreset', AOptions.StylePreset);
    Registry.WriteString('AccentColor', AOptions.AccentColor);
    Registry.WriteInteger('Platforms', Ord(AOptions.Platforms));
    Registry.WriteInteger('Deployment', Ord(AOptions.Deployment));
    Registry.WriteBool('DataModule', AOptions.DataModule);
    Registry.WriteString('Languages', AOptions.Languages);
    Registry.WriteString('IconFile', AOptions.IconFile);
    Registry.WriteInteger('Preview', Ord(AOptions.Preview));
    Registry.WriteBool('AddToGroup', AAddToGroup);
  finally
    Registry.Free;
  end;
end;

/// The choices of the last run, or the first-run defaults: the RADWinUI icon, the IDE's preview
function LoadOptions(const ARoot: string; out AAddToGroup: Boolean): TWizardOptions;
var
  Registry: TRegistry;

  function Int(const AName: string; ADefault, AMax: Integer): Integer;
  begin
    Result := ADefault;
    if Registry.ValueExists(AName) and (Registry.GetDataType(AName) = rdInteger) then
      Result := Registry.ReadInteger(AName);
    if (Result < 0) or (Result > AMax) then
      Result := ADefault;
  end;

  function Bool(const AName: string; ADefault: Boolean): Boolean;
  begin
    Result := ADefault;
    if Registry.ValueExists(AName) and (Registry.GetDataType(AName) = rdInteger) then
      Result := Registry.ReadBool(AName);
  end;

  function Str(const AName, ADefault: string): string;
  begin
    Result := ADefault;
    if Registry.ValueExists(AName) and (Registry.GetDataType(AName) = rdString) then
      Result := Registry.ReadString(AName);
  end;

begin
  Result := Default(TWizardOptions);
  Result.IconFile := TPath.Combine(ARoot, 'src\Framework\RADWinUI.ico');
  if not FileExists(Result.IconFile) then
    Result.IconFile := '';
  Result.Preview := {$IFDEF CPUX64}wpvWin64{$ELSE}wpvWin32{$ENDIF};
  AAddToGroup := False;
  Registry := TRegistry.Create(KEY_READ);
  try
    Registry.RootKey := HKEY_CURRENT_USER;
    if not Registry.OpenKeyReadOnly(SettingsKey + OptionsKey) then
      Exit;
    Result.Template := TWizardTemplate(Int('Template', 0, Ord(High(TWizardTemplate))));
    Result.Width := Int('Width', 0, 10000);
    Result.Height := Int('Height', 0, 10000);
    Result.MinWidth := Int('MinWidth', 0, 10000);
    Result.MinHeight := Int('MinHeight', 0, 10000);
    Result.Start := TWizardStart(Int('Start', 0, Ord(High(TWizardStart))));
    Result.Theme := TWizardTheme(Int('Theme', 0, Ord(High(TWizardTheme))));
    Result.Backdrop := TWizardBackdrop(Int('Backdrop', 0, Ord(High(TWizardBackdrop))));
    Result.CustomTitleBar := Bool('CustomTitleBar', False);
    Result.SettingsPage := Bool('SettingsPage', False);
    Result.Styler := Bool('Styler', False);
    Result.StylePreset := Str('StylePreset', '');
    Result.AccentColor := Str('AccentColor', '');
    Result.Platforms := TWizardPlatforms(Int('Platforms', 0, Ord(High(TWizardPlatforms))));
    Result.Deployment := TWizardDeployment(Int('Deployment', 0, Ord(High(TWizardDeployment))));
    Result.DataModule := Bool('DataModule', False);
    Result.Languages := Str('Languages', '');
    Result.IconFile := Str('IconFile', Result.IconFile);
    if (Result.IconFile <> '') and not FileExists(Result.IconFile) then
      Result.IconFile := '';
    Result.Preview := TWizardPreview(Int('Preview', Ord(Result.Preview), Ord(High(TWizardPreview))));
    if Result.Preview = wpvAny then
      Result.Preview := {$IFDEF CPUX64}wpvWin64{$ELSE}wpvWin32{$ENDIF};
    AAddToGroup := Bool('AddToGroup', False);
  finally
    Registry.Free;
  end;
  // A choice an older version saved, or one this version no longer takes, is dropped
  if ValidateOptions(Result) <> '' then
  begin
    Result.SettingsPage := Result.SettingsPage and (Result.Template <> wtBlank);
    if (Result.AccentColor <> '') and not Result.Styler then
      Result.AccentColor := '';
    if ValidateOptions(Result) <> '' then
    begin
      Result.Languages := '';
      Result.StylePreset := '';
      Result.AccentColor := '';
    end;
  end;
end;

{ TWizardAIRequest }

procedure TWizardAIRequest.Detach;
begin
  if (FPlugin <> nil) and (FNotifier >= 0) and (AIEngineService <> nil) then
    FPlugin.RemoveNotifier(FNotifier);
  FNotifier := -1;
  FPlugin := nil;
  FDialog := nil;
end;

procedure TWizardAIRequest.Done(const AAnswer, AError: string; const ARequestID: TGUID);
var
  Keep: IOTAAIServicesNotifier;
  Answered, Problem: string;
  ID: TGUID;
begin
  Keep := Self; // alive until the queued call has run
  Answered := AAnswer;
  Problem := AError;
  ID := ARequestID;
  // Plugins may answer on a worker thread, and a notifier is not removed while the plugin calls it
  TThread.ForceQueue(nil,
    procedure
    var
      Dialog: TNewAppDialog;
    begin
      if (Keep = nil) or (FDialog = nil) or not IsEqualGUID(ID, FID) then
        Exit;
      Dialog := FDialog;
      Detach;
      Dialog.AIAnswered(Answered, Problem);
    end);
end;

procedure TWizardAIRequest.Answer(const AMessage: string; const ARequestID: TGUID);
begin
  Done(AMessage, '', ARequestID);
end;

procedure TWizardAIRequest.Error(const AMessage: string; const ARequestID: TGUID);
begin
  if AMessage = '' then
    Done('', 'The AI engine failed.', ARequestID)
  else
    Done('', AMessage, ARequestID);
end;

procedure TWizardAIRequest.ModelsLoaded(const AModels: TArray<string>; const ARequestID: TGUID);
begin
end;

procedure TWizardAIRequest.ImageLoaded(const AImage: TStream; const ARequestID: TGUID);
begin
end;

procedure TWizardAIRequest.ImageLoaded(const A64BitImages: TArray<string>; const ARequestID: TGUID);
begin
end;

procedure TWizardAIRequest.ImageURlLoaded(const AImageURls: TArray<string>; const ARequestID: TGUID);
begin
end;

procedure TWizardAIRequest.SpeechLoaded(const ASpeech: TStream; const ARequestID: TGUID);
begin
end;

{ TNewAppDialog }

constructor TNewAppDialog.CreateDialog(const AProject: TWizardProject; const AValidate: TWizardValidator);
const
  TemplateNames: array[TWizardTemplate] of string = ('Blank window', 'Navigation (NavigationView with pages)',
    'Tabs (TabView with pages)');
var
  Margin, Gap, ColWidth, Left2, Top, Top2, ButtonWidth, ButtonHeight, Small, Row, Inner: Integer;
  Separator: TShape;
  Plugin: IOTAAIPlugin;
  Caption2, Intro: TLabel;
  AddToGroup: Boolean;
  Edit: TEdit;
  Box: TComboBox;
  Check: TCheckBox;
  Options: TWizardOptions;
  Preset: string;
begin
  inherited CreateNew(nil);
  FProject := AProject;
  FValidate := AValidate;
  Caption := 'New RADWinUI Application';
  BorderStyle := bsDialog;
  BorderIcons := [biSystemMenu];
  Position := poMainFormCenter;
  PopupMode := pmAuto;
  KeyPreview := True;
  OnCloseQuery := FormCloseQuery;
  // Laid out here at the DPI of the IDE window, sizes and font alike
  FPPI := DialogPPI;
  PrepareDialog(Self, FPPI);
  Margin := Scale(20);
  Gap := Scale(28);
  Row := Scale(50); // a caption and its field
  ButtonWidth := Scale(96);
  ButtonHeight := Scale(30);
  ClientWidth := Scale(800);
  Inner := ClientWidth - 2 * Margin;
  ColWidth := (Inner - Gap) div 2;
  Left2 := Margin + ColWidth + Gap;

  Intro := AddLabel('A WinUI 3 application with a main window, its view model and the RADWinUI build steps. ' +
    'The project gets its own folder inside the location.', Margin, Margin, Inner);
  Intro.WordWrap := True;
  Intro.AutoSize := False;
  Intro.Height := Scale(36);
  Top := Margin + Scale(46);

  // Name and location
  AddLabel('&Project name', Margin, Top, ColWidth);
  FNameEdit := AddEdit(Margin, Top + Scale(20), ColWidth);
  AddLabel('&Location', Left2, Top, ColWidth);
  FLocationEdit := AddEdit(Left2, Top + Scale(20), ColWidth - ButtonWidth - Scale(8));
  FBrowseButton := AddButton('&Browse...', Left2 + ColWidth - ButtonWidth, FLocationEdit.Top - Scale(1), ButtonWidth,
    FLocationEdit.Height + Scale(2));
  FBrowseButton.OnClick := BrowseClick;
  Top := Top + Row + Scale(4);
  FTargetLabel := AddLabel('', Margin, Top, Inner);
  FTargetLabel.AutoSize := False;
  FTargetLabel.EllipsisPosition := epPathEllipsis;
  FTargetLabel.ShowAccelChar := False;
  Top := Top + Scale(20);
  FErrorLabel := AddLabel('', Margin, Top, Inner - Scale(150));
  FErrorLabel.AutoSize := False;
  FErrorLabel.WordWrap := True;
  FErrorLabel.ShowAccelChar := False;
  FErrorLabel.Height := Scale(34);
  // Its own colour, the theme would draw it like any other label
  FErrorLabel.StyleElements := FErrorLabel.StyleElements - [seFont];
  FFreeNameButton := AddButton('Use WinUIApp2', Margin + Inner - Scale(140), Top, Scale(140), Scale(26));
  FFreeNameButton.OnClick := FreeNameClick;
  FFreeNameButton.Visible := False;
  Top := Top + Scale(42);

  // Left column: the app
  Top2 := Top;
  AddLabel('&Template', Margin, Top, ColWidth);
  FTemplateBox := AddCombo(Margin, Top + Scale(20), ColWidth, TemplateNames);
  Top := Top + Row;
  AddLabel('Window &title', Margin, Top, ColWidth);
  FTitleEdit := AddEdit(Margin, Top + Scale(20), ColWidth);
  FTitleEdit.TextHint := 'RADWinUI Application';
  Top := Top + Row;
  Small := (ColWidth - 3 * Scale(8)) div 4;
  AddLabel('Width', Margin, Top, Small);
  AddLabel('Height', Margin + Small + Scale(8), Top, Small);
  AddLabel('Min width', Margin + 2 * (Small + Scale(8)), Top, Small);
  AddLabel('Min height', Margin + 3 * (Small + Scale(8)), Top, Small);
  FWidthEdit := AddEdit(Margin, Top + Scale(20), Small);
  FHeightEdit := AddEdit(Margin + Small + Scale(8), Top + Scale(20), Small);
  FMinWidthEdit := AddEdit(Margin + 2 * (Small + Scale(8)), Top + Scale(20), Small);
  FMinHeightEdit := AddEdit(Margin + 3 * (Small + Scale(8)), Top + Scale(20), Small);
  FWidthEdit.NumbersOnly := True;
  FHeightEdit.NumbersOnly := True;
  FMinWidthEdit.NumbersOnly := True;
  FMinHeightEdit.NumbersOnly := True;
  FMinWidthEdit.TextHint := 'none';
  FMinHeightEdit.TextHint := 'none';
  Top := Top + Row;
  AddLabel('&Start position', Margin, Top, ColWidth);
  FStartBox := AddCombo(Margin, Top + Scale(20), ColWidth, ['Center of the screen', 'Where Windows puts it']);
  Top := Top + Row;
  AddLabel('App &icon', Margin, Top, ColWidth);
  FIconEdit := AddEdit(Margin, Top + Scale(20), ColWidth - Scale(36));
  FIconEdit.TextHint := 'the RAD Studio icon';
  FIconButton := AddButton('...', Margin + ColWidth - Scale(30), FIconEdit.Top - Scale(1), Scale(30),
    FIconEdit.Height + Scale(2));
  FIconButton.OnClick := IconClick;
  Top := Top + Row + Scale(4);
  FTitleBarCheck := AddCheck('Custom title bar (the content goes into the title bar)', Margin, Top, ColWidth);
  Inc(Top, Scale(24));
  FSettingsCheck := AddCheck('Settings page with the theme choice', Margin, Top, ColWidth);
  Inc(Top, Scale(24));
  FDataModuleCheck := AddCheck('Data module (FireDAC connection, query, data source)', Margin, Top, ColWidth);
  Inc(Top, Scale(24));
  FLanguagesCheck := AddCheck('Languages:', Margin, Top + Scale(2), Scale(100));
  FLanguagesEdit := AddEdit(Margin + Scale(104), Top, ColWidth - Scale(104));
  FLanguagesEdit.TextHint := 'en-US, de-DE';
  Inc(Top, Scale(30));

  // Right column: the look and the build
  AddLabel('T&heme', Left2, Top2, ColWidth);
  FThemeBox := AddCombo(Left2, Top2 + Scale(20), ColWidth, ['System default', 'Dark', 'Light']);
  Inc(Top2, Row);
  AddLabel('&Backdrop', Left2, Top2, ColWidth);
  FBackdropBox := AddCombo(Left2, Top2 + Scale(20), ColWidth, ['None', 'Mica', 'Mica Alt', 'Acrylic']);
  Inc(Top2, Row + Scale(4));
  FStylerCheck := AddCheck('Add &Styler component, default style:', Left2, Top2, ColWidth);
  Inc(Top2, Scale(22));
  FStyleBox := AddCombo(Left2, Top2, ColWidth, []);
  for Preset in WizardStylePresets do
    FStyleBox.Items.Add(Preset);
  FStyleBox.Items[0] := 'Fluent (Windows accent)';
  Inc(Top2, Scale(30));
  FFollowAccentCheck := AddCheck('Follow the Windows &accent colour', Left2, Top2, ColWidth - Scale(130));
  FAccentEdit := AddEdit(Left2 + ColWidth - Scale(124), Top2 - Scale(2), Scale(88));
  FAccentEdit.TextHint := '#0078D4';
  FAccentButton := AddButton('...', Left2 + ColWidth - Scale(30), FAccentEdit.Top - Scale(1), Scale(30),
    FAccentEdit.Height + Scale(2));
  FAccentButton.OnClick := AccentClick;
  Inc(Top2, Scale(30));
  AddLabel('Target &platforms', Left2, Top2, ColWidth);
  FPlatformsBox := AddCombo(Left2, Top2 + Scale(20), ColWidth, ['Windows 64-bit and 32-bit', 'Windows 64-bit only']);
  Inc(Top2, Row);
  AddLabel('&Deployment', Left2, Top2, ColWidth);
  FDeploymentBox := AddCombo(Left2, Top2 + Scale(20), ColWidth, ['Small app (the user installs the Windows App Runtime)',
    'Self-contained app (the runtime ships with the app)']);
  Inc(Top2, Row);
  AddLabel('&XAML preview', Left2, Top2, ColWidth);
  FPreviewBox := AddCombo(Left2, Top2 + Scale(20), ColWidth, ['64-bit preview host', '32-bit preview host']);
  Inc(Top2, Row + Scale(4));
  FGroupCheck := AddCheck('Add to the current project &group', Left2, Top2, ColWidth);
  Inc(Top2, Scale(30));
  if Top2 > Top then
    Top := Top2;

  // The AI prompt, apart from the options
  Separator := TShape.Create(Self);
  Separator.Parent := Self;
  Separator.Shape := stRectangle;
  Separator.SetBounds(Margin, Top + Scale(4), Inner, 1);
  Inc(Top, Scale(16));
  Caption2 := AddLabel('Create with AI', Margin, Top, Inner);
  Caption2.Font.Style := [fsBold];
  Inc(Top, Scale(22));
  FPrompt := TMemo.Create(Self);
  FPrompt.Parent := Self;
  FPrompt.SetBounds(Margin, Top, Inner, Scale(64));
  FPrompt.ScrollBars := ssVertical;
  FPrompt.WantReturns := False;
  Inc(Top, Scale(70));
  FAINote := AddLabel(AIDefaultNote, Margin, Top, Inner);
  FAINote.AutoSize := False;
  FAINote.WordWrap := True;
  FAINote.ShowAccelChar := False;
  FAINote.Height := Scale(34);
  Inc(Top, Scale(44));

  FCancelButton := AddButton('Cancel', ClientWidth - Margin - ButtonWidth, Top, ButtonWidth, ButtonHeight);
  FCancelButton.Cancel := True;
  FCancelButton.OnClick := CancelClick;
  FCreateButton := AddButton('&Create', FCancelButton.Left - Scale(8) - ButtonWidth, Top, ButtonWidth, ButtonHeight);
  FCreateButton.Default := True;
  FCreateButton.OnClick := CreateClick;
  ClientHeight := Top + ButtonHeight + Margin;
  FitDialogFrame(Self, FPPI);

  ApplyIdeTheme;
  if IsDarkColor(Color) then
  begin
    FErrorLabel.Font.Color := RGB(255, 153, 164);
    Separator.Pen.Color := RGB(80, 80, 80);
  end
  else
  begin
    FErrorLabel.Font.Color := RGB(196, 43, 28);
    Separator.Pen.Color := RGB(200, 200, 200);
  end;
  Separator.Brush.Color := Separator.Pen.Color;

  // The AI area works only with an AI engine of the IDE
  Plugin := EditorAIPlugin(FAIProblem);
  if Plugin <> nil then
    FAIProblem := ''
  else
    FAIProblem := 'Turn on an AI engine in Tools > Options > IDE > Smart CodeInsight to create the app from a prompt.';

  Options := LoadOptions(FProject.Root, AddToGroup);
  FNameEdit.Text := FProject.Name;
  FLocationEdit.Text := ExtractFileDir(FProject.Directory);
  FGroupCheck.Checked := AddToGroup;
  ShowOptions(Options);
  FHasGroup := (BorlandIDEServices as IOTAModuleServices).MainProjectGroup <> nil;
  if not FHasGroup then
    FGroupCheck.Checked := False;
  FNameEdit.OnChange := ValuesChange;
  FLocationEdit.OnChange := ValuesChange;
  for Edit in TArray<TEdit>.Create(FTitleEdit, FWidthEdit, FHeightEdit, FMinWidthEdit, FMinHeightEdit, FIconEdit,
    FLanguagesEdit, FAccentEdit) do
    Edit.OnChange := ValuesChange;
  for Box in TArray<TComboBox>.Create(FStartBox, FThemeBox, FBackdropBox, FStyleBox, FPlatformsBox, FDeploymentBox,
    FPreviewBox) do
    Box.OnChange := ValuesChange;
  for Check in TArray<TCheckBox>.Create(FTitleBarCheck, FSettingsCheck, FDataModuleCheck, FLanguagesCheck,
    FStylerCheck, FFollowAccentCheck, FGroupCheck) do
    Check.OnClick := ValuesChange;
  FTemplateBox.OnChange := TemplateChange;
  FPrompt.OnChange := ValuesChange;
  ActiveControl := FNameEdit;
  ValuesChange(nil);
end;

destructor TNewAppDialog.Destroy;
begin
  if FRequest <> nil then
    FRequest.Detach;
  FRequest := nil;
  FRequestRef := nil;
  inherited;
end;

function TNewAppDialog.Scale(AValue: Integer): Integer;
begin
  Result := DialogScale(AValue, FPPI);
end;

function TNewAppDialog.AddLabel(const ACaption: string; ALeft, ATop, AWidth: Integer): TLabel;
begin
  Result := TLabel.Create(Self);
  Result.Parent := Self;
  Result.Caption := ACaption;
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Width := AWidth;
end;

function TNewAppDialog.AddEdit(ALeft, ATop, AWidth: Integer): TEdit;
var
  I: Integer;
begin
  Result := TEdit.Create(Self);
  Result.Parent := Self;
  Result.SetBounds(ALeft, ATop, AWidth, Result.Height);
  // A caption right above names the field and moves the focus to it
  for I := ControlCount - 2 downto 0 do
    if (Controls[I] is TLabel) and (Controls[I].Left = ALeft) and (TLabel(Controls[I]).FocusControl = nil) and
      (Controls[I].Top < ATop) and (Controls[I].Top >= ATop - Scale(24)) then
    begin
      TLabel(Controls[I]).FocusControl := Result;
      Break;
    end;
end;

function TNewAppDialog.AddCombo(ALeft, ATop, AWidth: Integer; const AItems: array of string): TComboBox;
var
  Item: string;
  I: Integer;
begin
  Result := TComboBox.Create(Self);
  Result.Parent := Self;
  Result.Style := csDropDownList;
  Result.SetBounds(ALeft, ATop, AWidth, Result.Height);
  for Item in AItems do
    Result.Items.Add(Item);
  if Result.Items.Count > 0 then
    Result.ItemIndex := 0;
  for I := ControlCount - 2 downto 0 do
    if (Controls[I] is TLabel) and (Controls[I].Left = ALeft) and (TLabel(Controls[I]).FocusControl = nil) and
      (Controls[I].Top < ATop) and (Controls[I].Top >= ATop - Scale(24)) then
    begin
      TLabel(Controls[I]).FocusControl := Result;
      Break;
    end;
end;

function TNewAppDialog.AddCheck(const ACaption: string; ALeft, ATop, AWidth: Integer): TCheckBox;
begin
  Result := TCheckBox.Create(Self);
  Result.Parent := Self;
  Result.Caption := ACaption;
  Result.SetBounds(ALeft, ATop, AWidth, Scale(20));
end;

function TNewAppDialog.AddButton(const ACaption: string; ALeft, ATop, AWidth, AHeight: Integer): TButton;
begin
  Result := TButton.Create(Self);
  Result.Parent := Self;
  Result.Caption := ACaption;
  Result.SetBounds(ALeft, ATop, AWidth, AHeight);
end;

procedure TNewAppDialog.ApplyIdeTheme;
var
  Theming: IOTAIDEThemingServices;
begin
  if not IdeTheming(Theming) then
    Exit;
  if not NewAppClassRegistered then
  begin
    Theming.RegisterFormClass(TCustomFormClass(ClassType));
    NewAppClassRegistered := True;
  end;
  Theming.ApplyTheme(Self);
end;

procedure TNewAppDialog.ShowOptions(const AOptions: TWizardOptions);
var
  Width, Height, MinWidth, MinHeight, I: Integer;
begin
  FUpdating := True;
  try
    FTemplateBox.ItemIndex := Ord(AOptions.Template);
    FTitleEdit.Text := AOptions.Title;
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
    FWidthEdit.Text := IntToStr(Width);
    FHeightEdit.Text := IntToStr(Height);
    FMinWidthEdit.Text := IfThen(MinWidth > 0, IntToStr(MinWidth), '');
    FMinHeightEdit.Text := IfThen(MinHeight > 0, IntToStr(MinHeight), '');
    FStartBox.ItemIndex := Ord(AOptions.Start);
    FIconEdit.Text := AOptions.IconFile;
    FTitleBarCheck.Checked := AOptions.CustomTitleBar;
    FSettingsCheck.Checked := AOptions.SettingsPage;
    FDataModuleCheck.Checked := AOptions.DataModule;
    FLanguagesCheck.Checked := AOptions.Languages <> '';
    if AOptions.Languages <> '' then
      FLanguagesEdit.Text := AOptions.Languages
    else
      FLanguagesEdit.Text := 'en-US';
    FThemeBox.ItemIndex := Ord(AOptions.Theme);
    FBackdropBox.ItemIndex := Ord(AOptions.Backdrop);
    FStylerCheck.Checked := AOptions.Styler;
    FStyleBox.ItemIndex := 0;
    for I := 0 to High(WizardStylePresets) do
      if SameText(WizardStylePresets[I], AOptions.StylePreset) then
        FStyleBox.ItemIndex := I;
    FFollowAccentCheck.Checked := AOptions.AccentColor = '';
    FAccentEdit.Text := IfThen(AOptions.AccentColor <> '', AOptions.AccentColor, '#0078D4');
    FPlatformsBox.ItemIndex := Ord(AOptions.Platforms);
    FDeploymentBox.ItemIndex := Ord(AOptions.Deployment);
    if AOptions.Preview = wpvWin32 then
      FPreviewBox.ItemIndex := 1
    else
      FPreviewBox.ItemIndex := 0;
  finally
    FUpdating := False;
  end;
end;

function TNewAppDialog.ReadOptions(out AError: string): TWizardOptions;

  function Number(AEdit: TEdit; const AWhat: string): Integer;
  begin
    if Trim(AEdit.Text) = '' then
      Exit(0);
    Result := StrToIntDef(Trim(AEdit.Text), -1);
    if (Result < 0) and (AError = '') then
      AError := 'The ' + AWhat + ' must be a number.';
  end;

begin
  AError := '';
  Result := Default(TWizardOptions);
  Result.Template := TWizardTemplate(Max(FTemplateBox.ItemIndex, 0));
  Result.Title := Trim(FTitleEdit.Text);
  Result.Width := Number(FWidthEdit, 'width');
  Result.Height := Number(FHeightEdit, 'height');
  Result.MinWidth := Number(FMinWidthEdit, 'smallest width');
  Result.MinHeight := Number(FMinHeightEdit, 'smallest height');
  Result.Start := TWizardStart(Max(FStartBox.ItemIndex, 0));
  Result.Theme := TWizardTheme(Max(FThemeBox.ItemIndex, 0));
  Result.Backdrop := TWizardBackdrop(Max(FBackdropBox.ItemIndex, 0));
  Result.CustomTitleBar := FTitleBarCheck.Checked;
  Result.SettingsPage := FSettingsCheck.Checked and (Result.Template <> wtBlank);
  Result.DataModule := FDataModuleCheck.Checked;
  if FLanguagesCheck.Checked then
  begin
    Result.Languages := Trim(FLanguagesEdit.Text);
    if (Result.Languages = '') and (AError = '') then
      AError := 'Name the languages, for example en-US, de-DE.';
  end;
  Result.IconFile := Trim(FIconEdit.Text);
  Result.Styler := FStylerCheck.Checked;
  if Result.Styler then
  begin
    if FStyleBox.ItemIndex > 0 then
      Result.StylePreset := WizardStylePresets[FStyleBox.ItemIndex];
    if not FFollowAccentCheck.Checked then
      Result.AccentColor := Trim(FAccentEdit.Text).ToUpper;
  end;
  Result.Platforms := TWizardPlatforms(Max(FPlatformsBox.ItemIndex, 0));
  Result.Deployment := TWizardDeployment(Max(FDeploymentBox.ItemIndex, 0));
  if FPreviewBox.ItemIndex = 1 then
    Result.Preview := wpvWin32
  else
    Result.Preview := wpvWin64;
  if AError = '' then
    AError := ValidateOptions(Result);
end;

procedure TNewAppDialog.UpdateEnabled;
var
  Pages: Boolean;
begin
  Pages := FTemplateBox.ItemIndex > 0;
  FSettingsCheck.Enabled := Pages and not FBusy;
  FLanguagesEdit.Enabled := FLanguagesCheck.Checked and not FBusy;
  FStyleBox.Enabled := FStylerCheck.Checked and not FBusy;
  // Without the Styler WinUI always follows the Windows accent
  FFollowAccentCheck.Enabled := FStylerCheck.Checked and not FBusy;
  if not FStylerCheck.Checked then
  begin
    FUpdating := True;
    FFollowAccentCheck.Checked := True;
    FUpdating := False;
  end;
  FAccentEdit.Enabled := FStylerCheck.Checked and not FFollowAccentCheck.Checked and not FBusy;
  FAccentButton.Enabled := FAccentEdit.Enabled;
  FPrompt.Enabled := (FAIProblem = '') and not FBusy;
  FGroupCheck.Enabled := FHasGroup and not FBusy;
end;

procedure TNewAppDialog.TemplateChange(Sender: TObject);
var
  Width, Height, MinWidth, MinHeight: Integer;
  Template: TWizardTemplate;
begin
  // A size still at the old template's size follows the new template
  for Template := Low(TWizardTemplate) to High(TWizardTemplate) do
  begin
    TemplateSize(Template, Width, Height, MinWidth, MinHeight);
    if (Trim(FWidthEdit.Text) = IntToStr(Width)) and (Trim(FHeightEdit.Text) = IntToStr(Height)) then
    begin
      TemplateSize(TWizardTemplate(Max(FTemplateBox.ItemIndex, 0)), Width, Height, MinWidth, MinHeight);
      FUpdating := True;
      try
        FWidthEdit.Text := IntToStr(Width);
        FHeightEdit.Text := IntToStr(Height);
        FMinWidthEdit.Text := IfThen(MinWidth > 0, IntToStr(MinWidth), '');
        FMinHeightEdit.Text := IfThen(MinHeight > 0, IntToStr(MinHeight), '');
      finally
        FUpdating := False;
      end;
      Break;
    end;
  end;
  ValuesChange(Sender);
end;

procedure TNewAppDialog.ValuesChange(Sender: TObject);
var
  Name, Location, Error, OptionsError: string;
begin
  if FUpdating then
    Exit;
  UpdateEnabled;
  Name := Trim(FNameEdit.Text);
  Location := Trim(FLocationEdit.Text);
  Error := FValidate(Name, Location);
  if (Error = '') or ((Name <> '') and (Location <> '')) then
    FTargetLabel.Caption := 'Project folder: ' + IncludeTrailingPathDelimiter(Location) + Name
  else
    FTargetLabel.Caption := '';
  // The name is taken: offer the next free one
  FFreeName := '';
  if (Error <> '') and (Location <> '') and TDirectory.Exists(Location) and
    TDirectory.Exists(TPath.Combine(Location, Name)) then
  begin
    FFreeName := FreeProjectName(Location, TRegEx.Replace(Name, '\d+$', ''));
    if not IsValidIdent(FFreeName) then
      FFreeName := FreeProjectName(Location, 'WinUIApp');
  end;
  FFreeNameButton.Visible := FFreeName <> '';
  FFreeNameButton.Caption := 'Use ' + FFreeName;
  ReadOptions(OptionsError);
  if Error = '' then
    Error := OptionsError;
  if not FBusy then
    FErrorLabel.Caption := Error;
  FCreateButton.Enabled := (Error = '') and not FBusy;
  if FAIProblem <> '' then
    FAINote.Caption := FAIProblem
  else if not FBusy then
    FAINote.Caption := AIDefaultNote;
end;

procedure TNewAppDialog.BrowseClick(Sender: TObject);
var
  Picker: TFileOpenDialog;
begin
  Picker := TFileOpenDialog.Create(Self);
  try
    Picker.Title := 'Folder that will contain the project folder';
    Picker.Options := [fdoPickFolders, fdoPathMustExist, fdoForceFileSystem];
    Picker.OkButtonLabel := 'Select Folder';
    if TDirectory.Exists(FLocationEdit.Text) then
      Picker.DefaultFolder := FLocationEdit.Text;
    if Picker.Execute(Handle) then
      FLocationEdit.Text := Picker.FileName;
  finally
    Picker.Free;
  end;
end;

procedure TNewAppDialog.IconClick(Sender: TObject);
var
  Picker: TFileOpenDialog;
  FileType: TFileTypeItem;
begin
  Picker := TFileOpenDialog.Create(Self);
  try
    Picker.Title := 'The icon of the app';
    Picker.Options := [fdoFileMustExist, fdoForceFileSystem];
    FileType := Picker.FileTypes.Add;
    FileType.DisplayName := 'Icons (*.ico)';
    FileType.FileMask := '*.ico';
    if FileExists(FIconEdit.Text) then
      Picker.DefaultFolder := ExtractFileDir(FIconEdit.Text);
    if Picker.Execute(Handle) then
      FIconEdit.Text := Picker.FileName;
  finally
    Picker.Free;
  end;
end;

procedure TNewAppDialog.AccentClick(Sender: TObject);
var
  Text: string;
begin
  Text := Trim(FAccentEdit.Text);
  if PickColour(Text) then
    FAccentEdit.Text := Text;
end;

procedure TNewAppDialog.FreeNameClick(Sender: TObject);
begin
  if FFreeName <> '' then
  begin
    FNameEdit.Text := FFreeName;
    FNameEdit.SetFocus;
    FNameEdit.SelectAll;
  end;
end;

procedure TNewAppDialog.SetBusy(ABusy: Boolean; const ANote: string);
var
  I: Integer;
begin
  FBusy := ABusy;
  for I := 0 to ControlCount - 1 do
    if (Controls[I] is TWinControl) and (Controls[I] <> FCancelButton) then
      Controls[I].Enabled := not ABusy;
  if not ABusy then
    ValuesChange(nil);
  UpdateEnabled;
  FCreateButton.Enabled := not ABusy and (FErrorLabel.Caption = '');
  FAINote.Caption := ANote;
  if ABusy then
    Screen.Cursor := crAppStart
  else
    Screen.Cursor := crDefault;
end;

procedure TNewAppDialog.CreateClick(Sender: TObject);
var
  Error: string;
begin
  if FBusy then
    Exit;
  ReadOptions(Error);
  if Error <> '' then
    Exit;
  if (FAIProblem = '') and (Trim(FPrompt.Text) <> '') then
    StartAI
  else
    ModalResult := mrOk;
end;

procedure TNewAppDialog.CancelClick(Sender: TObject);
begin
  if FBusy then
  begin
    // Esc or Cancel while AI writes: drop the answer, keep the dialog
    if FRequest <> nil then
      FRequest.Detach;
    FRequest := nil;
    FRequestRef := nil;
    SetBusy(False, 'Cancelled. Change the prompt and press Create again.');
    Exit;
  end;
  ModalResult := mrCancel;
end;

procedure TNewAppDialog.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  // The close box while AI writes cancels the request too
  if FRequest <> nil then
    FRequest.Detach;
  FRequest := nil;
  FRequestRef := nil;
  Screen.Cursor := crDefault;
end;

procedure TNewAppDialog.StartAI;
var
  Plugin: IOTAAIPlugin;
  Problem, Error, Description: string;
  Project: TWizardProject;
begin
  Plugin := EditorAIPlugin(Problem);
  if Plugin = nil then
  begin
    FAINote.Caption := Problem;
    Exit;
  end;
  Project := FProject;
  Project.Name := Trim(FNameEdit.Text);
  Project.Directory := TPath.Combine(Trim(FLocationEdit.Text), Project.Name);
  Project.Options := ReadOptions(Error);
  Project.Options.AIContent := '';
  FAIOptions := Project.Options;
  FAIXaml := EmptyContentXaml(Project, FAICursor);
  Description := 'This is the first screen of a new application, made from scratch: ' + Trim(FPrompt.Text) + #13#10 +
    'Fill the empty place with the whole screen. Event attributes such as Click="SaveClick" are welcome: each ' +
    'becomes an empty Delphi method. Do not use {Binding}. Use sample data written in the XAML.';
  FRequest := TWizardAIRequest.Create;
  FRequestRef := FRequest;
  FRequest.FDialog := Self;
  FRequest.FPlugin := Plugin;
  FRequest.FNotifier := Plugin.AddNotifier(FRequest);
  SetBusy(True, 'Writing the app with ' + Plugin.Name + '... (Esc cancels)');
  FRequest.FID := Plugin.Chat(BuildXamlFromDescription(FAIXaml, FAICursor, Description, []));
end;

procedure TNewAppDialog.AIAnswered(const AAnswer, AError: string);
var
  Block, Repairs, Unknown, Text, Content: string;
  Vocabulary: IXamlVocabulary;
  Ghost: TXamlGhost;
  Cursor: Integer;
  Handlers: TArray<string>;
begin
  FRequest := nil;
  FRequestRef := nil;
  if AError <> '' then
  begin
    SetBusy(False, AError);
    Exit;
  end;
  try
    Block := CleanXamlCompletion(AAnswer);
    if Block = '' then
    begin
      SetBusy(False, 'The answer had no XAML. Describe the app differently and press Create again.');
      Exit;
    end;
    Vocabulary := XamlVocabulary(TPath.Combine(TPath.Combine(Trim(FLocationEdit.Text), Trim(FNameEdit.Text)),
      'MainWindow.xaml'), FAIXaml);
    // Known mistakes put right, then the names checked and their case corrected, as in the editor
    Block := RepairXamlAnswer(Block, Vocabulary, Repairs);
    if not CorrectXamlSuggestion('', 0, Block, Vocabulary, Ghost, Unknown) then
    begin
      SetBusy(False, 'The answer uses ' + Unknown + ', which XAML does not know. Press Create to ask again, or ' +
        'describe the app differently.');
      Exit;
    end;
    Block := Ghost.Text;
    if IsWholeXamlFile(FAIXaml, Block) then
      Text := AdjustLineBreaks(Block.Trim, tlbsCRLF) + #13#10
    else
      Text := PlaceXamlBlock(FAIXaml, FAICursor, FAICursor, Block, Cursor);
    Content := PrepareAIContent(Text, Handlers);
    XamlElements(Content); // raises when the XAML does not parse
    FProject.Options := FAIOptions;
    FProject.Options.AIContent := Content;
  except
    on E: Exception do
    begin
      SetBusy(False, 'The answer is not usable XAML (' + E.Message + '). Press Create to ask again.');
      Exit;
    end;
  end;
  FBusy := False;
  Screen.Cursor := crDefault;
  ModalResult := mrOk;
end;

function AskNewProject(var AProject: TWizardProject; out AAddToGroup: Boolean;
  const AValidate: TWizardValidator): Boolean;
var
  Dialog: TNewAppDialog;
  Error: string;
begin
  AAddToGroup := False;
  Dialog := TNewAppDialog.CreateDialog(AProject, AValidate);
  try
    Dialog.FNameEdit.SelectAll;
    Result := Dialog.ShowModal = mrOk;
    if Result then
    begin
      AProject.Name := Trim(Dialog.FNameEdit.Text);
      AProject.Directory := TPath.Combine(ExcludeTrailingPathDelimiter(Trim(Dialog.FLocationEdit.Text)), AProject.Name);
      // With AI, the options it wrote the XAML for
      if Dialog.FProject.Options.AIContent <> '' then
        AProject.Options := Dialog.FProject.Options
      else
        AProject.Options := Dialog.ReadOptions(Error);
      AAddToGroup := Dialog.FGroupCheck.Checked and Dialog.FHasGroup;
      SaveProjectFolder(ExcludeTrailingPathDelimiter(Trim(Dialog.FLocationEdit.Text)));
      SaveOptions(AProject.Options, AAddToGroup);
    end;
  finally
    Dialog.Free;
  end;
end;

function AskNewWindow(var AUnitName: string; const AValidate: TWizardValidator): Boolean;
begin
  Result := AskNewUnit('New RADWinUI Window',
    'Another window for the active project: a .xaml file with its code in a .pas unit, ' +
    'added to the project.', AUnitName, AValidate);
end;

function AskNewUnit(const ATitle, AText: string; var AUnitName: string; const AValidate: TWizardValidator): Boolean;
var
  Dialog: TWizardDialog;
begin
  Dialog := TWizardDialog.CreateDialog(ATitle, AText, '&Unit name', 'Files: %0:s.xaml, %0:s.pas, class T%0:s', False,
    AValidate);
  try
    Dialog.FNameEdit.Text := AUnitName;
    Dialog.FNameEdit.SelectAll;
    Result := Dialog.ShowModal = mrOk;
    if Result then
      AUnitName := Trim(Dialog.FNameEdit.Text);
  finally
    Dialog.Free;
  end;
end;

procedure ShowWizardMessage(const ATitle, AHeading, AText: string; AWarning: Boolean);
begin
  if AWarning then
    ThemedMessageDlg(AHeading + sLineBreak + sLineBreak + AText, mtWarning, [mbOK], ATitle)
  else
    ThemedMessageDlg(AHeading + sLineBreak + sLineBreak + AText, mtInformation, [mbOK], ATitle);
end;

end.
