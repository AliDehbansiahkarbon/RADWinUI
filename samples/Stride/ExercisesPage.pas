unit ExercisesPage;

interface

uses
  System.SysUtils,
  System.UITypes,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  RADWinUI.Dialogs,
  ClinicData,
  ExercisesPage.Xaml;

type
  TExercisesPage = class(TExercisesPageBase)   // generated from ExercisesPage.xaml
  private
    FView: TWinUIBindableList<TExercise>;
    FArea: string;
    FChosen: TExercise;
    FPatients: TArray<TPatient>;
    procedure ApplyFilter;
    procedure ShowExercise(AExercise: TExercise);
    procedure ShowCount;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure AreaClick(Sender: TObject);
    procedure SearchChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
    procedure ExerciseClick(Sender: TObject; E: TWinUIItemClickEventArgs);
    procedure AssignClick(Sender: TObject);
  end;

implementation

uses
  RADWinUI.Abi,
  RADWinUI.Motion,
  ClinicTheme,
  MainWindow;

procedure SetChecked(AButton: TWinUIToggleButton; AValue: Boolean);
begin
  AButton.IsChecked := PropertyValue.CreateBoolean(AValue) as IReference_Boolean;
end;

constructor TExercisesPage.Create;
var
  I: Integer;
begin
  inherited;
  ApplyLook(Resources);
  FView := TWinUIBindableList<TExercise>.Create(False);
  ExerciseGrid.ItemsSource := FView;
  FArea := 'All';
  for I := 0 to Clinic.Patients.Count - 1 do
    if Clinic.Patients[I].IsActive then
    begin
      FPatients := FPatients + [Clinic.Patients[I]];
      AssignBox.Items.Add(Clinic.Patients[I].Name);
    end;
end;

destructor TExercisesPage.Destroy;
begin
  inherited;
  FView.Free;
end;

procedure TExercisesPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  ShowCount;
  ApplyFilter;
  if Clinic.Exercises.Count > 0 then
    ShowExercise(Clinic.Exercises[1]);
  if Motion then
  begin
    TWinUIMotion.Enter(Header, 30, 460, 20);
    TWinUIMotion.Enter(AreaStrip, 90, 460, 18);
    TWinUIMotion.Enter(ExerciseGrid, 150, 520, 26);
    TWinUIMotion.Enter(DetailPanel, 220, 520, 26);
  end;
end;

procedure TExercisesPage.ShowCount;
var
  I, Total: Integer;
begin
  Total := 0;
  for I := 0 to Clinic.Exercises.Count - 1 do
    Inc(Total, Clinic.Exercises[I].Assigned);
  CountText.Text := Format('%d exercises, %d assigned to patients', [Clinic.Exercises.Count, Total]);
end;

procedure TExercisesPage.ApplyFilter;
var
  Chips: TArray<TWinUIToggleButton>;
  Text: string;
  I: Integer;
  E: TExercise;
begin
  Chips := [Area0, Area1, Area2, Area3, Area4, Area5, Area6, Area7];
  for I := 0 to High(Chips) do
    SetChecked(Chips[I], Chips[I].Tag.AsString = FArea);
  Text := LowerCase(Trim(SearchBox.Text));
  FView.Clear;
  for I := 0 to Clinic.Exercises.Count - 1 do
  begin
    E := Clinic.Exercises[I];
    if ((FArea = 'All') or SameText(E.Area, FArea)) and
      ((Text = '') or (Pos(Text, LowerCase(E.Name)) > 0) or (Pos(Text, LowerCase(E.Description)) > 0)) then
      FView.Add(E);
  end;
  if (FChosen <> nil) and (FView.IndexOf(FChosen) >= 0) then
    ExerciseGrid.SelectedIndex := FView.IndexOf(FChosen);
end;

procedure TExercisesPage.ShowExercise(AExercise: TExercise);
begin
  FChosen := AExercise;
  DetailGlyph.Glyph := AExercise.Glyph;
  DetailName.Text := AExercise.Name;
  DetailDose.Text := Format('%s, %s', [AExercise.Dose, AExercise.Area]);
  DetailLevel.Text := AExercise.LevelText;
  DetailText.Text := AExercise.Description;
  DetailAssigned.Text := AExercise.AssignedText;
  // The card of the exercise in the panel shows as selected
  if ExerciseGrid.SelectedIndex <> FView.IndexOf(AExercise) then
    ExerciseGrid.SelectedIndex := FView.IndexOf(AExercise);
end;

procedure TExercisesPage.AreaClick(Sender: TObject);
begin
  FArea := (Sender as TWinUIFrameworkElement).Tag.AsString;
  ApplyFilter;
  if Motion then
    TWinUIMotion.Enter(ExerciseGrid, 0, 380, 14);
end;

procedure TExercisesPage.SearchChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
begin
  ApplyFilter;
end;

procedure TExercisesPage.ExerciseClick(Sender: TObject; E: TWinUIItemClickEventArgs);
var
  Clicked: IInterface;
  I: Integer;
begin
  Clicked := E.ClickedItem.Obj as IInterface;
  for I := 0 to FView.Count - 1 do
    if (FView.BindableAt(I) as IInterface) = Clicked then
    begin
      ShowExercise(FView[I]);
      if Motion then
        TWinUIMotion.Pulse(DetailGlyph, 1.25);
      Exit;
    end;
end;

procedure TExercisesPage.AssignClick(Sender: TObject);
var
  Patient: TPatient;
begin
  if FChosen = nil then
    Exit;
  if AssignBox.SelectedIndex < 0 then
  begin
    MessageDlg('Choose a patient first.', mtInformation, [mbOK]);
    Exit;
  end;
  Patient := FPatients[AssignBox.SelectedIndex];
  FChosen.Assigned := FChosen.Assigned + 1;
  Clinic.Exercises.ItemChanged(FChosen);
  if FView.IndexOf(FChosen) >= 0 then
    FView.ItemChanged(FChosen);
  ShowExercise(FChosen);
  ShowCount;
  StrideWindow.Notify(Patient.Initials, FChosen.Name + ' assigned', Format('%s, %s, in %s''s app', [FChosen.Dose,
    FChosen.LevelText, Patient.Name]));
  AssignBox.SelectedIndex := -1;
end;

end.
