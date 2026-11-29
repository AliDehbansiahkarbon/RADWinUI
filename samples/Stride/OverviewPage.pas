unit OverviewPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  RADWinUI.Dialogs,
  ClinicData,
  OverviewPage.Xaml;

type
  TOverviewPage = class(TOverviewPageBase)   // generated from OverviewPage.xaml
  private
    FNext: TWinUIBindableList<TVisit>;
    FTeam: TWinUIBindableList<TTherapist>;
    procedure Fill;
    procedure FillChart;
    procedure FillNext;
    procedure DrawRing(AShare: Double);
    procedure Animate;
    procedure ClinicChanged(Sender: TObject);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure NewVisitClick(Sender: TObject);
    procedure ReviewClick(Sender: TObject);
    procedure ScheduleClick(Sender: TObject);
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
  ChartHeight = 136;
  RingSize = 176;
  RingThickness = 16;

function Point(AX, AY: Double): TWinUIPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

constructor TOverviewPage.Create;
var
  Therapist: TTherapist;
begin
  inherited;
  ApplyLook(Resources);
  FNext := TWinUIBindableList<TVisit>.Create(False);
  FTeam := TWinUIBindableList<TTherapist>.Create(False);
  for Therapist in Clinic.Therapists do
    FTeam.Add(Therapist);
  NextList.ItemsSource := FNext;
  TeamList.ItemsSource := FTeam;
  Clinic.Listen(ClinicChanged);
end;

destructor TOverviewPage.Destroy;
begin
  Clinic.Unlisten(ClinicChanged);
  inherited;
  FNext.Free;
  FTeam.Free;
end;

procedure TOverviewPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  Fill;
  Animate;
end;

procedure TOverviewPage.ClinicChanged(Sender: TObject);
begin
  Fill;
end;

procedure TOverviewPage.Fill;
var
  Revenue, Before: Currency;
  Today, Done, Here, I, Reached, Total: Integer;
  Visit: TVisit;
begin
  case Clinic.NowMinutes div 60 of
    0..11: GreetingText.Text := 'Good morning, Sara';
    12..17: GreetingText.Text := 'Good afternoon, Sara';
  else
    GreetingText.Text := 'Good evening, Sara';
  end;
  Today := Clinic.SessionsOn(Date);
  DateText.Text := Format('%s  -  %d sessions, %d therapists on duty',
    [FormatDateTime('dddd, mmmm d', Date, EN), Today, Length(Clinic.Therapists)]);
  MonthText.Text := FormatDateTime('mmm yyyy', Date, EN);

  // This month so far against the same days of last month
  Revenue := Clinic.RevenueOf(Date);
  Before := 0;
  for I := 0 to Clinic.Invoices.Count - 1 do
    if (Clinic.Invoices[I].Date >= StartOfTheMonth(IncMonth(Date, -1))) and
      (Clinic.Invoices[I].Date <= IncMonth(Date, -1)) then
      Before := Before + Clinic.Invoices[I].Amount;
  RevenueValue.Text := Money(Revenue);
  if Before > 0 then
    RevenueDelta.Text := PercentChange((Revenue - Before) / Before * 100)
  else
    RevenueDelta.Text := 'New';

  Done := 0;
  Here := 0;
  for Visit in Clinic.VisitsOn(Date) do
    case Visit.Status of
      TVisitStatus.Done: Inc(Done);
      TVisitStatus.CheckedIn, TVisitStatus.InSession: Inc(Here);
    end;
  SessionsValue.Text := IntToStr(Today);
  HereText.Text := Format('%d here now', [Here]);
  DoneText.Text := Format('%d of %d', [Done, Today]);
  DoneBar.Value := 100 * Done / Max(1, Today);

  PatientsValue.Text := IntToStr(Clinic.CountPatients(TPatientStatus.Active));
  WaitingText.Text := Format('%d waiting', [Clinic.CountPatients(TPatientStatus.Waiting)]);
  AuthValue.Text := IntToStr(Clinic.ExpiringCount);
  AuthLabel.Text := Format('To renew before %s', [FormatDateTime('mmm d', EncodeDate(YearOf(Date), 12, 31), EN)]);

  Reached := Clinic.GoalsReached;
  Total := Max(1, Clinic.GoalsTotal);
  GoalsPercent.Text := Format('%d%%', [Round(100 * Reached / Total)]);
  GoalsText.Text := Format('%d of %d plans', [Reached, Total]);
  ReachedCount.Text := IntToStr(Reached);
  WorkingCount.Text := IntToStr(Total - Reached);
  DrawRing(Reached / Total);

  FillChart;
  FillNext;
  for I := 0 to FTeam.Count - 1 do
    FTeam.ItemChanged(FTeam[I]);
end;

// The last twelve working days, today last and white hot
procedure TOverviewPage.FillChart;
var
  Bars: TArray<TWinUIBorder>;
  Values, Days: TArray<TWinUITextBlock>;
  Dates: TArray<TDate>;
  Counts: TArray<Integer>;
  Day: TDate;
  I, Top, Total: Integer;
begin
  Bars := [Bar0, Bar1, Bar2, Bar3, Bar4, Bar5, Bar6, Bar7, Bar8, Bar9, Bar10, Bar11];
  Values := [Val0, Val1, Val2, Val3, Val4, Val5, Val6, Val7, Val8, Val9, Val10, Val11];
  Days := [Day0, Day1, Day2, Day3, Day4, Day5, Day6, Day7, Day8, Day9, Day10, Day11];
  SetLength(Dates, 12);
  SetLength(Counts, 12);
  Day := Date;
  if DayOfTheWeek(Day) = DaySunday then
    Day := Day - 1;
  for I := 11 downto 0 do
  begin
    Dates[I] := Day;
    Day := Day - 1;
    if DayOfTheWeek(Day) = DaySunday then
      Day := Day - 1;
  end;
  Top := 1;
  Total := 0;
  for I := 0 to 11 do
  begin
    Counts[I] := Clinic.SessionsOn(Dates[I]);
    Inc(Total, Counts[I]);
    Top := Max(Top, Counts[I]);
  end;
  for I := 0 to 11 do
  begin
    Bars[I].Height := Max(10, ChartHeight * Counts[I] / Top);
    Values[I].Text := IntToStr(Counts[I]);
    if Dates[I] = Date then
      Days[I].Text := 'Today'
    else
      Days[I].Text := FormatDateTime('ddd d', Dates[I], EN);
  end;
  ChartHint.Text := Format('Last 12 working days, %d sessions', [Total]);
  PeakText.Text := Format('Busiest day: %d sessions', [Top]);
end;

procedure TOverviewPage.FillNext;
var
  Visit: TVisit;
begin
  FNext.Clear;
  for Visit in Clinic.VisitsOn(Date) do
    if (Visit.Status in [TVisitStatus.Confirmed, TVisitStatus.CheckedIn, TVisitStatus.InSession]) and (FNext.Count < 4) then
      FNext.Add(Visit);
  if FNext.Count = 0 then
    NoneText.Visibility := TWinUIVisibility.Visible
  else
    NoneText.Visibility := TWinUIVisibility.Collapsed;
end;

// A ring of points: the track all round, the arc from twelve o'clock clockwise
procedure TOverviewPage.DrawRing(AShare: Double);
var
  Track, Arc: IVector_Point;
  C, R, Angle: Double;
  I, Steps: Integer;
begin
  C := RingSize / 2;
  R := (RingSize - RingThickness) / 2;
  Track := RingTrack.Points;
  Track.Clear;
  for I := 0 to 96 do
  begin
    Angle := 2 * Pi * I / 96;
    Track.Append(Point(C + R * Sin(Angle), C - R * Cos(Angle)));
  end;
  Arc := RingArc.Points;
  Arc.Clear;
  Steps := Max(2, Round(96 * EnsureRange(AShare, 0, 1)));
  for I := 0 to Steps do
  begin
    Angle := 2 * Pi * EnsureRange(AShare, 0, 1) * I / Steps;
    Arc.Append(Point(C + R * Sin(Angle), C - R * Cos(Angle)));
  end;
end;

procedure TOverviewPage.Animate;
var
  Parts, Bars: TArray<TWinUIObject>;
  I: Integer;
begin
  if not Motion then
    Exit;
  Parts := [Header, RevenueCard, SessionsCard, PatientsCard, AuthCard, ChartCard, GoalsCard, NextCard, TeamCard];
  for I := 0 to High(Parts) do
    TWinUIMotion.Enter(Parts[I], 30 + I * 55, 480, 22);
  Bars := [Bar0, Bar1, Bar2, Bar3, Bar4, Bar5, Bar6, Bar7, Bar8, Bar9, Bar10, Bar11];
  for I := 0 to High(Bars) do
    TWinUIMotion.Grow(Bars[I], True, 380 + I * 55, 620);
  TWinUIMotion.Sweep(Ring, -120, 420, 900);
end;

procedure TOverviewPage.NewVisitClick(Sender: TObject);
begin
  StrideWindow.ShowPage(1, 'new');
end;

procedure TOverviewPage.ReviewClick(Sender: TObject);
begin
  StrideWindow.ShowPage(3);
end;

procedure TOverviewPage.ScheduleClick(Sender: TObject);
begin
  StrideWindow.ShowPage(1);
end;

end.
