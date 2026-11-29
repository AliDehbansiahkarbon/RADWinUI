unit SchedulePage;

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
  SchedulePage.Xaml;

type
  TSchedulePage = class(TSchedulePageBase)   // generated from SchedulePage.xaml
  private
    FColumns: array[0..3] of TWinUIBindableList<TVisit>;
    FWeek: TArray<TDate>;
    FDay: Integer;
    FFree: TArray<Integer>;
    FFilling: Boolean;
    FPatientNames: TArray<string>;
    procedure ShowWeek(AAnyDay: TDate);
    procedure ShowDay(AIndex: Integer; AAnimate: Boolean);
    procedure PlaceNowLine;
    procedure OpenBooking;
    procedure FillFreeTimes;
    procedure ClinicChanged(Sender: TObject);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure DayClick(Sender: TObject);
    procedure PrevWeekClick(Sender: TObject);
    procedure NextWeekClick(Sender: TObject);
    procedure TodayClick(Sender: TObject);
    procedure NewVisitClick(Sender: TObject);
    procedure BookChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure BookClick(Sender: TObject);
    procedure CancelBookClick(Sender: TObject);
  end;

implementation

uses
  System.Math,
  System.StrUtils,
  System.DateUtils,
  RADWinUI.Abi,
  RADWinUI.Motion,
  ClinicTheme;

const
  HourHeight = 104;
  FirstHour = 8;
  LastMinute = 18 * 60;
  Lengths: array[0..2] of Integer = (30, 45, 60);
  Kinds: array[0..7] of string = ('Follow-up', 'Initial assessment', 'Exercise session', 'Manual therapy',
    'Sports rehab', 'Dry needling', 'Gait training', 'Re-assessment');

function Thickness(ALeft, ATop: Double): TWinUIThickness;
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

constructor TSchedulePage.Create;
var
  I: Integer;
  T: TTherapist;
  Heads, Names: TArray<TWinUITextBlock>;
  Columns: TArray<TWinUIItemsControl>;
begin
  inherited;
  ApplyLook(Resources);
  Columns := [Column0, Column1, Column2, Column3];
  for I := 0 to 3 do
  begin
    FColumns[I] := TWinUIBindableList<TVisit>.Create(False);
    Columns[I].ItemsSource := FColumns[I];
  end;
  Heads := [HeadInitials0, HeadInitials1, HeadInitials2, HeadInitials3];
  Names := [HeadName0, HeadName1, HeadName2, HeadName3];
  for I := 0 to 3 do
  begin
    T := Clinic.Therapists[I];
    Heads[I].Text := T.Initials;
    Names[I].Text := T.Name.Replace('Dr. ', '');
    TherapistBox.Items.Add(T.Name);
  end;
  for I := 0 to Clinic.Patients.Count - 1 do
    if not Clinic.Patients[I].IsDischarged then
    begin
      PatientBox.Items.Add(Clinic.Patients[I].Name);
      FPatientNames := FPatientNames + [Clinic.Patients[I].Name];
    end;
  for I := 0 to High(Lengths) do
    LengthBox.Items.Add(Format('%d minutes', [Lengths[I]]));
  for I := 0 to High(Kinds) do
    KindBox.Items.Add(Kinds[I]);
  for I := 0 to High(Rooms) do
    RoomBox.Items.Add(Rooms[I]);
  Clinic.Listen(ClinicChanged);
end;

destructor TSchedulePage.Destroy;
var
  I: Integer;
begin
  Clinic.Unlisten(ClinicChanged);
  inherited;
  for I := 0 to 3 do
    FColumns[I].Free;
end;

procedure TSchedulePage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  ShowWeek(Date);
  if Motion then
  begin
    TWinUIMotion.Enter(Header, 30, 460, 20);
    TWinUIMotion.Enter(DayStrip, 90, 460, 20);
    TWinUIMotion.Enter(DayCard, 160, 520, 26);
  end;
  // new opens the booking panel, new:Name with that patient chosen
  if AArgs.Parameter.AsString.StartsWith('new') then
  begin
    if AArgs.Parameter.AsString.StartsWith('new:') then
      PatientBox.SelectedIndex := IndexStr(Copy(AArgs.Parameter.AsString, 5, MaxInt), FPatientNames);
    OpenBooking;
  end;
end;

procedure TSchedulePage.ClinicChanged(Sender: TObject);
begin
  ShowDay(FDay, False);
end;

procedure TSchedulePage.ShowWeek(AAnyDay: TDate);
var
  Names, Numbers, Counts: TArray<TWinUITextBlock>;
  I, Total, Today: Integer;
begin
  FWeek := WorkWeek(AAnyDay);
  Names := [DayName0, DayName1, DayName2, DayName3, DayName4, DayName5];
  Numbers := [DayNumber0, DayNumber1, DayNumber2, DayNumber3, DayNumber4, DayNumber5];
  Counts := [DayCount0, DayCount1, DayCount2, DayCount3, DayCount4, DayCount5];
  Total := 0;
  Today := 0;
  for I := 0 to 5 do
  begin
    Names[I].Text := FormatDateTime('ddd', FWeek[I], EN);
    Numbers[I].Text := IntToStr(DayOf(FWeek[I]));
    Counts[I].Text := Format('%d sessions', [Clinic.SessionsOn(FWeek[I])]);
    Inc(Total, Clinic.SessionsOn(FWeek[I]));
    if FWeek[I] = Date then
      Today := I;
  end;
  WeekText.Text := Format('Week %d, %s to %s  -  %d sessions', [WeekOf(FWeek[0]),
    FormatDateTime('mmmm d', FWeek[0], EN), FormatDateTime('mmmm d', FWeek[5], EN), Total]);
  ShowDay(Today, False);
end;

procedure TSchedulePage.ShowDay(AIndex: Integer; AAnimate: Boolean);
var
  Buttons: TArray<TWinUIToggleButton>;
  HeadCounts: TArray<TWinUITextBlock>;
  Columns: TArray<TWinUIItemsControl>;
  T, Last, Count: Integer;
  Visit: TVisit;
begin
  FDay := AIndex;
  Buttons := [DayButton0, DayButton1, DayButton2, DayButton3, DayButton4, DayButton5];
  for T := 0 to 5 do
    SetChecked(Buttons[T], T = AIndex);
  HeadCounts := [HeadCount0, HeadCount1, HeadCount2, HeadCount3];
  Columns := [Column0, Column1, Column2, Column3];
  for T := 0 to 3 do
  begin
    // Each card sits below the free time before it: a gap, then the card
    FColumns[T].Clear;
    Last := FirstHour * 60;
    Count := 0;
    for Visit in Clinic.VisitsOf(FWeek[AIndex], T) do
    begin
      Visit.GapValue := (Visit.Start - Last) * HourHeight / 60 + 2;
      Visit.HeightValue := Visit.Length * HourHeight / 60 - 4;
      Last := Visit.Start + Visit.Length;
      FColumns[T].Add(Visit);
      if not Visit.IsCancelled then
        Inc(Count);
    end;
    if Count = 1 then
      HeadCounts[T].Text := '1 session'
    else
      HeadCounts[T].Text := Format('%d sessions', [Count]);
    if AAnimate and Motion then
      TWinUIMotion.Enter(Columns[T], T * 50, 380, 14);
  end;
  PlaceNowLine;
end;

procedure TSchedulePage.PlaceNowLine;
var
  Y: Double;
begin
  if (FWeek[FDay] = Date) and (Clinic.NowMinutes >= FirstHour * 60) and (Clinic.NowMinutes <= LastMinute) then
  begin
    Y := (Clinic.NowMinutes - FirstHour * 60) * HourHeight / 60 + 8 - 5;
    NowLine.Margin := Thickness(44, Y);
    NowLine.Visibility := TWinUIVisibility.Visible;
    DayScroller.ScrollToVerticalOffset(Max(0, Y - HourHeight * 1.5));
  end
  else
  begin
    NowLine.Visibility := TWinUIVisibility.Collapsed;
    DayScroller.ScrollToVerticalOffset(0);
  end;
end;

procedure TSchedulePage.DayClick(Sender: TObject);
begin
  ShowDay(StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0), True);
end;

procedure TSchedulePage.PrevWeekClick(Sender: TObject);
begin
  ShowWeek(FWeek[0] - 7);
end;

procedure TSchedulePage.NextWeekClick(Sender: TObject);
begin
  ShowWeek(FWeek[0] + 7);
end;

procedure TSchedulePage.TodayClick(Sender: TObject);
begin
  ShowWeek(Date);
end;

procedure TSchedulePage.NewVisitClick(Sender: TObject);
begin
  OpenBooking;
end;

{ Booking }

procedure TSchedulePage.OpenBooking;
var
  I, Day: Integer;
begin
  FFilling := True;
  try
    BookDayBox.Items.Clear;
    Day := 0;
    for I := 0 to 5 do
    begin
      BookDayBox.Items.Add(FormatDateTime('dddd, mmmm d', FWeek[I], EN));
      if FWeek[I] = Date then
        Day := I;
    end;
    BookDayBox.SelectedIndex := Max(Day, FDay);
    if TherapistBox.SelectedIndex < 0 then
      TherapistBox.SelectedIndex := 1;
    if LengthBox.SelectedIndex < 0 then
      LengthBox.SelectedIndex := 1;
    if KindBox.SelectedIndex < 0 then
      KindBox.SelectedIndex := 0;
    if RoomBox.SelectedIndex < 0 then
      RoomBox.SelectedIndex := 0;
  finally
    FFilling := False;
  end;
  FillFreeTimes;
  if BookPanel.Visibility <> TWinUIVisibility.Visible then
  begin
    BookPanel.Visibility := TWinUIVisibility.Visible;
    if Motion then
      TWinUIMotion.Enter(BookPanel, 0, 420, 0);
  end;
end;

// The start times, every quarter of an hour, where the therapist is free for the whole length
procedure TSchedulePage.FillFreeTimes;
var
  Day: TDate;
  T, Len, Start, Earliest: Integer;
  Busy: Boolean;
  Visit: TVisit;
  Visits: TArray<TVisit>;
begin
  if FFilling or (TherapistBox.SelectedIndex < 0) or (BookDayBox.SelectedIndex < 0) or (LengthBox.SelectedIndex < 0) then
    Exit;
  T := TherapistBox.SelectedIndex;
  Day := FWeek[BookDayBox.SelectedIndex];
  Len := Lengths[LengthBox.SelectedIndex];
  Visits := Clinic.VisitsOf(Day, T);
  Earliest := FirstHour * 60;
  if Day = Date then
    Earliest := Max(Earliest, (Clinic.NowMinutes div 15 + 1) * 15);
  FFree := [];
  TimeBox.Items.Clear;
  Start := Earliest;
  while Start + Len <= LastMinute do
  begin
    Busy := (Start < 13 * 60 + 15) and (Start + Len > 12 * 60 + 15);
    for Visit in Visits do
      if not Visit.IsCancelled and (Start < Visit.Start + Visit.Length) and (Visit.Start < Start + Len) then
        Busy := True;
    if not Busy then
    begin
      FFree := FFree + [Start];
      TimeBox.Items.Add(ClockText(Start));
    end;
    Inc(Start, 15);
  end;
  if Length(FFree) > 0 then
    TimeBox.SelectedIndex := 0;
  if Day < Date then
    BookHint.Text := 'That day is over, pick another one.'
  else if Length(FFree) = 0 then
    BookHint.Text := Format('%s has no free time that day.', [Clinic.Therapists[T].Name])
  else
    BookHint.Text := Format('%s is free at %d times that day.', [Clinic.Therapists[T].Name, Length(FFree)]);
  BookButton.IsEnabled := (Length(FFree) > 0) and (Day >= Date);
end;

procedure TSchedulePage.BookChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  FillFreeTimes;
end;

procedure TSchedulePage.BookClick(Sender: TObject);
var
  Patient: TPatient;
  Visit: TVisit;
  DayIndex: Integer;
begin
  if (PatientBox.SelectedIndex < 0) or (TimeBox.SelectedIndex < 0) then
  begin
    MessageDlg('Choose a patient and a free time first.', mtInformation, [mbOK]);
    Exit;
  end;
  Patient := Clinic.FindPatient(PatientBox.SelectedItem.AsString);
  if Patient = nil then
    Exit;
  DayIndex := BookDayBox.SelectedIndex;
  Visit := Clinic.Book(Patient, FWeek[DayIndex], FFree[TimeBox.SelectedIndex], Lengths[LengthBox.SelectedIndex],
    TherapistBox.SelectedIndex, KindBox.SelectedItem.AsString, RoomBox.SelectedItem.AsString);
  BookPanel.Visibility := TWinUIVisibility.Collapsed;
  ShowWeek(FWeek[DayIndex]);
  ShowDay(DayIndex, False);
  DayScroller.ScrollToVerticalOffset(Max(0, (Visit.Start - FirstHour * 60) * HourHeight / 60 - HourHeight));
  ShowMessageFmt('%s is booked with %s on %s at %s.', [Patient.Name, Visit.TherapistName,
    FormatDateTime('dddd', Visit.Day, EN), Visit.TimeText]);
end;

procedure TSchedulePage.CancelBookClick(Sender: TObject);
begin
  BookPanel.Visibility := TWinUIVisibility.Collapsed;
end;

end.
