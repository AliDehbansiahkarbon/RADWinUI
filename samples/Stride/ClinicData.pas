unit ClinicData;

{
  Stride's clinic in memory: the therapists, the patients, the appointments of
  a few weeks, insurance authorizations, invoices and the exercise library.
  Everything is dated from today, so the app always shows a believable week.
  While the app runs, a timer checks the next patients in, and every page that
  listens shows it.
}

interface

uses
  System.SysUtils,
  System.Classes,
  RADWinUI.Forms,
  RADWinUI.Binding;

type
  TPatientStatus = (Active, Waiting, Discharged);
  TVisitStatus = (Confirmed, CheckedIn, InSession, Done, Cancelled);
  TAuthState = (Open, Expiring, Sent, Renewed);
  TInvoiceStatus = (Paid, Pending, Overdue);

  {$M+}
  TTherapist = class
  private
    FName: string;
    FInitials: string;
    FRole: string;
    FSessionsToday: Integer;
    function GetLoadText: string;
  public
    constructor Create(const AName, AInitials, ARole: string);
    property SessionsToday: Integer read FSessionsToday write FSessionsToday;
  published
    property Name: string read FName;
    property Initials: string read FInitials;
    property Role: string read FRole;
    property LoadText: string read GetLoadText;
  end;

  TPatient = class
  private
    FId: Integer;
    FName: string;
    FAge: Integer;
    FCondition: string;
    FArea: string;
    FTherapist: Integer;
    FInsurer: string;
    FGoal: string;
    FPhone: string;
    FStatus: TPatientStatus;
    FSessionsDone: Integer;
    FSessionsPlanned: Integer;
    FPainHistory: TArray<Integer>;
    FMobility: Integer;
    FMobilityName: string;
    FSince: TDate;
    FNextVisit: string;
    function GetInitials: string;
    function GetStatusText: string;
    function GetSessionsText: string;
    function GetProgress: Double;
    function GetPain: Integer;
    function GetPainText: string;
    function GetTherapistName: string;
    function GetDetail: string;
    function GetIsActive: Boolean;
    function GetIsWaiting: Boolean;
    function GetIsDischarged: Boolean;
    function GetPhase: Integer;
    function GetAgeText: string;
  public
    /// <summary>The text a search box takes when the patient is chosen.</summary>
    function ToString: string; override;
    property Id: Integer read FId;
    property Status: TPatientStatus read FStatus write FStatus;
    property Therapist: Integer read FTherapist;
    property SessionsDone: Integer read FSessionsDone write FSessionsDone;
    property SessionsPlanned: Integer read FSessionsPlanned;
    property PainHistory: TArray<Integer> read FPainHistory;
    property Mobility: Integer read FMobility;
    property MobilityName: string read FMobilityName;
    property Since: TDate read FSince;
    /// <summary>0 protect, 1 mobilise, 2 strengthen, 3 return to activity.</summary>
    property Phase: Integer read GetPhase;
    property NextVisitText: string read FNextVisit write FNextVisit;
  published
    property Name: string read FName;
    property Initials: string read GetInitials;
    property Age: Integer read FAge;
    property AgeText: string read GetAgeText;
    property Condition: string read FCondition;
    property Area: string read FArea;
    property TherapistName: string read GetTherapistName;
    property Insurer: string read FInsurer;
    property Goal: string read FGoal;
    property Phone: string read FPhone;
    property StatusText: string read GetStatusText;
    property SessionsText: string read GetSessionsText;
    property Progress: Double read GetProgress;
    property Pain: Integer read GetPain;
    property PainText: string read GetPainText;
    property Detail: string read GetDetail;
    property NextVisit: string read FNextVisit;
    property IsActive: Boolean read GetIsActive;
    property IsWaiting: Boolean read GetIsWaiting;
    property IsDischarged: Boolean read GetIsDischarged;
  end;

  TVisit = class
  private
    FDay: TDate;
    FStart: Integer;
    FLength: Integer;
    FPatient: TPatient;
    FTherapist: Integer;
    FRoom: string;
    FKind: string;
    FStatus: TVisitStatus;
    FGap: Double;
    FBlockHeight: Double;
    function GetTimeText: string;
    function GetRangeText: string;
    function GetPatientName: string;
    function GetInitials: string;
    function GetTherapistName: string;
    function GetStatusText: string;
    function GetPlace: string;
    function GetIsDone: Boolean;
    function GetIsHere: Boolean;
    function GetIsCheckedIn: Boolean;
    function GetIsLong: Boolean;
    function GetIsInSession: Boolean;
    function GetIsConfirmed: Boolean;
    function GetIsCancelled: Boolean;
    function GetCardOpacity: Double;
  public
    property Day: TDate read FDay;
    /// <summary>Minutes after midnight.</summary>
    property Start: Integer read FStart;
    property Length: Integer read FLength;
    property Patient: TPatient read FPatient;
    property Therapist: Integer read FTherapist;
    property Status: TVisitStatus read FStatus write FStatus;
    /// <summary>Set by the Schedule page: the free space above the card and its height, in pixels.</summary>
    property GapValue: Double read FGap write FGap;
    property HeightValue: Double read FBlockHeight write FBlockHeight;
  published
    property TimeText: string read GetTimeText;
    property RangeText: string read GetRangeText;
    property PatientName: string read GetPatientName;
    property Initials: string read GetInitials;
    property TherapistName: string read GetTherapistName;
    property Kind: string read FKind;
    property Room: string read FRoom;
    property Place: string read GetPlace;
    property StatusText: string read GetStatusText;
    property IsDone: Boolean read GetIsDone;
    property IsHere: Boolean read GetIsHere;
    property IsCheckedIn: Boolean read GetIsCheckedIn;
    /// <summary>Long enough for a third line on its card in the schedule.</summary>
    property IsLong: Boolean read GetIsLong;
    property IsInSession: Boolean read GetIsInSession;
    property IsConfirmed: Boolean read GetIsConfirmed;
    property IsCancelled: Boolean read GetIsCancelled;
    property CardOpacity: Double read GetCardOpacity;
    property Gap: Double read FGap;
    property BlockHeight: Double read FBlockHeight;
  end;

  TAuthorization = class
  private
    FCode: string;
    FPatient: TPatient;
    FUsed: Integer;
    FAuthorized: Integer;
    FExpires: TDate;
    FState: TAuthState;
    function GetInsurer: string;
    function GetPatientName: string;
    function GetInitials: string;
    function GetUsageText: string;
    function GetUsage: Double;
    function GetExpiresText: string;
    function GetDaysText: string;
    function GetStateText: string;
    function GetIsUrgent: Boolean;
    function GetIsSent: Boolean;
    function GetIsRenewed: Boolean;
    function GetIsOpen: Boolean;
    function GetCanRenew: Boolean;
  public
    property Patient: TPatient read FPatient;
    property Expires: TDate read FExpires;
    property State: TAuthState read FState write FState;
    property Used: Integer read FUsed;
    property Authorized: Integer read FAuthorized;
  published
    property Code: string read FCode;
    property Insurer: string read GetInsurer;
    property PatientName: string read GetPatientName;
    property Initials: string read GetInitials;
    property UsageText: string read GetUsageText;
    property Usage: Double read GetUsage;
    property ExpiresText: string read GetExpiresText;
    property DaysText: string read GetDaysText;
    property StateText: string read GetStateText;
    property IsUrgent: Boolean read GetIsUrgent;
    property IsOpen: Boolean read GetIsOpen;
    property IsSent: Boolean read GetIsSent;
    property IsRenewed: Boolean read GetIsRenewed;
    property CanRenew: Boolean read GetCanRenew;
  end;

  TInvoice = class
  private
    FNumber: Integer;
    FPatient: TPatient;
    FPayer: string;
    FDate: TDate;
    FAmount: Currency;
    FStatus: TInvoiceStatus;
    FWhat: string;
    function GetNumberText: string;
    function GetPatientName: string;
    function GetDateText: string;
    function GetAmountText: string;
    function GetStatusText: string;
    function GetIsPaid: Boolean;
    function GetIsPending: Boolean;
    function GetIsOverdue: Boolean;
  public
    property Date: TDate read FDate;
    property Amount: Currency read FAmount;
    property Status: TInvoiceStatus read FStatus write FStatus;
  published
    property NumberText: string read GetNumberText;
    property PatientName: string read GetPatientName;
    property Payer: string read FPayer;
    property What: string read FWhat;
    property DateText: string read GetDateText;
    property AmountText: string read GetAmountText;
    property StatusText: string read GetStatusText;
    property IsPaid: Boolean read GetIsPaid;
    property IsPending: Boolean read GetIsPending;
    property IsOverdue: Boolean read GetIsOverdue;
  end;

  TExercise = class
  private
    FName: string;
    FArea: string;
    FGlyph: string;
    FDose: string;
    FLevel: Integer;
    FDescription: string;
    FAssigned: Integer;
    function GetLevelText: string;
    function GetAssignedText: string;
  public
    property Level: Integer read FLevel;
    property Assigned: Integer read FAssigned write FAssigned;
  published
    property Name: string read FName;
    property Area: string read FArea;
    property Glyph: string read FGlyph;
    property Dose: string read FDose;
    property LevelText: string read GetLevelText;
    property Description: string read FDescription;
    property AssignedText: string read GetAssignedText;
  end;

  /// <summary>One row of a small list: a name, a value and a share of 100 for a bar.</summary>
  TShareRow = class
  private
    FName: string;
    FValueText: string;
    FShare: Double;
    FHint: string;
  public
    constructor Create(const AName, AValueText: string; AShare: Double; const AHint: string = '');
  published
    property Name: string read FName;
    property ValueText: string read FValueText;
    property Share: Double read FShare;
    property Hint: string read FHint;
  end;
  {$M-}

  TClinic = class
  private
    FTherapists: TArray<TTherapist>;
    FPatients: TWinUIBindableList<TPatient>;
    FVisits: TArray<TVisit>;
    FAuthorizations: TWinUIBindableList<TAuthorization>;
    FInvoices: TWinUIBindableList<TInvoice>;
    FExercises: TWinUIBindableList<TExercise>;
    FListeners: TArray<TNotifyEvent>;
    FTimer: TWinUITimer;
    FNow: Integer;
    FLastCheckIn: TVisit;
    FSeed: Cardinal;
    function Rnd(ACount: Integer): Integer;
    procedure AddTherapists;
    procedure AddPatients;
    procedure AddVisits;
    procedure AddAuthorizations;
    procedure AddInvoices;
    procedure AddExercises;
    procedure UpdateToday;
    procedure Tick(Sender: TObject);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Listen(AEvent: TNotifyEvent);
    procedure Unlisten(AEvent: TNotifyEvent);
    procedure Changed;
    /// <summary>Starts or stops the live check-ins.</summary>
    procedure SetLive(AValue: Boolean);
    /// <summary>The visits of ADay, by start time.</summary>
    function VisitsOn(ADay: TDate): TArray<TVisit>;
    /// <summary>The visits of ADay with one therapist, by start time.</summary>
    function VisitsOf(ADay: TDate; ATherapist: Integer): TArray<TVisit>;
    function SessionsOn(ADay: TDate): Integer;
    /// <summary>The invoiced amount of the month that contains ADay.</summary>
    function RevenueOf(ADay: TDate): Currency;
    function CountPatients(AStatus: TPatientStatus): Integer;
    /// <summary>Authorizations that end before 31 December and are not renewed.</summary>
    function ExpiringCount: Integer;
    function GoalsReached: Integer;
    function GoalsTotal: Integer;
    /// <summary>Marks an authorization as sent for renewal, or as renewed when it was sent.</summary>
    procedure Renew(AAuthorization: TAuthorization);
    /// <summary>Adds a visit, for the Schedule page's New appointment.</summary>
    function Book(APatient: TPatient; ADay: TDate; AStart, ALength, ATherapist: Integer; const AKind, ARoom: string): TVisit;
    function FindPatient(const AName: string): TPatient;
    property Therapists: TArray<TTherapist> read FTherapists;
    property Patients: TWinUIBindableList<TPatient> read FPatients;
    property Authorizations: TWinUIBindableList<TAuthorization> read FAuthorizations;
    property Invoices: TWinUIBindableList<TInvoice> read FInvoices;
    property Exercises: TWinUIBindableList<TExercise> read FExercises;
    /// <summary>The clinic's clock in minutes after midnight: real time in opening hours, 10:40 otherwise.</summary>
    property NowMinutes: Integer read FNow;
    /// <summary>The visit the last check-in was for, nil before the first one.</summary>
    property LastCheckIn: TVisit read FLastCheckIn;
  end;

const
  Insurers: array[0..3] of string = ('Northwind Health', 'Contoso Care', 'Fabrikam Mutual', 'Self-pay');
  Rooms: array[0..4] of string = ('Room 1', 'Room 2', 'Room 3', 'Gym', 'Hydro pool');
  PhaseNames: array[0..3] of string = ('Protect', 'Mobilise', 'Strengthen', 'Return to activity');

var
  Clinic: TClinic;
  /// <summary>English names and formats, whatever the language of Windows.</summary>
  EN: TFormatSettings;

function Money(AValue: Currency): string;
function ClockText(AMinutes: Integer): string;
/// <summary>The working days (Monday to Saturday) of the week that contains ADay, or of next week on a Sunday.</summary>
function WorkWeek(ADay: TDate): TArray<TDate>;
function MakeInitials(const AName: string): string;
/// <summary>A change in percent with its sign, such as +12% or -3%.</summary>
function PercentChange(AValue: Double): string;

implementation

uses
  System.Math,
  System.DateUtils,
  System.Generics.Collections;

function Money(AValue: Currency): string;
begin
  Result := FormatFloat('$#,##0', AValue, EN);
end;

function PercentChange(AValue: Double): string;
begin
  Result := Format('%.0f%%', [Abs(AValue)]);
  if Round(AValue) > 0 then
    Result := '+' + Result
  else if Round(AValue) < 0 then
    Result := '-' + Result;
end;

function ClockText(AMinutes: Integer): string;
begin
  Result := Format('%.2d:%.2d', [AMinutes div 60, AMinutes mod 60]);
end;

function WorkWeek(ADay: TDate): TArray<TDate>;
var
  Monday: TDate;
  I: Integer;
begin
  if DayOfTheWeek(ADay) = DaySunday then
    ADay := ADay + 1;
  Monday := ADay - (DayOfTheWeek(ADay) - 1);
  SetLength(Result, 6);
  for I := 0 to 5 do
    Result[I] := Monday + I;
end;

function MakeInitials(const AName: string): string;
var
  Parts: TArray<string>;
  First: Integer;
begin
  Parts := AName.Replace('Dr. ', '').Split([' ']);
  Result := '';
  if System.Length(Parts) = 0 then
    Exit;
  First := 0;
  Result := Copy(Parts[First], 1, 1);
  if System.Length(Parts) > 1 then
    Result := Result + Copy(Parts[High(Parts)], 1, 1);
  Result := UpperCase(Result);
end;

{ TTherapist }

constructor TTherapist.Create(const AName, AInitials, ARole: string);
begin
  inherited Create;
  FName := AName;
  FInitials := AInitials;
  FRole := ARole;
end;

function TTherapist.GetLoadText: string;
begin
  if FSessionsToday = 1 then
    Result := '1 session today'
  else
    Result := Format('%d sessions today', [FSessionsToday]);
end;

{ TPatient }

function TPatient.ToString: string;
begin
  Result := FName;
end;

function TPatient.GetInitials: string;
begin
  Result := MakeInitials(FName);
end;

function TPatient.GetStatusText: string;
const
  Texts: array[TPatientStatus] of string = ('Active', 'Waiting list', 'Discharged');
begin
  Result := Texts[FStatus];
end;

function TPatient.GetSessionsText: string;
begin
  Result := Format('%d of %d sessions', [FSessionsDone, FSessionsPlanned]);
end;

function TPatient.GetProgress: Double;
begin
  if FSessionsPlanned = 0 then
    Result := 0
  else
    Result := Min(100, 100 * FSessionsDone / FSessionsPlanned);
end;

function TPatient.GetPain: Integer;
begin
  if System.Length(FPainHistory) = 0 then
    Result := 0
  else
    Result := FPainHistory[High(FPainHistory)];
end;

function TPatient.GetPainText: string;
begin
  Result := Format('Pain %d/10', [GetPain]);
end;

function TPatient.GetTherapistName: string;
begin
  Result := Clinic.Therapists[FTherapist].Name;
end;

function TPatient.GetDetail: string;
begin
  Result := Format('%s  -  %s', [FCondition, GetTherapistName]);
end;

function TPatient.GetIsActive: Boolean;
begin
  Result := FStatus = TPatientStatus.Active;
end;

function TPatient.GetIsWaiting: Boolean;
begin
  Result := FStatus = TPatientStatus.Waiting;
end;

function TPatient.GetIsDischarged: Boolean;
begin
  Result := FStatus = TPatientStatus.Discharged;
end;

function TPatient.GetPhase: Integer;
begin
  if FStatus = TPatientStatus.Discharged then
    Result := 4
  else
    Result := Min(3, Trunc(GetProgress / 25));
end;

function TPatient.GetAgeText: string;
begin
  Result := Format('%d years', [FAge]);
end;

{ TVisit }

function TVisit.GetTimeText: string;
begin
  Result := ClockText(FStart);
end;

function TVisit.GetRangeText: string;
begin
  Result := ClockText(FStart) + ' - ' + ClockText(FStart + FLength);
end;

function TVisit.GetPatientName: string;
begin
  Result := FPatient.Name;
end;

function TVisit.GetInitials: string;
begin
  Result := FPatient.Initials;
end;

function TVisit.GetTherapistName: string;
begin
  Result := Clinic.Therapists[FTherapist].Name;
end;

function TVisit.GetStatusText: string;
const
  Texts: array[TVisitStatus] of string = ('Confirmed', 'Checked in', 'In session', 'Done', 'Cancelled');
begin
  Result := Texts[FStatus];
end;

function TVisit.GetPlace: string;
begin
  Result := Format('%s  -  %s', [FKind, FRoom]);
end;

function TVisit.GetIsDone: Boolean;
begin
  Result := FStatus = TVisitStatus.Done;
end;

function TVisit.GetIsHere: Boolean;
begin
  Result := FStatus in [TVisitStatus.CheckedIn, TVisitStatus.InSession];
end;

function TVisit.GetIsLong: Boolean;
begin
  Result := FLength >= 45;
end;

function TVisit.GetIsCheckedIn: Boolean;
begin
  Result := FStatus = TVisitStatus.CheckedIn;
end;

function TVisit.GetIsInSession: Boolean;
begin
  Result := FStatus = TVisitStatus.InSession;
end;

function TVisit.GetIsConfirmed: Boolean;
begin
  Result := FStatus = TVisitStatus.Confirmed;
end;

function TVisit.GetIsCancelled: Boolean;
begin
  Result := FStatus = TVisitStatus.Cancelled;
end;

function TVisit.GetCardOpacity: Double;
begin
  case FStatus of
    TVisitStatus.Done: Result := 0.72;
    TVisitStatus.Cancelled: Result := 0.4;
  else
    Result := 1;
  end;
end;

{ TAuthorization }

function TAuthorization.GetInsurer: string;
begin
  Result := FPatient.Insurer;
end;

function TAuthorization.GetPatientName: string;
begin
  Result := FPatient.Name;
end;

function TAuthorization.GetInitials: string;
begin
  Result := FPatient.Initials;
end;

function TAuthorization.GetUsageText: string;
begin
  Result := Format('%d / %d sessions', [FUsed, FAuthorized]);
end;

function TAuthorization.GetUsage: Double;
begin
  Result := 100 * FUsed / Max(1, FAuthorized);
end;

function TAuthorization.GetExpiresText: string;
begin
  Result := FormatDateTime('mmm d', FExpires, EN);
end;

function TAuthorization.GetDaysText: string;
var
  Days: Integer;
begin
  Days := Trunc(FExpires) - Trunc(Date);
  if FState = TAuthState.Renewed then
    Result := 'Renewed until ' + FormatDateTime('mmm d', FExpires, EN)
  else if Days < 0 then
    Result := Format('Ended %d days ago', [-Days])
  else if Days = 0 then
    Result := 'Ends today'
  else if Days = 1 then
    Result := 'Ends tomorrow'
  else
    Result := Format('Ends in %d days', [Days]);
end;

function TAuthorization.GetStateText: string;
const
  Texts: array[TAuthState] of string = ('Active', 'Expiring', 'Renewal sent', 'Renewed');
begin
  Result := Texts[FState];
end;

function TAuthorization.GetIsUrgent: Boolean;
begin
  Result := FState = TAuthState.Expiring;
end;

function TAuthorization.GetIsOpen: Boolean;
begin
  Result := FState = TAuthState.Open;
end;

function TAuthorization.GetIsSent: Boolean;
begin
  Result := FState = TAuthState.Sent;
end;

function TAuthorization.GetIsRenewed: Boolean;
begin
  Result := FState = TAuthState.Renewed;
end;

function TAuthorization.GetCanRenew: Boolean;
begin
  Result := FState in [TAuthState.Expiring, TAuthState.Open];
end;

{ TInvoice }

function TInvoice.GetNumberText: string;
begin
  Result := Format('INV-%d', [FNumber]);
end;

function TInvoice.GetPatientName: string;
begin
  Result := FPatient.Name;
end;

function TInvoice.GetDateText: string;
begin
  Result := FormatDateTime('mmm d, yyyy', FDate, EN);
end;

function TInvoice.GetAmountText: string;
begin
  Result := Money(FAmount);
end;

function TInvoice.GetStatusText: string;
const
  Texts: array[TInvoiceStatus] of string = ('Paid', 'Pending', 'Overdue');
begin
  Result := Texts[FStatus];
end;

function TInvoice.GetIsPaid: Boolean;
begin
  Result := FStatus = TInvoiceStatus.Paid;
end;

function TInvoice.GetIsPending: Boolean;
begin
  Result := FStatus = TInvoiceStatus.Pending;
end;

function TInvoice.GetIsOverdue: Boolean;
begin
  Result := FStatus = TInvoiceStatus.Overdue;
end;

{ TExercise }

function TExercise.GetLevelText: string;
const
  Texts: array[1..3] of string = ('Easy', 'Moderate', 'Hard');
begin
  Result := Texts[EnsureRange(FLevel, 1, 3)];
end;

function TExercise.GetAssignedText: string;
begin
  if FAssigned = 1 then
    Result := '1 patient'
  else
    Result := Format('%d patients', [FAssigned]);
end;

{ TShareRow }

constructor TShareRow.Create(const AName, AValueText: string; AShare: Double; const AHint: string);
begin
  inherited Create;
  FName := AName;
  FValueText := AValueText;
  FShare := AShare;
  FHint := AHint;
end;

{ TClinic }

constructor TClinic.Create;
var
  Minutes: Integer;
begin
  inherited;
  FSeed := 20261208;
  // Real time in opening hours, a busy late morning otherwise, so the day always has a past and a future
  Minutes := HourOf(Now) * 60 + MinuteOf(Now);
  if (DayOfTheWeek(Date) <> DaySunday) and (Minutes >= 8 * 60 + 30) and (Minutes <= 16 * 60 + 30) then
    FNow := Minutes
  else
    FNow := 10 * 60 + 40;
  FPatients := TWinUIBindableList<TPatient>.Create;
  FAuthorizations := TWinUIBindableList<TAuthorization>.Create;
  FInvoices := TWinUIBindableList<TInvoice>.Create;
  FExercises := TWinUIBindableList<TExercise>.Create;
  AddTherapists;
  AddPatients;
  AddVisits;
  AddAuthorizations;
  AddInvoices;
  AddExercises;
  UpdateToday;
  FTimer := TWinUITimer.Create;
  FTimer.Interval := 9000;
  FTimer.OnTimer := Tick;
end;

destructor TClinic.Destroy;
var
  Visit: TVisit;
  Therapist: TTherapist;
begin
  FTimer.Free;
  for Visit in FVisits do
    Visit.Free;
  for Therapist in FTherapists do
    Therapist.Free;
  FExercises.Free;
  FInvoices.Free;
  FAuthorizations.Free;
  FPatients.Free;
  inherited;
end;

// A small generator of its own: the same clinic on every start, whatever else uses Random
function TClinic.Rnd(ACount: Integer): Integer;
begin
  FSeed := FSeed * 1103515245 + 12345;
  Result := Integer((FSeed shr 8) mod Cardinal(Max(1, ACount)));
end;

procedure TClinic.AddTherapists;
begin
  FTherapists := [
    TTherapist.Create('Dr. Sara Lindqvist', 'SL', 'Clinic lead, orthopaedics'),
    TTherapist.Create('Marco Bianchi', 'MB', 'Sports rehabilitation'),
    TTherapist.Create('Aisha Rahman', 'AR', 'Neurological rehab'),
    TTherapist.Create('Jonas Weber', 'JW', 'Manual therapy, spine')];
end;

procedure TClinic.AddPatients;

  procedure Add(const AName: string; AAge: Integer; const ACondition, AArea: string; ATherapist, AInsurer: Integer;
    AStatus: TPatientStatus; ADone, APlanned, AStartPain: Integer; const AMobilityName: string; AMobility: Integer;
    const AGoal: string);
  var
    P: TPatient;
    I, Pain, Count: Integer;
  begin
    P := TPatient.Create;
    P.FId := FPatients.Count + 1;
    P.FName := AName;
    P.FAge := AAge;
    P.FCondition := ACondition;
    P.FArea := AArea;
    P.FTherapist := ATherapist;
    P.FInsurer := Insurers[AInsurer];
    P.FStatus := AStatus;
    P.FSessionsDone := ADone;
    P.FSessionsPlanned := APlanned;
    P.FMobilityName := AMobilityName;
    P.FMobility := AMobility;
    P.FGoal := AGoal;
    P.FPhone := Format('+46 70 %.3d %.2d %.2d', [100 + Rnd(899), 10 + Rnd(89), 10 + Rnd(89)]);
    P.FSince := Date - 7 * Max(1, ADone) div 2 - Rnd(5);
    // The pain score falls from the first visit on, with the ups and downs of a real recovery
    // One score per session so far, the last twelve at most
    Count := Max(2, Min(ADone, 12));
    SetLength(P.FPainHistory, Count);
    for I := 0 to Count - 1 do
    begin
      Pain := Round(AStartPain - (AStartPain - 1.5) * (I / Max(1, Count - 1)) * (ADone / Max(1, APlanned)) * 1.2);
      if (I > 0) and (I < Count - 1) then
        Pain := Pain + Rnd(3) - 1;
      P.FPainHistory[I] := EnsureRange(Pain, 0, 10);
    end;
    FPatients.Add(P);
  end;

begin
  Add('Emma Larsen', 34, 'ACL reconstruction, left knee', 'Knee', 1, 0, TPatientStatus.Active, 9, 16, 7, 'Knee flexion', 118,
    'Run 5 km without pain by March');
  Add('Noah Fischer', 52, 'Chronic low back pain', 'Spine', 3, 1, TPatientStatus.Active, 6, 10, 6, 'Forward bend', 62,
    'Garden and lift the grandchildren');
  Add('Sofia Rossi', 27, 'Ankle sprain, grade II', 'Ankle', 1, 2, TPatientStatus.Active, 5, 8, 6, 'Dorsiflexion', 14,
    'Back to volleyball training');
  Add('Liam O''Connor', 45, 'Rotator cuff tendinopathy', 'Shoulder', 0, 0, TPatientStatus.Active, 7, 12, 7, 'Shoulder abduction', 150,
    'Swim freestyle again');
  Add('Mia Johansson', 61, 'Total hip replacement', 'Hip', 0, 1, TPatientStatus.Active, 11, 14, 8, 'Hip flexion', 96,
    'Walk the dog for an hour');
  Add('Yusuf Demir', 38, 'Lateral epicondylalgia', 'Elbow', 3, 3, TPatientStatus.Active, 4, 8, 5, 'Grip strength (kg)', 34,
    'Work at the keyboard all day without pain');
  Add('Hannah Novak', 70, 'Balance after a stroke', 'Neuro', 2, 0, TPatientStatus.Active, 14, 20, 4, 'Berg balance score', 44,
    'Climb the stairs at home safely');
  Add('Lucas Martin', 22, 'Hamstring strain', 'Thigh', 1, 2, TPatientStatus.Active, 6, 8, 6, 'Straight leg raise', 78,
    'Sprint at full speed');
  Add('Amira Haddad', 41, 'Frozen shoulder', 'Shoulder', 0, 1, TPatientStatus.Active, 10, 16, 8, 'External rotation', 48,
    'Reach the top shelf');
  Add('Daniel Novak', 56, 'Knee osteoarthritis', 'Knee', 3, 0, TPatientStatus.Active, 8, 12, 6, 'Knee flexion', 112,
    'Hike in the mountains in summer');
  Add('Chloe Dubois', 31, 'Plantar fasciitis', 'Foot', 1, 3, TPatientStatus.Waiting, 0, 8, 6, 'Calf raises', 12,
    'Stand through a full shift');
  Add('Mateo Garcia', 48, 'Cervical radiculopathy', 'Neck', 3, 1, TPatientStatus.Active, 5, 10, 7, 'Neck rotation', 60,
    'Drive without arm tingling');
  Add('Freya Nilsen', 29, 'Patellofemoral pain', 'Knee', 1, 2, TPatientStatus.Discharged, 10, 10, 6, 'Single leg squats', 15,
    'Run a half marathon');
  Add('Omar Farouk', 65, 'Parkinson''s gait training', 'Neuro', 2, 0, TPatientStatus.Active, 12, 24, 3, '10 m walk (s)', 9,
    'Walk to the market with confidence');
  Add('Ella Schmidt', 36, 'Postnatal pelvic floor', 'Pelvis', 0, 3, TPatientStatus.Active, 3, 8, 4, 'Plank hold (s)', 45,
    'Get back to running');
  Add('Arjun Mehta', 44, 'Achilles tendinopathy', 'Ankle', 1, 1, TPatientStatus.Active, 7, 12, 6, 'Heel raises', 22,
    'Play football with the kids');
  Add('Grace Kim', 52, 'Shoulder impingement', 'Shoulder', 0, 2, TPatientStatus.Waiting, 0, 10, 7, 'Shoulder flexion', 132,
    'Paint the ceiling at home');
  Add('Viktor Petrov', 39, 'Disc herniation L5-S1', 'Spine', 3, 0, TPatientStatus.Active, 9, 14, 8, 'Forward bend', 48,
    'Sit through a work day');
  Add('Isabella Costa', 26, 'Medial tibial stress', 'Leg', 1, 3, TPatientStatus.Discharged, 8, 8, 5, 'Hop test (cm)', 160,
    'Train for a 10 km race');
  Add('Henrik Berg', 74, 'Fall prevention', 'Balance', 2, 1, TPatientStatus.Active, 6, 12, 2, 'Timed up and go (s)', 11,
    'Walk outside in winter');
  Add('Zara Ahmed', 33, 'Whiplash after a car accident', 'Neck', 3, 2, TPatientStatus.Waiting, 0, 8, 7, 'Neck rotation', 52,
    'Turn the head to reverse the car');
  Add('Felix Wagner', 58, 'Total knee replacement', 'Knee', 0, 0, TPatientStatus.Active, 13, 16, 8, 'Knee flexion', 105,
    'Cycle to work');
  Add('Lea Moreau', 19, 'Scoliosis exercise plan', 'Spine', 2, 1, TPatientStatus.Discharged, 12, 12, 3, 'Trunk rotation', 40,
    'Keep up the home programme');
  Add('Samuel Okafor', 47, 'Multiple sclerosis mobility', 'Neuro', 2, 2, TPatientStatus.Waiting, 0, 20, 4, '6 min walk (m)', 380,
    'Keep walking to work');
end;

procedure TClinic.AddVisits;
const
  Kinds: array[0..5] of string = ('Follow-up', 'Follow-up', 'Exercise session', 'Manual therapy', 'Re-assessment', 'Dry needling');
  NeuroKinds: array[0..2] of string = ('Gait training', 'Balance class', 'Follow-up');
  SportKinds: array[0..2] of string = ('Sports rehab', 'Follow-up', 'Running analysis');
  Lengths: array[0..3] of Integer = (30, 45, 45, 60);
var
  Day, First, Last: TDate;
  T, Minute, Close, Length, Pick, Tries: Integer;
  Visit: TVisit;
  Mine: TArray<TPatient>;
  P: TPatient;
  I: Integer;
begin
  First := WorkWeek(Date)[0] - 14;
  Last := WorkWeek(Date)[5] + 7;
  Day := First;
  while Day <= Last do
  begin
    if DayOfTheWeek(Day) <> DaySunday then
      for T := 0 to High(FTherapists) do
      begin
        Mine := [];
        for I := 0 to FPatients.Count - 1 do
          if (FPatients[I].Therapist = T) and (FPatients[I].Status = TPatientStatus.Active) then
            Mine := Mine + [FPatients[I]];
        if System.Length(Mine) = 0 then
          Continue;
        if DayOfTheWeek(Day) = DaySaturday then
        begin
          Minute := 9 * 60;
          Close := 13 * 60;
        end
        else
        begin
          Minute := 8 * 60 + 15 * Rnd(3);
          Close := 17 * 60 + 30;
        end;
        while Minute < Close do
        begin
          // Lunch
          if (Minute >= 12 * 60 + 15) and (Minute < 13 * 60 + 15) then
          begin
            Minute := 13 * 60 + 15;
            Continue;
          end;
          // Now and then a free slot
          if Rnd(5) = 0 then
          begin
            Inc(Minute, 15 + 15 * Rnd(2));
            Continue;
          end;
          Length := Lengths[Rnd(4)];
          if Minute + Length > Close then
            Break;
          Tries := 0;
          repeat
            P := Mine[Rnd(System.Length(Mine))];
            Inc(Tries);
          until (Tries > 4) or (System.Length(FVisits) = 0) or (FVisits[High(FVisits)].Patient <> P);
          Visit := TVisit.Create;
          Visit.FDay := Day;
          Visit.FStart := Minute;
          Visit.FLength := Length;
          Visit.FPatient := P;
          Visit.FTherapist := T;
          case T of
            1:
              begin
                Visit.FKind := SportKinds[Rnd(3)];
                Visit.FRoom := Rooms[3];
              end;
            2:
              begin
                Pick := Rnd(3);
                Visit.FKind := NeuroKinds[Pick];
                if Pick = 1 then
                  Visit.FRoom := Rooms[3]
                else if Rnd(4) = 0 then
                  Visit.FRoom := Rooms[4]
                else
                  Visit.FRoom := Rooms[2];
              end;
          else
            Visit.FKind := Kinds[Rnd(6)];
            Visit.FRoom := Rooms[T mod 2];
          end;
          // The past is done, a few were cancelled; the future is confirmed
          if (Day < Date) or ((Day = Date) and (Minute + Length <= FNow)) then
          begin
            if Rnd(18) = 0 then
              Visit.FStatus := TVisitStatus.Cancelled
            else
              Visit.FStatus := TVisitStatus.Done;
          end
          else if (Day = Date) and (Minute <= FNow) then
            Visit.FStatus := TVisitStatus.InSession
          else if (Day = Date) and (Minute <= FNow + 20) then
            Visit.FStatus := TVisitStatus.CheckedIn
          else
            Visit.FStatus := TVisitStatus.Confirmed;
          FVisits := FVisits + [Visit];
          Inc(Minute, Length);
          if Rnd(3) = 0 then
            Inc(Minute, 15);
        end;
      end;
    Day := Day + 1;
  end;
end;

procedure TClinic.AddAuthorizations;
var
  I, N, Days: Integer;
  P: TPatient;
  A: TAuthorization;
  YearEnd: TDate;
begin
  YearEnd := EncodeDate(YearOf(Date), 12, 31);
  N := 0;
  for I := 0 to FPatients.Count - 1 do
  begin
    P := FPatients[I];
    if (P.Insurer = Insurers[3]) or (P.Status = TPatientStatus.Discharged) then
      Continue;
    A := TAuthorization.Create;
    A.FCode := Format('AUT-%d', [24810 + I * 37]);
    A.FPatient := P;
    A.FAuthorized := P.SessionsPlanned;
    A.FUsed := P.SessionsDone;
    // Spread over the weeks up to the end of the year, a few later
    Days := 2 + (N * 5) mod 40 + Rnd(4);
    A.FExpires := Date + Days;
    if A.FExpires > YearEnd + 20 then
      A.FExpires := YearEnd + 20;
    if A.FExpires > YearEnd then
      A.FState := TAuthState.Open
    else
      case N mod 7 of
        3: A.FState := TAuthState.Sent;
        5: A.FState := TAuthState.Renewed;
      else
        A.FState := TAuthState.Expiring;
      end;
    if A.FState = TAuthState.Renewed then
      A.FExpires := A.FExpires + 90;
    FAuthorizations.Add(A);
    Inc(N);
  end;
end;

procedure TClinic.AddInvoices;
const
  Whats: array[0..4] of string = ('Follow-up, 45 min', 'Exercise session, 45 min', 'Initial assessment, 60 min',
    'Manual therapy, 30 min', 'Treatment package, 4 sessions');
  Prices: array[0..4] of Currency = (95, 95, 140, 75, 360);
var
  Month, Day: TDate;
  Days: TArray<TDate>;
  M, Count, I, Pick, Number: Integer;
  Inv: TInvoice;
  P: TPatient;
begin
  Number := 41800;
  // Six months back, the current month up to today; a busier clinic every month
  for M := 5 downto 0 do
  begin
    Month := StartOfTheMonth(IncMonth(Date, -M));
    Count := 46 + (5 - M) * 4 + Rnd(6);
    // The days first, in order, so the invoice numbers follow the dates
    SetLength(Days, Count);
    for I := 0 to Count - 1 do
      if M = 0 then
        Days[I] := Month + Rnd(Max(1, Trunc(Date - Month) + 1))
      else
        Days[I] := Month + Rnd(DaysInMonth(Month));
    TArray.Sort<TDate>(Days);
    for I := 0 to Count - 1 do
    begin
      Day := Days[I];
      P := FPatients[Rnd(FPatients.Count)];
      Pick := Rnd(5);
      Inv := TInvoice.Create;
      Inc(Number);
      Inv.FNumber := Number;
      Inv.FPatient := P;
      Inv.FDate := Day;
      Inv.FWhat := Whats[Pick];
      Inv.FAmount := Prices[Pick];
      if P.Insurer = Insurers[3] then
        Inv.FPayer := 'Patient'
      else
        Inv.FPayer := P.Insurer;
      if Date - Day > 45 then
        Inv.FStatus := TInvoiceStatus.Paid
      else if Date - Day > 30 then
      begin
        if Rnd(6) = 0 then
          Inv.FStatus := TInvoiceStatus.Overdue
        else
          Inv.FStatus := TInvoiceStatus.Paid;
      end
      else if Rnd(3) = 0 then
        Inv.FStatus := TInvoiceStatus.Paid
      else
        Inv.FStatus := TInvoiceStatus.Pending;
      FInvoices.Add(Inv);
    end;
  end;
end;

procedure TClinic.AddExercises;

  procedure Add(const AName, AArea, AGlyph, ADose: string; ALevel: Integer; const ADescription: string);
  var
    E: TExercise;
  begin
    E := TExercise.Create;
    E.FName := AName;
    E.FArea := AArea;
    E.FGlyph := AGlyph;
    E.FDose := ADose;
    E.FLevel := ALevel;
    E.FDescription := ADescription;
    E.FAssigned := 2 + Rnd(11);
    FExercises.Add(E);
  end;

begin
  Add('Quad sets', 'Knee', #$E805, '3 x 15', 1, 'Tighten the thigh and press the back of the knee into the bed. Hold 5 s.');
  Add('Wall squats', 'Knee', #$E805, '3 x 10', 2, 'Back on the wall, slide down to 60 degrees and up again with control.');
  Add('Step-downs', 'Knee', #$E805, '3 x 12', 3, 'From a low step, lower the other heel to the floor, knee over the toes.');
  Add('Pendulum swings', 'Shoulder', #$E7EE, '2 x 30 s', 1, 'Lean on a table and let the arm swing in small circles.');
  Add('Band external rotation', 'Shoulder', #$E7EE, '3 x 12', 2, 'Elbow at the side, turn the forearm out against the band.');
  Add('Wall slides', 'Shoulder', #$E7EE, '3 x 10', 2, 'Forearms on the wall, slide up into a Y and back down.');
  Add('Cat and camel', 'Spine', #$E7AC, '2 x 10', 1, 'On hands and knees, round and arch the back slowly.');
  Add('Bird dog', 'Spine', #$E7AC, '3 x 8 each side', 2, 'Reach one arm and the other leg long, keep the pelvis level.');
  Add('Dead bug', 'Spine', #$E7AC, '3 x 10', 2, 'On the back, lower the opposite arm and leg while the back stays flat.');
  Add('Chin tucks', 'Neck', #$E77B, '3 x 10', 1, 'Glide the chin straight back, hold 3 s, feel the stretch at the base of the skull.');
  Add('Heel raises', 'Ankle', #$E726, '3 x 15', 2, 'Rise onto the toes on one leg, lower slowly over three seconds.');
  Add('Single leg balance', 'Balance', #$E7C1, '3 x 30 s', 1, 'Stand on one leg near a counter, eyes on a point ahead.');
  Add('Tandem walk', 'Balance', #$E7C1, '4 x 10 steps', 2, 'Walk heel to toe along a line, arms relaxed.');
  Add('Clamshells', 'Hip', #$E8B7, '3 x 15', 1, 'Side lying, knees bent, open the top knee without rolling back.');
  Add('Glute bridge', 'Hip', #$E8B7, '3 x 12', 1, 'Push through the heels and lift the hips to a straight line.');
  Add('Nordic hamstring curl', 'Thigh', #$E805, '3 x 5', 3, 'Kneel with the ankles held, lower the body forward as slowly as you can.');
  Add('Sit to stand', 'Balance', #$E7C1, '3 x 10', 1, 'Stand up from a chair without the hands, sit down with control.');
  Add('Thoracic rotation', 'Spine', #$E7AC, '2 x 10 each side', 1, 'Side lying, open the top arm and follow it with the eyes.');
end;

procedure TClinic.UpdateToday;
var
  T: Integer;
  Visit: TVisit;
  P: TPatient;
  I: Integer;
  Next: TVisit;
begin
  for T := 0 to High(FTherapists) do
    FTherapists[T].SessionsToday := 0;
  for Visit in FVisits do
    if (Visit.Day = Date) and (Visit.Status <> TVisitStatus.Cancelled) then
      FTherapists[Visit.Therapist].SessionsToday := FTherapists[Visit.Therapist].SessionsToday + 1;
  // Each patient's next visit, for the patient list
  for I := 0 to FPatients.Count - 1 do
  begin
    P := FPatients[I];
    Next := nil;
    for Visit in FVisits do
      if (Visit.Patient = P) and (Visit.Status in [TVisitStatus.Confirmed, TVisitStatus.CheckedIn]) and
        ((Next = nil) or (Visit.Day < Next.Day) or ((Visit.Day = Next.Day) and (Visit.Start < Next.Start))) then
        Next := Visit;
    if Next = nil then
    begin
      if P.Status = TPatientStatus.Waiting then
        P.FNextVisit := 'Not booked yet'
      else if P.Status = TPatientStatus.Discharged then
        P.FNextVisit := 'Discharged'
      else
        P.FNextVisit := 'No visit booked';
    end
    else if Next.Day = Date then
      P.FNextVisit := 'Today, ' + ClockText(Next.Start)
    else if Next.Day = Date + 1 then
      P.FNextVisit := 'Tomorrow, ' + ClockText(Next.Start)
    else
      P.FNextVisit := FormatDateTime('ddd d', Next.Day, EN) + ', ' + ClockText(Next.Start);
  end;
end;

procedure TClinic.Listen(AEvent: TNotifyEvent);
begin
  FListeners := FListeners + [AEvent];
end;

procedure TClinic.Unlisten(AEvent: TNotifyEvent);
var
  I: Integer;
begin
  for I := High(FListeners) downto 0 do
    if (TMethod(FListeners[I]).Code = TMethod(AEvent).Code) and (TMethod(FListeners[I]).Data = TMethod(AEvent).Data) then
      Delete(FListeners, I, 1);
end;

procedure TClinic.Changed;
var
  Listeners: TArray<TNotifyEvent>;
  Listener: TNotifyEvent;
begin
  UpdateToday;
  // A copy: a listener may unlisten while the others are told
  Listeners := Copy(FListeners);
  for Listener in Listeners do
    Listener(Self);
end;

procedure TClinic.SetLive(AValue: Boolean);
begin
  FTimer.Enabled := AValue;
end;

// The next confirmed patient of today arrives at the front desk
procedure TClinic.Tick(Sender: TObject);
var
  Visit, Next: TVisit;
begin
  Next := nil;
  for Visit in FVisits do
    if (Visit.Day = Date) and (Visit.Status = TVisitStatus.Confirmed) and
      ((Next = nil) or (Visit.Start < Next.Start)) then
      Next := Visit;
  if Next = nil then
  begin
    FTimer.Enabled := False;
    Exit;
  end;
  Next.Status := TVisitStatus.CheckedIn;
  FLastCheckIn := Next;
  Changed;
end;

function TClinic.VisitsOn(ADay: TDate): TArray<TVisit>;
var
  Visit: TVisit;
  I, J: Integer;
  Swap: TVisit;
begin
  Result := [];
  for Visit in FVisits do
    if Visit.Day = ADay then
      Result := Result + [Visit];
  // Few items: an insertion sort by start time keeps it simple
  for I := 1 to High(Result) do
  begin
    J := I;
    while (J > 0) and (Result[J - 1].Start > Result[J].Start) do
    begin
      Swap := Result[J - 1];
      Result[J - 1] := Result[J];
      Result[J] := Swap;
      Dec(J);
    end;
  end;
end;

function TClinic.VisitsOf(ADay: TDate; ATherapist: Integer): TArray<TVisit>;
var
  Visit: TVisit;
begin
  Result := [];
  for Visit in VisitsOn(ADay) do
    if Visit.Therapist = ATherapist then
      Result := Result + [Visit];
end;

function TClinic.SessionsOn(ADay: TDate): Integer;
var
  Visit: TVisit;
begin
  Result := 0;
  for Visit in FVisits do
    if (Visit.Day = ADay) and (Visit.Status <> TVisitStatus.Cancelled) then
      Inc(Result);
end;

function TClinic.RevenueOf(ADay: TDate): Currency;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FInvoices.Count - 1 do
    if (YearOf(FInvoices[I].Date) = YearOf(ADay)) and (MonthOf(FInvoices[I].Date) = MonthOf(ADay)) then
      Result := Result + FInvoices[I].Amount;
end;

function TClinic.CountPatients(AStatus: TPatientStatus): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FPatients.Count - 1 do
    if FPatients[I].Status = AStatus then
      Inc(Result);
end;

function TClinic.ExpiringCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FAuthorizations.Count - 1 do
    if FAuthorizations[I].State = TAuthState.Expiring then
      Inc(Result);
end;

// The plans of the patients in treatment: a goal counts as reached or near from 60% of the plan on
function TClinic.GoalsReached: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FPatients.Count - 1 do
    if (FPatients[I].Status = TPatientStatus.Active) and (FPatients[I].Progress >= 60) then
      Inc(Result);
end;

function TClinic.GoalsTotal: Integer;
begin
  Result := CountPatients(TPatientStatus.Active);
end;

procedure TClinic.Renew(AAuthorization: TAuthorization);
begin
  case AAuthorization.State of
    TAuthState.Expiring, TAuthState.Open:
      AAuthorization.State := TAuthState.Sent;
    TAuthState.Sent:
      begin
        AAuthorization.State := TAuthState.Renewed;
        AAuthorization.FExpires := AAuthorization.FExpires + 90;
      end;
  end;
  FAuthorizations.ItemChanged(AAuthorization);
  Changed;
end;

function TClinic.Book(APatient: TPatient; ADay: TDate; AStart, ALength, ATherapist: Integer;
  const AKind, ARoom: string): TVisit;
begin
  Result := TVisit.Create;
  Result.FDay := ADay;
  Result.FStart := AStart;
  Result.FLength := ALength;
  Result.FPatient := APatient;
  Result.FTherapist := ATherapist;
  Result.FKind := AKind;
  Result.FRoom := ARoom;
  Result.FStatus := TVisitStatus.Confirmed;
  FVisits := FVisits + [Result];
  if APatient.Status = TPatientStatus.Waiting then
  begin
    APatient.Status := TPatientStatus.Active;
    FPatients.ItemChanged(APatient);
  end;
  Changed;
end;

function TClinic.FindPatient(const AName: string): TPatient;
var
  I: Integer;
begin
  for I := 0 to FPatients.Count - 1 do
    if SameText(FPatients[I].Name, AName) then
      Exit(FPatients[I]);
  Result := nil;
end;

initialization
  EN := TFormatSettings.Create('en-US');

end.
