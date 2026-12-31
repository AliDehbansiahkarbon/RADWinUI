unit PrismData;

{
  The sales team's data behind Prism: the pipeline by stage, the deals on the
  board, contacts and companies, the conversations, the month's goal and the
  revenue over the last year. All of it is made up and lives in memory.
}

interface

uses
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  RADWinUI.Binding;

type
  TStage = (Lead, Qualified, Proposal, Negotiation, Won);
  TTemperature = (Cold, Warm, Hot);

  {$M+}
  TDeal = class
  private
    FTitle, FCompany, FOwner: string;
    FAmount: Currency;
    FStage: TStage;
    FTemperature: TTemperature;
    FClose: TDate;
    FProgress: Integer;
    function GetAmountText: string;
    function GetCloseText: string;
    function GetTemperatureText: string;
    function GetProgressWidth: Double;
    function GetIsHot: Boolean;
    function GetIsWarm: Boolean;
    function GetIsCold: Boolean;
  public
    constructor Create(const ATitle, ACompany, AOwner: string; AAmount: Currency; AStage: TStage;
      ATemperature: TTemperature; AClose: TDate; AProgress: Integer);
    property Stage: TStage read FStage write FStage;
    property Temperature: TTemperature read FTemperature;
    property Amount: Currency read FAmount;
    property Close: TDate read FClose;
  published
    property Title: string read FTitle;
    property Company: string read FCompany;
    property Owner: string read FOwner;
    property AmountText: string read GetAmountText;
    property CloseText: string read GetCloseText;
    property TemperatureText: string read GetTemperatureText;
    property Progress: Integer read FProgress;
    /// <summary>The width of the progress line on a 180 pixel card.</summary>
    property ProgressWidth: Double read GetProgressWidth;
    property IsHot: Boolean read GetIsHot;
    property IsWarm: Boolean read GetIsWarm;
    property IsCold: Boolean read GetIsCold;
  end;

  TContact = class
  private
    FName, FRole, FCompany, FEmail, FPhone, FCity, FStatus, FLastTouch: string;
    FValue: Currency;
    function GetInitials: string;
    function GetValueText: string;
  public
    constructor Create(const AName, ARole, ACompany, ACity, AStatus, ALastTouch: string; AValue: Currency);
    property Value: Currency read FValue;
  published
    property Name: string read FName;
    property Role: string read FRole;
    property Company: string read FCompany;
    property Email: string read FEmail;
    property Phone: string read FPhone;
    property City: string read FCity;
    property Status: string read FStatus;
    property LastTouch: string read FLastTouch;
    property Initials: string read GetInitials;
    property ValueText: string read GetValueText;
  end;

  TCompany = class
  private
    FName, FIndustry, FCity, FHealth: string;
    FPeople, FOpenDeals: Integer;
    FRevenue: Currency;
    FHealthScore: Integer;
    function GetLetter: string;
    function GetRevenueText: string;
    function GetSummary: string;
    function GetHealthWidth: Double;
  public
    constructor Create(const AName, AIndustry, ACity: string; APeople, AOpenDeals: Integer; ARevenue: Currency;
      AHealthScore: Integer);
    property Revenue: Currency read FRevenue;
  published
    property Name: string read FName;
    property Industry: string read FIndustry;
    property City: string read FCity;
    property Health: string read FHealth;
    property HealthScore: Integer read FHealthScore;
    property HealthWidth: Double read GetHealthWidth;
    property Letter: string read GetLetter;
    property RevenueText: string read GetRevenueText;
    property Summary: string read GetSummary;
  end;

  TMessage = class
  private
    FText, FTime: string;
    FMine, FNote: Boolean;
    function GetTheirs: Boolean;
  public
    constructor Create(const AText, ATime: string; AMine: Boolean; ANote: Boolean = False);
  published
    property Mine: Boolean read FMine;
    property Note: Boolean read FNote;
    property Theirs: Boolean read GetTheirs;
    property Text: string read FText;
    property Time: string read FTime;
  end;

  TConversation = class
  private
    FName, FCompany, FPreview, FTime, FTag: string;
    FUnread: Integer;
    FMessages: TObjectList<TMessage>;
    function GetInitials: string;
    function GetUnreadText: string;
    function GetHasUnread: Boolean;
  public
    constructor Create(const AName, ACompany, ATime, ATag: string; AUnread: Integer);
    destructor Destroy; override;
    procedure Say(const AText, ATime: string; AMine: Boolean; ANote: Boolean = False);
    property Messages: TObjectList<TMessage> read FMessages;
    property Unread: Integer read FUnread write FUnread;
  published
    property Name: string read FName;
    property Company: string read FCompany;
    property Preview: string read FPreview;
    property Time: string read FTime;
    property Tag: string read FTag;
    property Initials: string read GetInitials;
    property UnreadText: string read GetUnreadText;
    property HasUnread: Boolean read GetHasUnread;
  end;

  TDecision = class
  private
    FCompany, FText, FAmount, FKind: string;
  public
    constructor Create(const ACompany, AText, AAmount, AKind: string);
  published
    property Company: string read FCompany;
    property Text: string read FText;
    property Amount: string read FAmount;
    property Kind: string read FKind;
  end;

  TEvent = class
  private
    FTitle, FWho, FTime, FKind: string;
    FDay: TDate;
    FStartHour, FHours: Double;
    function GetWhen: string;
  public
    constructor Create(ADay: TDate; AStartHour, AHours: Double; const ATitle, AWho, AKind: string);
    property Day: TDate read FDay;
    property StartHour: Double read FStartHour;
    property Hours: Double read FHours;
  published
    property Title: string read FTitle;
    property Who: string read FWho;
    property Time: string read FTime;
    property Kind: string read FKind;
    property When: string read GetWhen;
  end;

  TGoal = class
  private
    FName, FDetail: string;
    FPercent: Integer;
    function GetPercentText: string;
  public
    constructor Create(const AName, ADetail: string; APercent: Integer);
  published
    property Name: string read FName;
    property Detail: string read FDetail;
    property Percent: Integer read FPercent;
    property PercentText: string read GetPercentText;
  end;
  /// <summary>A line under the search box: a page, a contact or a company.</summary>
  TSuggestion = class
  private
    FText, FKind: string;
    FPage: Integer;
  public
    constructor Create(const AText, AKind: string; APage: Integer);
    property Page: Integer read FPage;
  published
    property Text: string read FText;
    property Kind: string read FKind;
  end;

  {$M-}

  TStageInfo = record
    Count: Integer;
    Value: Currency;
  end;

  TSales = class
  private
    FDeals: TObjectList<TDeal>;
    FContacts: TObjectList<TContact>;
    FCompanies: TObjectList<TCompany>;
    FConversations: TObjectList<TConversation>;
    FDecisions: TObjectList<TDecision>;
    FEvents: TObjectList<TEvent>;
    FGoals: TObjectList<TGoal>;
    procedure Seed;
  public
    /// <summary>The pipeline of the month, including the deals not on the board.</summary>
    Stages: array[TStage] of TStageInfo;
    /// <summary>Monthly recurring revenue, the last twelve months, oldest first.</summary>
    Revenue: array[0..11] of Currency;
    GoalTarget, GoalReached, GoalExpected: Currency;
    constructor Create;
    destructor Destroy; override;
    function DealsIn(AStage: TStage): TArray<TDeal>;
    function StageValue(AStage: TStage): Currency;
    function OpenValue: Currency;
    function WeightedForecast: Currency;
    function UnreadCount: Integer;
    property Deals: TObjectList<TDeal> read FDeals;
    property Contacts: TObjectList<TContact> read FContacts;
    property Companies: TObjectList<TCompany> read FCompanies;
    property Conversations: TObjectList<TConversation> read FConversations;
    property Decisions: TObjectList<TDecision> read FDecisions;
    property Events: TObjectList<TEvent> read FEvents;
    property Goals: TObjectList<TGoal> read FGoals;
  end;

const
  StageNames: array[TStage] of string = ('Lead', 'Qualified', 'Proposal', 'Negotiation', 'Won');
  StageChance: array[TStage] of Integer = (10, 30, 55, 75, 100);
  TemperatureNames: array[TTemperature] of string = ('Cold', 'Warm', 'Hot');

var
  Sales: TSales;
  EN: TFormatSettings;

/// <summary>$25,000 or $2.36M or $917k, the way the board shows money.</summary>
function Money(AValue: Currency; AShort: Boolean = False): string;
function InitialsOf(const AName: string): string;
/// <summary>The English ending of a day number: st, nd, rd or th.</summary>
function Ordinal(ADay: Integer): string;

implementation

uses
  System.Math,
  System.DateUtils;

function Money(AValue: Currency; AShort: Boolean): string;
begin
  if AShort and (Abs(AValue) >= 1000000) then
    Result := '$' + FormatFloat('0.00', AValue / 1000000, EN) + 'M'
  else if AShort and (Abs(AValue) >= 1000) then
    Result := '$' + FormatFloat('0', AValue / 1000, EN) + 'k'
  else
    Result := '$' + FormatFloat('#,##0', AValue, EN);
end;

function InitialsOf(const AName: string): string;
var
  Parts: TArray<string>;
begin
  Parts := AName.Split([' '], TStringSplitOptions.ExcludeEmpty);
  Result := '';
  if Length(Parts) > 0 then
    Result := Parts[0][1];
  if Length(Parts) > 1 then
    Result := Result + Parts[High(Parts)][1];
  Result := UpperCase(Result);
end;

function Ordinal(ADay: Integer): string;
begin
  if (ADay mod 100) in [11..13] then
    Result := 'th'
  else
    case ADay mod 10 of
      1: Result := 'st';
      2: Result := 'nd';
      3: Result := 'rd';
    else
      Result := 'th';
    end;
end;

{ TDeal }

constructor TDeal.Create(const ATitle, ACompany, AOwner: string; AAmount: Currency; AStage: TStage;
  ATemperature: TTemperature; AClose: TDate; AProgress: Integer);
begin
  inherited Create;
  FTitle := ATitle;
  FCompany := ACompany;
  FOwner := AOwner;
  FAmount := AAmount;
  FStage := AStage;
  FTemperature := ATemperature;
  FClose := AClose;
  FProgress := AProgress;
end;

function TDeal.GetAmountText: string;
begin
  Result := Money(FAmount);
end;

function TDeal.GetCloseText: string;
begin
  Result := FormatDateTime('mmm d', FClose, EN);
end;

function TDeal.GetTemperatureText: string;
begin
  Result := TemperatureNames[FTemperature];
end;

function TDeal.GetProgressWidth: Double;
begin
  Result := 180 * EnsureRange(FProgress, 0, 100) / 100;
end;

function TDeal.GetIsHot: Boolean;
begin
  Result := FTemperature = TTemperature.Hot;
end;

function TDeal.GetIsWarm: Boolean;
begin
  Result := FTemperature = TTemperature.Warm;
end;

function TDeal.GetIsCold: Boolean;
begin
  Result := FTemperature = TTemperature.Cold;
end;

{ TContact }

constructor TContact.Create(const AName, ARole, ACompany, ACity, AStatus, ALastTouch: string; AValue: Currency);
begin
  inherited Create;
  FName := AName;
  FRole := ARole;
  FCompany := ACompany;
  FCity := ACity;
  FStatus := AStatus;
  FLastTouch := ALastTouch;
  FValue := AValue;
  FEmail := LowerCase(AName.Split([' '])[0]) + '@' + LowerCase(ACompany.Split([' '])[0]) + '.com';
  FPhone := Format('+1 555 %.3d %.4d', [100 + Length(AName) * 17 mod 900, 1000 + Length(ACompany) * 373 mod 9000]);
end;

function TContact.GetInitials: string;
begin
  Result := InitialsOf(FName);
end;

function TContact.GetValueText: string;
begin
  Result := Money(FValue);
end;

{ TCompany }

constructor TCompany.Create(const AName, AIndustry, ACity: string; APeople, AOpenDeals: Integer; ARevenue: Currency;
  AHealthScore: Integer);
begin
  inherited Create;
  FName := AName;
  FIndustry := AIndustry;
  FCity := ACity;
  FPeople := APeople;
  FOpenDeals := AOpenDeals;
  FRevenue := ARevenue;
  FHealthScore := AHealthScore;
  if AHealthScore >= 75 then
    FHealth := 'Healthy'
  else if AHealthScore >= 50 then
    FHealth := 'Watch'
  else
    FHealth := 'At risk';
end;

function TCompany.GetLetter: string;
begin
  Result := FName[1];
end;

function TCompany.GetRevenueText: string;
begin
  Result := Money(FRevenue);
end;

function TCompany.GetSummary: string;
begin
  Result := Format('%s - %s - %d people - %d open deals', [FIndustry, FCity, FPeople, FOpenDeals]);
end;

function TCompany.GetHealthWidth: Double;
begin
  Result := 120 * FHealthScore / 100;
end;

{ TMessage }

constructor TMessage.Create(const AText, ATime: string; AMine, ANote: Boolean);
begin
  inherited Create;
  FText := AText;
  FTime := ATime;
  FMine := AMine and not ANote;
  FNote := ANote;
end;

function TMessage.GetTheirs: Boolean;
begin
  Result := not FMine and not FNote;
end;

{ TConversation }

constructor TConversation.Create(const AName, ACompany, ATime, ATag: string; AUnread: Integer);
begin
  inherited Create;
  FName := AName;
  FCompany := ACompany;
  FTime := ATime;
  FTag := ATag;
  FUnread := AUnread;
  FMessages := TObjectList<TMessage>.Create;
end;

destructor TConversation.Destroy;
begin
  FMessages.Free;
  inherited;
end;

procedure TConversation.Say(const AText, ATime: string; AMine, ANote: Boolean);
begin
  FMessages.Add(TMessage.Create(AText, ATime, AMine, ANote));
  if not ANote then
  begin
    FPreview := AText;
    FTime := ATime;
  end;
end;

function TConversation.GetInitials: string;
begin
  Result := InitialsOf(FName);
end;

function TConversation.GetUnreadText: string;
begin
  if FUnread > 0 then
    Result := IntToStr(FUnread)
  else
    Result := '';
end;

function TConversation.GetHasUnread: Boolean;
begin
  Result := FUnread > 0;
end;

{ TDecision }

constructor TDecision.Create(const ACompany, AText, AAmount, AKind: string);
begin
  inherited Create;
  FCompany := ACompany;
  FText := AText;
  FAmount := AAmount;
  FKind := AKind;
end;

{ TEvent }

constructor TEvent.Create(ADay: TDate; AStartHour, AHours: Double; const ATitle, AWho, AKind: string);
begin
  inherited Create;
  FDay := ADay;
  FStartHour := AStartHour;
  FHours := AHours;
  FTitle := ATitle;
  FWho := AWho;
  FKind := AKind;
  FTime := Format('%d:%.2d', [Trunc(AStartHour), Round(Frac(AStartHour) * 60)]);
end;

function TEvent.GetWhen: string;
begin
  Result := FormatDateTime('dddd', FDay, EN) + ', ' + FTime + ' - ' + Format('%d min', [Round(FHours * 60)]);
end;

{ TGoal }

constructor TGoal.Create(const AName, ADetail: string; APercent: Integer);
begin
  inherited Create;
  FName := AName;
  FDetail := ADetail;
  FPercent := APercent;
end;

function TGoal.GetPercentText: string;
begin
  Result := IntToStr(FPercent) + '%';
end;

{ TSuggestion }

constructor TSuggestion.Create(const AText, AKind: string; APage: Integer);
begin
  inherited Create;
  FText := AText;
  FKind := AKind;
  FPage := APage;
end;

{ TSales }

constructor TSales.Create;
begin
  inherited;
  FDeals := TObjectList<TDeal>.Create;
  FContacts := TObjectList<TContact>.Create;
  FCompanies := TObjectList<TCompany>.Create;
  FConversations := TObjectList<TConversation>.Create;
  FDecisions := TObjectList<TDecision>.Create;
  FEvents := TObjectList<TEvent>.Create;
  FGoals := TObjectList<TGoal>.Create;
  Seed;
end;

destructor TSales.Destroy;
begin
  FGoals.Free;
  FEvents.Free;
  FDecisions.Free;
  FConversations.Free;
  FCompanies.Free;
  FContacts.Free;
  FDeals.Free;
  inherited;
end;

procedure TSales.Seed;
var
  Month, Monday: TDate;
  C: TConversation;
  I: Integer;
const
  Mrr: array[0..11] of Currency = (110800, 114200, 119600, 123100, 129900, 134400, 141700, 147300, 155800, 162400,
    170450, 177942);

  function Day(N: Integer): TDate;
  begin
    Result := Month + N - 1;
  end;

  procedure Deal(const ATitle, ACompany, AOwner: string; AAmount: Currency; AStage: TStage;
    ATemperature: TTemperature; ADay, AProgress: Integer);
  begin
    FDeals.Add(TDeal.Create(ATitle, ACompany, AOwner, AAmount, AStage, ATemperature, Day(ADay), AProgress));
  end;

begin
  Month := StartOfTheMonth(Date);

  Stages[TStage.Lead].Count := 142;
  Stages[TStage.Lead].Value := 2360000;
  Stages[TStage.Qualified].Count := 71;
  Stages[TStage.Qualified].Value := 1440000;
  Stages[TStage.Proposal].Count := 36;
  Stages[TStage.Proposal].Value := 918000;
  Stages[TStage.Negotiation].Count := 17;
  Stages[TStage.Negotiation].Value := 486000;
  Stages[TStage.Won].Count := 11;
  Stages[TStage.Won].Value := 317500;

  for I := 0 to High(Mrr) do
    Revenue[I] := Mrr[I];

  GoalTarget := 540000;
  GoalReached := 317480;
  GoalExpected := 365000;

  Deal('Business plan - 40 seats', 'Palmera Group', 'ND', 25000, TStage.Lead, TTemperature.Warm, 1, 12);
  Deal('Annual renewal', 'Linden Labs', 'ND', 25000, TStage.Lead, TTemperature.Warm, 6, 30);
  Deal('Expansion - 15 seats', 'Ventura Foods', 'JK', 44000, TStage.Lead, TTemperature.Cold, 11, 8);
  Deal('New contract', 'Juniper & Co.', 'CM', 72000, TStage.Lead, TTemperature.Hot, 16, 22);
  Deal('Pilot for support team', 'Northwind Air', 'JK', 13000, TStage.Lead, TTemperature.Cold, 24, 5);
  Deal('Upgrade to Enterprise', 'Quartz Finance', 'CM', 93000, TStage.Qualified, TTemperature.Warm, 26, 45);
  Deal('Pro plan - 12 seats', 'Alder & Co.', 'ND', 76000, TStage.Qualified, TTemperature.Hot, 3, 52);
  Deal('Automation module', 'Pinecrest Tech', 'JK', 37000, TStage.Qualified, TTemperature.Cold, 11, 38);
  Deal('ERP integration', 'Mesa Verde', 'CM', 80000, TStage.Qualified, TTemperature.Warm, 12, 41);
  Deal('Onboarding consulting', 'Glass Pavilion', 'CM', 61000, TStage.Proposal, TTemperature.Cold, 18, 66);
  Deal('Business plan - 40 seats', 'Boreal Edu', 'ND', 96000, TStage.Proposal, TTemperature.Cold, 23, 70);
  Deal('Annual renewal', 'Cedar Ridge', 'JK', 18000, TStage.Proposal, TTemperature.Warm, 28, 74);
  Deal('Expansion - 15 seats', 'Atlas Health', 'CM', 92000, TStage.Proposal, TTemperature.Hot, 5, 61);
  Deal('Data platform', 'Shorebrook Ltd.', 'ND', 27300, TStage.Negotiation, TTemperature.Hot, 19, 86);
  Deal('Seat top-up', 'Palmera Group', 'JK', 54000, TStage.Negotiation, TTemperature.Warm, 21, 82);
  Deal('Analytics add-on', 'Harbor Point', 'CM', 41000, TStage.Negotiation, TTemperature.Hot, 25, 90);
  Deal('Two-year renewal', 'Kestrel Media', 'ND', 64000, TStage.Won, TTemperature.Hot, 9, 100);

  FContacts.Add(TContact.Create('Mariana Reyes', 'Head of Operations', 'Palmera Group', 'Austin', 'Customer', 'Today', 79000));
  FContacts.Add(TContact.Create('Bruno Lima', 'IT Director', 'Quartz Finance', 'Chicago', 'Opportunity', 'Yesterday', 93000));
  FContacts.Add(TContact.Create('Carla Mendes', 'CFO', 'Glass Pavilion', 'Denver', 'Opportunity', '2 days ago', 61000));
  FContacts.Add(TContact.Create('Diego Stone', 'Product Lead', 'Shorebrook Ltd.', 'Seattle', 'Negotiation', 'Today', 27300));
  FContacts.Add(TContact.Create('Elena Novak', 'COO', 'Boreal Edu', 'Boston', 'Opportunity', '3 days ago', 96000));
  FContacts.Add(TContact.Create('Frank Odell', 'Procurement', 'Atlas Health', 'Phoenix', 'Lead', 'Last week', 92000));
  FContacts.Add(TContact.Create('Grace Park', 'VP Sales', 'Kestrel Media', 'New York', 'Customer', 'Today', 64000));
  FContacts.Add(TContact.Create('Hugo Martin', 'Founder', 'Juniper & Co.', 'Portland', 'Lead', '4 days ago', 72000));
  FContacts.Add(TContact.Create('Iris Bennett', 'Head of Support', 'Northwind Air', 'Dallas', 'Lead', 'Last week', 13000));
  FContacts.Add(TContact.Create('Jonas Weber', 'CTO', 'Pinecrest Tech', 'San Diego', 'Opportunity', 'Yesterday', 37000));
  FContacts.Add(TContact.Create('Laura Chen', 'Finance Manager', 'Linden Labs', 'Miami', 'Customer', '2 days ago', 25000));
  FContacts.Add(TContact.Create('Marco Rossi', 'Operations', 'Mesa Verde', 'Denver', 'Opportunity', 'Today', 80000));

  FCompanies.Add(TCompany.Create('Palmera Group', 'Hospitality', 'Austin', 420, 2, 128000, 88));
  FCompanies.Add(TCompany.Create('Quartz Finance', 'Banking', 'Chicago', 1200, 1, 93000, 72));
  FCompanies.Add(TCompany.Create('Glass Pavilion', 'Events', 'Denver', 85, 1, 61000, 64));
  FCompanies.Add(TCompany.Create('Shorebrook Ltd.', 'Logistics', 'Seattle', 310, 1, 27300, 91));
  FCompanies.Add(TCompany.Create('Boreal Edu', 'Education', 'Boston', 640, 1, 96000, 58));
  FCompanies.Add(TCompany.Create('Atlas Health', 'Healthcare', 'Phoenix', 2100, 1, 92000, 43));
  FCompanies.Add(TCompany.Create('Kestrel Media', 'Media', 'New York', 260, 0, 64000, 95));
  FCompanies.Add(TCompany.Create('Pinecrest Tech', 'Software', 'San Diego', 150, 1, 37000, 77));
  FCompanies.Add(TCompany.Create('Mesa Verde', 'Manufacturing', 'Denver', 900, 1, 80000, 49));

  C := TConversation.Create('Mariana Reyes', 'Palmera Group', '09:40', 'Open', 2);
  C.Say('Good morning! I got the Business plan proposal, thank you.', '09:12', False);
  C.Say('Good morning, Mariana! Great. Any questions about the items?', '09:15', True);
  C.Say('Yes. Does the price per seat drop if we go over 40 users?', '09:20', False);
  C.Say('Her budget goes up to $52k. We can offer 5% above 40 seats.', '09:24', True, True);
  C.Say('It does! Above 40 seats we apply an 8% discount to all of them.', '09:31', True);
  C.Say('Perfect! Can you send the revised proposal today?', '09:40', False);
  FConversations.Add(C);
  C := TConversation.Create('Bruno Lima', 'Quartz Finance', '09:02', 'Waiting', 1);
  C.Say('How long does onboarding take for the Enterprise plan?', '09:02', False);
  FConversations.Add(C);
  C := TConversation.Create('Carla Mendes', 'Glass Pavilion', 'Yesterday', 'Open', 0);
  C.Say('The board approved the budget. Let us plan the kickoff.', 'Yesterday', False);
  C.Say('Wonderful news! I will send three dates for the kickoff.', 'Yesterday', True);
  FConversations.Add(C);
  C := TConversation.Create('Diego Stone', 'Shorebrook Ltd.', 'Yesterday', 'Pending', 1);
  C.Say('Can we move the call to Thursday?', 'Yesterday', False);
  FConversations.Add(C);
  C := TConversation.Create('Elena Novak', 'Boreal Edu', 'Mon', 'Open', 1);
  C.Say('Could you share a case study from another school?', 'Mon', False);
  FConversations.Add(C);
  C := TConversation.Create('Grace Park', 'Kestrel Media', 'Mon', 'Closed', 0);
  C.Say('Signed and sent. Looking forward to the next two years!', 'Mon', False);
  C.Say('Thank you, Grace! Welcome aboard for round two.', 'Mon', True);
  FConversations.Add(C);

  FDecisions.Add(TDecision.Create('Palmera Group', 'Proposal expired 2 days ago', '$48k', 'Hot'));
  FDecisions.Add(TDecision.Create('Shorebrook Ltd.', 'Discount above policy', '$27.3k', 'Warm'));
  FDecisions.Add(TDecision.Create('Atlas Health', 'Contract redlines to review', '$92k', 'Warm'));
  FDecisions.Add(TDecision.Create('Boreal Edu', 'Pilot extension request', '$96k', 'Cold'));

  Monday := StartOfTheWeek(Date);
  FEvents.Add(TEvent.Create(Monday, 9, 1, 'Pipeline review', 'Sales team', 'Team'));
  FEvents.Add(TEvent.Create(Monday, 14, 1.5, 'Demo - Quartz Finance', 'Bruno Lima', 'Demo'));
  FEvents.Add(TEvent.Create(Monday + 1, 10, 1, 'Kickoff - Glass Pavilion', 'Carla Mendes', 'Meeting'));
  FEvents.Add(TEvent.Create(Monday + 1, 15, 0.5, 'Follow-up call', 'Diego Stone', 'Call'));
  FEvents.Add(TEvent.Create(Monday + 2, 11, 1, 'Proposal walkthrough', 'Mariana Reyes', 'Meeting'));
  FEvents.Add(TEvent.Create(Monday + 2, 16, 1, 'Coaching 1:1', 'Jonas K.', 'Team'));
  FEvents.Add(TEvent.Create(Monday + 3, 9.5, 1.5, 'Negotiation - Shorebrook', 'Diego Stone', 'Call'));
  FEvents.Add(TEvent.Create(Monday + 3, 13, 1, 'Lunch with Boreal Edu', 'Elena Novak', 'Meeting'));
  FEvents.Add(TEvent.Create(Monday + 4, 10, 2, 'Quarter planning', 'Sales team', 'Team'));
  FEvents.Add(TEvent.Create(Monday + 4, 15, 1, 'Demo - Atlas Health', 'Frank Odell', 'Demo'));

  FGoals.Add(TGoal.Create('Q4 revenue', '$1.6M of $2.2M', 72));
  FGoals.Add(TGoal.Create('New customers', '6 of 8 in November', 75));
  FGoals.Add(TGoal.Create('NPS', '68 of 75', 68));
  FGoals.Add(TGoal.Create('12-month retention', '88% of 92%', 88));
end;

function TSales.DealsIn(AStage: TStage): TArray<TDeal>;
var
  Deal: TDeal;
begin
  Result := [];
  for Deal in FDeals do
    if Deal.Stage = AStage then
      Result := Result + [Deal];
end;

function TSales.StageValue(AStage: TStage): Currency;
var
  Deal: TDeal;
begin
  Result := 0;
  for Deal in DealsIn(AStage) do
    Result := Result + Deal.Amount;
end;

function TSales.OpenValue: Currency;
var
  Deal: TDeal;
begin
  Result := 0;
  for Deal in FDeals do
    if Deal.Stage <> TStage.Won then
      Result := Result + Deal.Amount;
end;

function TSales.WeightedForecast: Currency;
var
  Deal: TDeal;
begin
  Result := 0;
  for Deal in FDeals do
    if Deal.Stage <> TStage.Won then
      Result := Result + Deal.Amount * StageChance[Deal.Stage] / 100;
end;

function TSales.UnreadCount: Integer;
var
  C: TConversation;
begin
  Result := 0;
  for C in FConversations do
    Inc(Result, C.Unread);
end;

initialization
  EN := TFormatSettings.Create('en-US');

end.
