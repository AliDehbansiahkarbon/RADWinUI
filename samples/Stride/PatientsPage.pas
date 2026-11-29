unit PatientsPage;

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
  PatientsPage.Xaml;

type
  TPatientsPage = class(TPatientsPageBase)   // generated from PatientsPage.xaml
  private
    FView: TWinUIBindableList<TPatient>;
    FHome: TWinUIBindableList<TExercise>;
    FFilter: string;
    FPatient: TPatient;
    procedure ApplyFilter(ASelect: TPatient);
    procedure ShowPatient(APatient: TPatient);
    procedure DrawPain;
    procedure ShowCounts;
    procedure ClinicChanged(Sender: TObject);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
    /// <summary>active, waiting, discharged or all; patient:Name selects one, search:Text filters by text.</summary>
    procedure ShowFilter(const AFilter: string);
  published
    procedure FilterClick(Sender: TObject);
    procedure FilterTextChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
    procedure PatientChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure PainPlotSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
    procedure SendClick(Sender: TObject);
    procedure BookClick(Sender: TObject);
    procedure DischargeClick(Sender: TObject);
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  RADWinUI.Abi,
  RADWinUI.Motion,
  ClinicTheme,
  MainWindow;

const
  Filters: array[0..3] of string = ('all', 'active', 'waiting', 'discharged');
  PhaseHints: array[0..3] of string = ('Calm the pain and swelling', 'Restore the range of motion',
    'Build strength and control', 'Sport, work and daily life');

function Point(AX, AY: Double): TWinUIPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

function At(ALeft, ATop: Double): TWinUIThickness;
begin
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Right := 0;
  Result.Bottom := 0;
end;

procedure SetChecked(AButton: TWinUIToggleButton; AValue: Boolean);
begin
  AButton.IsChecked := PropertyValue.CreateBoolean(AValue) as IReference_Boolean;
end;

procedure ShowIf(AElement: TWinUIUIElement; AVisible: Boolean);
begin
  if AVisible then
    AElement.Visibility := TWinUIVisibility.Visible
  else
    AElement.Visibility := TWinUIVisibility.Collapsed;
end;

constructor TPatientsPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  FView := TWinUIBindableList<TPatient>.Create(False);
  FHome := TWinUIBindableList<TExercise>.Create(False);
  PatientList.ItemsSource := FView;
  HomeList.ItemsSource := FHome;
  FFilter := 'active';
  Clinic.Listen(ClinicChanged);
end;

destructor TPatientsPage.Destroy;
begin
  Clinic.Unlisten(ClinicChanged);
  inherited;
  FView.Free;
  FHome.Free;
end;

procedure TPatientsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  ShowCounts;
  if AArgs.Parameter.AsString <> '' then
    ShowFilter(AArgs.Parameter.AsString)
  else
    ShowFilter('active');
  if Motion then
  begin
    TWinUIMotion.Enter(Header, 30, 460, 20);
    TWinUIMotion.Enter(ListCard, 100, 500, 24);
    TWinUIMotion.Enter(RecordCard, 170, 520, 26);
  end;
end;

procedure TPatientsPage.ClinicChanged(Sender: TObject);
begin
  ShowCounts;
  if FPatient <> nil then
    NextText.Text := FPatient.NextVisitText;
end;

procedure TPatientsPage.ShowCounts;
begin
  CountText.Text := Format('%d in treatment, %d on the waiting list, %d discharged',
    [Clinic.CountPatients(TPatientStatus.Active), Clinic.CountPatients(TPatientStatus.Waiting),
     Clinic.CountPatients(TPatientStatus.Discharged)]);
end;

procedure TPatientsPage.ShowFilter(const AFilter: string);
var
  Chosen: TPatient;
begin
  Chosen := nil;
  if AFilter.StartsWith('patient:') then
  begin
    Chosen := Clinic.FindPatient(Copy(AFilter, 9, MaxInt));
    FFilter := 'all';
    FilterBox.Text := '';
  end
  else if AFilter.StartsWith('search:') then
  begin
    FFilter := 'all';
    FilterBox.Text := Copy(AFilter, 8, MaxInt);
  end
  else
    FFilter := AFilter;
  ApplyFilter(Chosen);
end;

procedure TPatientsPage.ApplyFilter(ASelect: TPatient);
var
  Chips: TArray<TWinUIToggleButton>;
  Text: string;
  I: Integer;
  P: TPatient;
  Match: Boolean;
begin
  Chips := [Filter0, Filter1, Filter2, Filter3];
  for I := 0 to 3 do
    SetChecked(Chips[I], Filters[I] = FFilter);
  if StrideWindow <> nil then
    StrideWindow.MarkSub(FFilter);
  Text := LowerCase(Trim(FilterBox.Text));
  FView.Clear;
  for I := 0 to Clinic.Patients.Count - 1 do
  begin
    P := Clinic.Patients[I];
    if FFilter = 'active' then
      Match := P.IsActive
    else if FFilter = 'waiting' then
      Match := P.IsWaiting
    else if FFilter = 'discharged' then
      Match := P.IsDischarged
    else
      Match := True;
    if Match and (Text <> '') then
      Match := (Pos(Text, LowerCase(P.Name)) > 0) or (Pos(Text, LowerCase(P.Condition)) > 0) or
        (Pos(Text, LowerCase(P.Area)) > 0);
    if Match then
      FView.Add(P);
  end;
  ShowIf(EmptyText, FView.Count = 0);
  if FView.Count = 0 then
    Exit;
  if (ASelect = nil) or (FView.IndexOf(ASelect) < 0) then
  begin
    if (FPatient <> nil) and (FView.IndexOf(FPatient) >= 0) then
      ASelect := FPatient
    else
      ASelect := FView[0];
  end;
  PatientList.SelectedIndex := FView.IndexOf(ASelect);
  ShowPatient(ASelect);
end;

procedure TPatientsPage.ShowPatient(APatient: TPatient);
var
  Done: TArray<TWinUIUIElement>;
  Todo, Current: TArray<TWinUIUIElement>;
  Rows: TArray<TWinUIFrameworkElement>;
  Captions: TArray<TWinUITextBlock>;
  I, First, Phase: Integer;
  History: TArray<Integer>;
begin
  if APatient = nil then
    Exit;
  FPatient := APatient;
  BigInitials.Text := APatient.Initials;
  NameText.Text := APatient.Name;
  InfoText.Text := Format('%d years  -  %s  -  %s', [APatient.Age, APatient.Insurer, APatient.Phone]);
  SessionsText.Text := Format('%d of %d', [APatient.SessionsDone, APatient.SessionsPlanned]);
  SessionsBar.Value := APatient.Progress;
  History := APatient.PainHistory;
  First := History[0];
  PainNow.Text := IntToStr(APatient.Pain);
  if APatient.Pain < First then
  begin
    PainDelta.Text := Format('Down from %d', [First]);
    PainDelta.Opacity := 1;
  end
  else
  begin
    PainDelta.Text := 'First visit';
    PainDelta.Opacity := 0.6;
  end;
  MobilityName.Text := APatient.MobilityName;
  if APatient.MobilityName.Contains('flexion') or APatient.MobilityName.Contains('rotation') or
    APatient.MobilityName.Contains('abduction') or APatient.MobilityName.Contains('Dorsiflexion') then
    MobilityValue.Text := IntToStr(APatient.Mobility) + #$00B0
  else
    MobilityValue.Text := IntToStr(APatient.Mobility);
  AreaText.Text := 'At the last visit';
  NextText.Text := APatient.NextVisitText;
  TherapistText.Text := 'with ' + APatient.TherapistName;
  GoalText.Text := APatient.Goal;
  ConditionText.Text := Format('%s, in treatment since %s', [APatient.Condition, FormatDateTime('mmmm d', APatient.Since, EN)]);
  VisitsText.Text := Format('%d visits', [Length(History)]);
  DischargeButton.IsEnabled := APatient.IsActive;
  BookButton.IsEnabled := not APatient.IsDischarged;

  // The plan: phases before the current one are done
  Done := [PhaseDone0, PhaseDone1, PhaseDone2, PhaseDone3];
  Todo := [PhaseTodo0, PhaseTodo1, PhaseTodo2, PhaseTodo3];
  Current := [PhaseNow0, PhaseNow1, PhaseNow2, PhaseNow3];
  Rows := [PhaseRow0, PhaseRow1, PhaseRow2, PhaseRow3];
  Captions := [PhaseCaption0, PhaseCaption1, PhaseCaption2, PhaseCaption3];
  Phase := APatient.Phase;
  if APatient.IsWaiting then
    Phase := -1;
  for I := 0 to 3 do
  begin
    ShowIf(Done[I], I < Phase);
    ShowIf(Todo[I], I > Phase);
    ShowIf(Current[I], I = Phase);
    Captions[I].Text := PhaseHints[I];
    if I <= Phase then
      Rows[I].Opacity := 1
    else
      Rows[I].Opacity := 0.7;
  end;
  if (Phase >= 0) and (Phase <= 3) then
    Captions[Phase].Text := 'In progress';

  // Three home exercises for the body area, or general ones
  FHome.Clear;
  for I := 0 to Clinic.Exercises.Count - 1 do
    if (FHome.Count < 3) and SameText(Clinic.Exercises[I].Area, APatient.Area) then
      FHome.Add(Clinic.Exercises[I]);
  I := 0;
  while (FHome.Count < 3) and (I < Clinic.Exercises.Count) do
  begin
    if (Clinic.Exercises[I].Area = 'Balance') and (FHome.IndexOf(Clinic.Exercises[I]) < 0) then
      FHome.Add(Clinic.Exercises[I]);
    Inc(I);
  end;

  DrawPain;
  if Motion then
  begin
    TWinUIMotion.Enter(RecordPanel, 0, 380, 12);
    TWinUIMotion.Reveal(PainPlot, 160, 800);
  end;
end;

// The pain score of each visit, 10 at the top, with a soft area under the line
procedure TPatientsPage.DrawPain;
var
  W, H, X, Y: Double;
  History: TArray<Integer>;
  Line, Area, P: IVector_Point;
  I: Integer;

  function YOf(AValue: Double): Double;
  begin
    Result := 8 + (H - 16) * (1 - AValue / 10);
  end;

  procedure Level(ALine: TWinUIPolyline; AValue: Double);
  begin
    P := ALine.Points;
    P.Clear;
    P.Append(Point(0, YOf(AValue)));
    P.Append(Point(W, YOf(AValue)));
  end;

begin
  if FPatient = nil then
    Exit;
  W := PainPlot.ActualWidth;
  H := PainPlot.ActualHeight;
  if (W < 20) or (H < 20) then
    Exit;
  Level(Grid0, 0);
  Level(Grid5, 5);
  Level(Grid10, 10);
  History := FPatient.PainHistory;
  Line := PainLine.Points;
  Area := PainArea.Points;
  Line.Clear;
  Area.Clear;
  X := 6;
  for I := 0 to High(History) do
  begin
    X := 6 + (W - 12) * I / Max(1, High(History));
    Y := YOf(History[I]);
    Line.Append(Point(X, Y));
    Area.Append(Point(X, Y));
  end;
  Area.Append(Point(X, YOf(0)));
  Area.Append(Point(6, YOf(0)));
  LastDot.Margin := At(X - 6, YOf(History[High(History)]) - 6);
end;

procedure TPatientsPage.PainPlotSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
begin
  DrawPain;
end;

procedure TPatientsPage.FilterClick(Sender: TObject);
begin
  FFilter := (Sender as TWinUIFrameworkElement).Tag.AsString;
  ApplyFilter(nil);
end;

procedure TPatientsPage.FilterTextChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
begin
  ApplyFilter(nil);
end;

procedure TPatientsPage.PatientChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
var
  Index: Integer;
begin
  Index := PatientList.SelectedIndex;
  if (Index >= 0) and (Index < FView.Count) and (FView[Index] <> FPatient) then
    ShowPatient(FView[Index]);
end;

procedure TPatientsPage.SendClick(Sender: TObject);
begin
  if FPatient = nil then
    Exit;
  StrideWindow.Notify(FPatient.Initials, 'Exercises sent to ' + FPatient.Name,
    Format('%d exercises with videos, in the patient app', [FHome.Count]));
end;

procedure TPatientsPage.BookClick(Sender: TObject);
begin
  if FPatient <> nil then
    StrideWindow.ShowPage(1, 'new:' + FPatient.Name);
end;

procedure TPatientsPage.DischargeClick(Sender: TObject);
var
  Patient: TPatient;
begin
  Patient := FPatient;
  if Patient = nil then
    Exit;
  MessageDlg(Format('Discharge %s? The treatment plan is closed and a summary goes to %s.',
    [Patient.Name, Patient.Insurer]), mtConfirmation, mbYesNo,
    procedure(AResult: TModalResult)
    begin
      if AResult <> mrYes then
        Exit;
      Patient.Status := TPatientStatus.Discharged;
      Patient.SessionsDone := Patient.SessionsPlanned;
      Clinic.Patients.ItemChanged(Patient);
      Clinic.Changed;
      ShowPatient(Patient);
    end);
end;

end.
