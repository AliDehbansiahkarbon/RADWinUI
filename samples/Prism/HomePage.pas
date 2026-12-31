unit HomePage;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Diagnostics,
  RADWinUI.Forms,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  PrismData,
  HomePage.Xaml;

type
  THomePage = class(THomePageBase)   // generated from HomePage.xaml
  private
    FDecisions: TWinUIBindableList<TDecision>;
    FDayAmounts: array[1..31] of Currency;
    FCountTimer, FTypeTimer: TWinUITimer;
    FCountClock: TStopwatch;
    FAnswer: string;
    FTyped: Integer;
    FHidden: Boolean;
    FProgress: Double;   // 0 to 1, how far the numbers have counted up
    procedure Fill;
    procedure FillCalendar;
    procedure DrawFunnel;
    procedure PlaceGoal;
    procedure ShowNumbers;
    procedure CountTick(Sender: TObject);
    procedure TypeTick(Sender: TObject);
    procedure Ask(const AQuestion: string);
    function AnswerTo(const AQuestion: string): string;
    procedure Animate;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure FunnelSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
    procedure GoalTrackSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
    procedure FocusClick(Sender: TObject);
    procedure ExportClick(Sender: TObject);
    procedure NewDealClick(Sender: TObject);
    procedure AskClick(Sender: TObject);
    procedure AskKeyDown(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
    procedure ChipClick(Sender: TObject);
    procedure CloseAnswerClick(Sender: TObject);
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  System.IOUtils,
  RADWinUI.Abi,
  RADWinUI.Motion,
  RADWinUI.Dialogs,
  PrismTheme,
  MainWindow;

const
  FunnelHeight = 150;
  CountTime = 1100;   // milliseconds for the numbers to count up
  Hidden = #$2022#$2022#$2022#$2022;
  Questions: array[0..3] of string = ('Summarize stuck deals', 'How is this month''s goal going?',
    'What''s on my day?', 'Who should I call first?');

function Point(AX, AY: Double): TWinUIPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

function Ease(T: Double): Double;
begin
  Result := 1 - Power(1 - EnsureRange(T, 0, 1), 3);
end;

function SmoothStep(T: Double): Double;
begin
  T := EnsureRange(T, 0, 1);
  Result := T * T * (3 - 2 * T);
end;

constructor THomePage.Create;
var
  I: Integer;
begin
  inherited;
  ApplyLook(Resources);
  FDecisions := TWinUIBindableList<TDecision>.Create(False);
  for I := 0 to Sales.Decisions.Count - 1 do
    FDecisions.Add(Sales.Decisions[I]);
  DecisionList.ItemsSource := FDecisions;
  FCountTimer := TWinUITimer.Create;
  FCountTimer.Interval := 15;
  FCountTimer.OnTimer := CountTick;
  FTypeTimer := TWinUITimer.Create;
  FTypeTimer.Interval := 16;
  FTypeTimer.OnTimer := TypeTick;
  FProgress := 1;
end;

destructor THomePage.Destroy;
begin
  FCountTimer.Free;
  FTypeTimer.Free;
  inherited;
  FDecisions.Free;
end;

procedure THomePage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  Fill;
  Animate;
end;

procedure THomePage.Fill;
var
  Today, Last, Best, I: Integer;
  Total, Weight, Spread: Currency;
  Seed: Cardinal;
begin
  GreetingText.Text := Format('Nora, %s is ahead of pace', [FormatDateTime('mmmm', Date, EN)]);
  SubText.Text := Format('%d decisions are waiting for you and your next activity is at 10:30.', [Sales.Decisions.Count]);
  GoalTitle.Text := FormatDateTime('mmmm', Date, EN) + ' goal';
  Today := DayOf(Date);
  Last := DaysInMonth(Date);
  GoalHint.Text := Format('Invoiced through the %s', [IntToStr(Today) + Ordinal(Today)]);
  GoalShare.Text := Format('%.1f%% of goal, with %d days to go',
    [100 * Sales.GoalReached / Sales.GoalTarget, Last - Today], EN);
  GoalText.Text := 'Goal ' + Money(Sales.GoalTarget, True);
  ForecastLabel.Text := Format('Forecast for the %s', [IntToStr(Last) + Ordinal(Last)]);
  ForecastValue.Text := Money(Sales.GoalReached / Today * Last * 0.96, True);
  CalMonth.Text := FormatDateTime('mmmm yyyy', Date, EN);

  // The invoices of each day so far, uneven like real ones, adding up to what was reached
  Seed := 7;
  Total := 0;
  for I := 1 to Today do
  begin
    Seed := (Seed * 1103515245 + 12345) and $7FFFFFFF;
    Weight := 0.25 + (Seed mod 1000) / 1000;
    if DayOfTheWeek(StartOfTheMonth(Date) + I - 1) >= 6 then
      Weight := Weight * 0.15;
    FDayAmounts[I] := Weight;
    Total := Total + Weight;
  end;
  Best := 1;
  for I := 1 to Today do
  begin
    Spread := FDayAmounts[I] / Max(Total, 0.0001);
    FDayAmounts[I] := Round(Sales.GoalReached * Spread);
    if FDayAmounts[I] > FDayAmounts[Best] then
      Best := I;
  end;
  for I := Today + 1 to 31 do
    FDayAmounts[I] := 0;
  PaceLabel.Text := Format('Best day so far, the %s', [IntToStr(Best) + Ordinal(Best)]);
  PaceValue.Text := Money(FDayAmounts[Best], True);
  FillCalendar;
  ShowNumbers;
end;

procedure THomePage.FillCalendar;
var
  Cells: TArray<TWinUIBorder>;
  Texts: TArray<TWinUITextBlock>;
  First, Day, Last, Today, I: Integer;
  Top: Currency;
  Faint, Soft, Strong, Empty, Ring, Clear, OnAccent, Ink, FaintInk: TWinUIBrush;
begin
  Cells := [Cal0, Cal1, Cal2, Cal3, Cal4, Cal5, Cal6, Cal7, Cal8, Cal9, Cal10, Cal11, Cal12, Cal13, Cal14, Cal15, Cal16, Cal17, Cal18, Cal19, Cal20, Cal21, Cal22, Cal23, Cal24, Cal25, Cal26, Cal27, Cal28, Cal29, Cal30, Cal31, Cal32, Cal33, Cal34, Cal35, Cal36, Cal37, Cal38, Cal39, Cal40, Cal41];
  Texts := [CalT0, CalT1, CalT2, CalT3, CalT4, CalT5, CalT6, CalT7, CalT8, CalT9, CalT10, CalT11, CalT12, CalT13, CalT14, CalT15, CalT16, CalT17, CalT18, CalT19, CalT20, CalT21, CalT22, CalT23, CalT24, CalT25, CalT26, CalT27, CalT28, CalT29, CalT30, CalT31, CalT32, CalT33, CalT34, CalT35, CalT36, CalT37, CalT38, CalT39, CalT40, CalT41];
  Faint := ThemeBrush(Self, Resources, 'AccentFaint');
  Soft := ThemeBrush(Self, Resources, 'AccentSoft');
  Strong := ThemeBrush(Self, Resources, 'Accent');
  Empty := ThemeBrush(Self, Resources, 'Ink08');
  Ring := ThemeBrush(Self, Resources, 'TextBrush');
  Clear := ThemeBrush(Self, Resources, 'LineBrush');
  OnAccent := ThemeBrush(Self, Resources, 'OnAccent');
  Ink := ThemeBrush(Self, Resources, 'TextBrush');
  FaintInk := ThemeBrush(Self, Resources, 'FaintBrush');
  First := DayOfTheWeek(StartOfTheMonth(Date)) - 1;   // 0 Monday
  Last := DaysInMonth(Date);
  Today := DayOf(Date);
  Top := 1;
  for I := 1 to Today do
    Top := Max(Top, FDayAmounts[I]);
  for I := 0 to High(Cells) do
  begin
    Day := I - First + 1;
    if (Day < 1) or (Day > Last) then
    begin
      Cells[I].Opacity := 0;
      Continue;
    end;
    Cells[I].Opacity := 1;
    Texts[I].Text := IntToStr(Day);
    Cells[I].BorderThickness := RADWinUI.Framework.Thickness(0);
    if Day > Today then
    begin
      Cells[I].Background := Clear;
      Texts[I].Foreground := FaintInk;
    end
    else if FDayAmounts[Day] >= Top * 0.75 then
    begin
      Cells[I].Background := Strong;
      Texts[I].Foreground := OnAccent;
    end
    else if FDayAmounts[Day] >= Top * 0.4 then
    begin
      Cells[I].Background := Soft;
      Texts[I].Foreground := Ink;
    end
    else if FDayAmounts[Day] > 0 then
    begin
      Cells[I].Background := Faint;
      Texts[I].Foreground := Ink;
    end
    else
    begin
      Cells[I].Background := Empty;
      Texts[I].Foreground := FaintInk;
    end;
    if Day = Today then
    begin
      Cells[I].BorderBrush := Ring;
      Cells[I].BorderThickness := RADWinUI.Framework.Thickness(1.5);
    end;
  end;
end;

// The numbers count up from zero when the page opens. Focus mode hides the money.
procedure THomePage.ShowNumbers;
var
  Counts, Monies, Shares: TArray<TWinUITextBlock>;
  Stage: TStage;
  P: Double;
begin
  P := Ease(FProgress);
  Shares := [Share0, Share1, Share2, Share3, Share4];
  Counts := [Count0, Count1, Count2, Count3, Count4];
  Monies := [Money0, Money1, Money2, Money3, Money4];
  for Stage := Low(TStage) to High(TStage) do
  begin
    Counts[Ord(Stage)].Text := IntToStr(Round(Sales.Stages[Stage].Count * P));
    if FHidden then
      Monies[Ord(Stage)].Text := Hidden
    else
      Monies[Ord(Stage)].Text := Money(Sales.Stages[Stage].Value, True);
    if Stage > TStage.Lead then
      Shares[Ord(Stage)].Text := Format('%d%% of %s', [Round(100 * Sales.Stages[Stage].Count /
        Sales.Stages[Pred(Stage)].Count), StageNames[Pred(Stage)]]);
  end;
  if FHidden then
  begin
    GoalValue.Text := '$' + Hidden;
    ForecastValue.Opacity := 0;
    PaceValue.Opacity := 0;
  end
  else
  begin
    GoalValue.Text := Money(Sales.GoalReached * P);
    ForecastValue.Opacity := 1;
    PaceValue.Opacity := 1;
  end;
  PlaceGoal;
end;

procedure THomePage.CountTick(Sender: TObject);
begin
  FProgress := FCountClock.ElapsedMilliseconds / CountTime;
  if FProgress >= 1 then
  begin
    FProgress := 1;
    FCountTimer.Enabled := False;
  end;
  ShowNumbers;
end;

procedure THomePage.Animate;
var
  Parts: TArray<TWinUIObject>;
  I: Integer;
begin
  if not Motion then
  begin
    FProgress := 1;
    ShowNumbers;
    Exit;
  end;
  Parts := [Header, PipelineCard, AskCard, GoalCard, DecisionsPanel];
  for I := 0 to High(Parts) do
    TWinUIMotion.Enter(Parts[I], 30 + I * 70, 520, 22);
  Parts := [Stage0, Stage1, Stage2, Stage3, Stage4];
  for I := 0 to High(Parts) do
    TWinUIMotion.Enter(Parts[I], 160 + I * 60, 480, 12);
  TWinUIMotion.Grow(Funnel, False, 260, 1100);
  TWinUIMotion.Grow(FunnelEdge, False, 260, 1100);
  TWinUIMotion.Grow(GoalFill, False, 420, 1000);
  TWinUIMotion.Pulse(AskOrb, 1.15);
  FProgress := 0;
  ShowNumbers;
  FCountClock := TStopwatch.StartNew;
  FCountTimer.Enabled := True;
end;

{ The funnel }

procedure THomePage.FunnelSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
begin
  DrawFunnel;
end;

// Five stages side by side. Each holds its height around its middle and flows into the
// next with a smooth S, like liquid through a narrowing pipe. The tail after Won stays thin.
procedure THomePage.DrawFunnel;
var
  Width, Segment, X, Pos, T, H, Mid: Double;
  Heights: array[0..4] of Double;
  Stage: TStage;
  Shape, Edge: IVector_Point;
  Tops: TArray<TWinUIPoint>;
  I, Index: Integer;
  Marks: TArray<TWinUIRectangle>;
begin
  Width := FunnelHost.ActualWidth;
  if Width < 10 then
    Exit;
  Segment := Width / 5;
  Mid := FunnelHeight * 0.52;
  for Stage := Low(TStage) to High(TStage) do
    Heights[Ord(Stage)] := Max(10, FunnelHeight * 0.9 * Power(Sales.Stages[Stage].Count / Sales.Stages[TStage.Lead].Count, 0.55));
  Tops := [];
  X := 0;
  while X <= Width + 0.1 do
  begin
    Pos := X / Segment - 0.5;
    if Pos <= 0 then
      H := Heights[0]
    else if Pos >= 4 then
      H := Heights[4]
    else
    begin
      Index := Trunc(Pos);
      T := SmoothStep((Pos - Index - 0.2) / 0.6);
      H := Heights[Index] + (Heights[Index + 1] - Heights[Index]) * T;
    end;
    Tops := Tops + [Point(X, Mid - H / 2)];
    // The bottom mirrors the top, a little flatter, so the shape sits on the card
    X := X + 4;
  end;
  Shape := Funnel.Points;
  Shape.Clear;
  Edge := FunnelEdge.Points;
  Edge.Clear;
  for I := 0 to High(Tops) do
  begin
    Shape.Append(Tops[I]);
    Edge.Append(Tops[I]);
  end;
  for I := High(Tops) downto 0 do
    Shape.Append(Point(Tops[I].X, Mid + (Mid - Tops[I].Y) * 0.92));
  Marks := [Mark1, Mark2, Mark3, Mark4];
  for I := 0 to High(Marks) do
  begin
    Marks[I].Height := FunnelHeight;
    Marks[I].Margin := RADWinUI.Framework.Thickness(Segment * (I + 1), 0, 0, 0);
  end;
end;

{ The goal bar }

procedure THomePage.GoalTrackSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
begin
  PlaceGoal;
end;

procedure THomePage.PlaceGoal;
var
  Width, X: Double;
begin
  Width := GoalTrack.ActualWidth;
  if Width < 10 then
    Exit;
  GoalFill.Width := Max(10, Width * Sales.GoalReached / Sales.GoalTarget * Ease(FProgress));
  X := Width * Sales.GoalExpected / Sales.GoalTarget;
  ExpectedTick.Margin := RADWinUI.Framework.Thickness(X - 1, -4, 0, 0);
  ExpectedText.Margin := RADWinUI.Framework.Thickness(EnsureRange(X - 42, 0, Width - 90), 0, 0, 0);
end;

{ Buttons }

procedure THomePage.FocusClick(Sender: TObject);
begin
  FHidden := not FHidden;
  if FHidden then
    FocusGlyph.Glyph := #$ED1A
  else
    FocusGlyph.Glyph := #$E890;
  ShowNumbers;
end;

procedure THomePage.ExportClick(Sender: TObject);
var
  Lines: TStringList;
  Stage: TStage;
  Day: Integer;
  Path: string;
begin
  Lines := TStringList.Create;
  try
    Lines.Add('Stage,Deals,Value');
    for Stage := Low(TStage) to High(TStage) do
      Lines.Add(Format('%s,%d,%s', [StageNames[Stage], Sales.Stages[Stage].Count,
        CurrToStrF(Sales.Stages[Stage].Value, ffFixed, 0, EN)]));
    Lines.Add('');
    Lines.Add('Day,Invoiced');
    for Day := 1 to DayOf(Date) do
      Lines.Add(Format('%s,%s', [FormatDateTime('yyyy-mm-dd', StartOfTheMonth(Date) + Day - 1),
        CurrToStrF(FDayAmounts[Day], ffFixed, 0, EN)]));
    Path := TPath.Combine(TPath.GetDocumentsPath, 'Prism-' + FormatDateTime('yyyy-mm', Date) + '.csv');
    Lines.SaveToFile(Path);
  finally
    Lines.Free;
  end;
  ShowMessage('The month was saved to ' + Path);
end;

procedure THomePage.NewDealClick(Sender: TObject);
begin
  PrismWindow.ShowPage(5, 'new');
end;

{ The assistant }

procedure THomePage.AskClick(Sender: TObject);
begin
  if Trim(AskBox.Text) <> '' then
    Ask(Trim(AskBox.Text))
  else
    Ask(Questions[0]);
end;

procedure THomePage.AskKeyDown(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
begin
  if E.Key = TWinUIVirtualKey.Enter then
  begin
    E.Handled := True;
    AskClick(Sender);
  end;
end;

procedure THomePage.ChipClick(Sender: TObject);
begin
  Ask(Questions[EnsureRange(StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0), 0, High(Questions))]);
end;

procedure THomePage.CloseAnswerClick(Sender: TObject);
begin
  FTypeTimer.Enabled := False;
  if Motion then
    TWinUIMotion.Leave(AnswerPanel, 180, -6);
  AnswerPanel.Visibility := TWinUIVisibility.Collapsed;
end;

procedure THomePage.Ask(const AQuestion: string);
begin
  AnswerQuestion.Text := AQuestion;
  FAnswer := AnswerTo(AQuestion);
  FTyped := 0;
  AnswerText.Text := '';
  AskBox.Text := '';
  AnswerPanel.Visibility := TWinUIVisibility.Visible;
  if Motion then
  begin
    TWinUIMotion.Enter(AnswerPanel, 0, 360, -8);
    TWinUIMotion.Pulse(AskOrb, 1.2);
    FTypeTimer.Enabled := True;
  end
  else
    AnswerText.Text := FAnswer;
end;

procedure THomePage.TypeTick(Sender: TObject);
begin
  Inc(FTyped, 3);
  if FTyped >= Length(FAnswer) then
  begin
    FTyped := Length(FAnswer);
    FTypeTimer.Enabled := False;
  end;
  AnswerText.Text := Copy(FAnswer, 1, FTyped);
end;

// Answers from the numbers on the board. A real app would send the question and the
// pipeline to a language model; this one reads its own data, so it works offline.
function THomePage.AnswerTo(const AQuestion: string): string;
var
  Q: string;
  Deal, Biggest: TDeal;
  Stuck: TArray<string>;
  StuckValue: Currency;
  Event: TEvent;
  Day: TArray<string>;
  Gap: Currency;
begin
  Q := LowerCase(AQuestion);
  if (Pos('goal', Q) > 0) or (Pos('month', Q) > 0) or (Pos('target', Q) > 0) then
  begin
    Gap := Sales.GoalTarget - Sales.GoalReached;
    Exit(Format('You have invoiced %s of %s (%.1f%%). You are %s ahead of where the month should be today. ' +
      'At this pace you land near %s by the %s. Closing the three hot deals in Negotiation would cover %s of the %s still open.',
      [Money(Sales.GoalReached), Money(Sales.GoalTarget), 100 * Sales.GoalReached / Sales.GoalTarget,
      Money(Sales.GoalReached - Sales.GoalExpected, True), Money(Sales.GoalReached / DayOf(Date) * DaysInMonth(Date) * 0.96, True),
      IntToStr(DaysInMonth(Date)) + Ordinal(DaysInMonth(Date)), Money(Sales.StageValue(TStage.Negotiation), True),
      Money(Gap, True)], EN));
  end;
  if (Pos('day', Q) > 0) or (Pos('today', Q) > 0) or (Pos('agenda', Q) > 0) then
  begin
    Day := [];
    for Event in Sales.Events do
      if Trunc(Event.Day) = Trunc(StartOfTheWeek(Date) + Min(DayOfTheWeek(Date) - 1, 4)) then
        Day := Day + [Event.Time + ' ' + Event.Title];
    if Length(Day) = 0 then
      Day := ['10:30 Proposal walkthrough with Mariana Reyes'];
    Exit('On your calendar: ' + string.Join(', ', Day) + '. ' +
      Format('%d conversations wait for a reply, Mariana Reyes first: she asked for the revised proposal today.',
      [Sales.UnreadCount]));
  end;
  if (Pos('call', Q) > 0) or (Pos('first', Q) > 0) or (Pos('who', Q) > 0) then
  begin
    Biggest := nil;
    for Deal in Sales.Deals do
      if (Deal.Temperature = TTemperature.Hot) and (Deal.Stage in [TStage.Proposal, TStage.Negotiation]) and
        ((Biggest = nil) or (Deal.Amount > Biggest.Amount)) then
        Biggest := Deal;
    if Biggest <> nil then
      Exit(Format('Call %s first: "%s" is worth %s, it is hot and in %s, and it closes on %s. ' +
        'Then Shorebrook Ltd., who wait for your answer on the discount.',
        [Biggest.Company, Biggest.Title, Money(Biggest.Amount), StageNames[Biggest.Stage], Biggest.CloseText]));
  end;
  // Anything else: the deals that have not moved
  Stuck := [];
  StuckValue := 0;
  for Deal in Sales.Deals do
    if (Deal.Stage in [TStage.Lead, TStage.Qualified]) and (Deal.Temperature = TTemperature.Cold) then
    begin
      Stuck := Stuck + [Format('%s (%s, %s)', [Deal.Company, Deal.Title, Money(Deal.Amount, True)])];
      StuckValue := StuckValue + Deal.Amount;
    end;
  Result := Format('%d deals have not moved for two weeks: %s. Together they hold %s. ' +
    'A short check-in this week and a clear next step on each would bring them back.',
    [Length(Stuck), string.Join('; ', Stuck), Money(StuckValue, True)]);
end;

end.
