unit CalendarPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  PrismData,
  CalendarPage.Xaml;

type
  TCalendarPage = class(TCalendarPageBase)   // generated from CalendarPage.xaml
  private
    FNext: TWinUIBindableList<TEvent>;
    FWeek: Integer;   // weeks from this one
    procedure Fill;
    procedure Place;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure LayerSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
    procedure PreviousClick(Sender: TObject);
    procedure TodayClick(Sender: TObject);
    procedure NextClick(Sender: TObject);
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  RADWinUI.Motion,
  PrismTheme;

const
  HourHeight = 56;
  FirstHour = 8;

constructor TCalendarPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  FNext := TWinUIBindableList<TEvent>.Create(False);
  NextList.ItemsSource := FNext;
end;

destructor TCalendarPage.Destroy;
begin
  inherited;
  FNext.Free;
end;

procedure TCalendarPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  Fill;
  if Motion then
  begin
    TWinUIMotion.Enter(Header, 30, 460, 20);
    TWinUIMotion.Enter(WeekCard, 100, 500, 24);
    TWinUIMotion.Enter(NextCard, 170, 520, 26);
  end;
end;

procedure TCalendarPage.Fill;
var
  Names, Numbers: TArray<TWinUITextBlock>;
  Discs: TArray<TWinUIBorder>;
  Monday, Day: TDate;
  I, Count: Integer;
  Event: TEvent;
begin
  Names := [DayName0, DayName1, DayName2, DayName3, DayName4];
  Numbers := [DayNum0, DayNum1, DayNum2, DayNum3, DayNum4];
  Discs := [DayDisc0, DayDisc1, DayDisc2, DayDisc3, DayDisc4];
  Monday := StartOfTheWeek(Date) + 7 * FWeek;
  for I := 0 to 4 do
  begin
    Day := Monday + I;
    Names[I].Text := FormatDateTime('ddd', Day, EN);
    Numbers[I].Text := IntToStr(DayOf(Day));
    if Day = Date then
    begin
      Discs[I].Background := ThemeBrush(Self, Resources, 'Accent');
      Numbers[I].Foreground := ThemeBrush(Self, Resources, 'OnAccent');
    end
    else
    begin
      Discs[I].Background := nil;
      Numbers[I].Foreground := ThemeBrush(Self, Resources, 'TextBrush');
    end;
  end;
  // The sample's events repeat every week, so any week has a plan
  Count := Sales.Events.Count;
  if FWeek = 0 then
    WeekText.Text := Format('This week - %d events', [Count])
  else
    WeekText.Text := Format('Week of %s - %d events', [FormatDateTime('mmmm d', Monday, EN), Count]);
  FNext.Clear;
  for Event in Sales.Events do
    if (FNext.Count < 5) and (Event.Day + Event.StartHour / 24 >= Now) then
      FNext.Add(Event);
  if FNext.Count = 0 then
    for I := 0 to Min(4, Sales.Events.Count - 1) do
      FNext.Add(Sales.Events[I]);
  Place;
end;

// Each event goes in its day's column at its hour; the red line marks the time now
procedure TCalendarPage.Place;
var
  Slots: TArray<TWinUIBorder>;
  Titles, Metas: TArray<TWinUITextBlock>;
  Width, Column, Hour: Double;
  I, DayIndex: Integer;
  Event: TEvent;
begin
  Width := EventLayer.ActualWidth;
  if Width < 10 then
    Exit;
  Column := Width / 5;
  Slots := [Ev0, Ev1, Ev2, Ev3, Ev4, Ev5, Ev6, Ev7, Ev8, Ev9, Ev10, Ev11];
  Titles := [EvTitle0, EvTitle1, EvTitle2, EvTitle3, EvTitle4, EvTitle5, EvTitle6, EvTitle7, EvTitle8, EvTitle9, EvTitle10, EvTitle11];
  Metas := [EvMeta0, EvMeta1, EvMeta2, EvMeta3, EvMeta4, EvMeta5, EvMeta6, EvMeta7, EvMeta8, EvMeta9, EvMeta10, EvMeta11];
  for I := 0 to High(Slots) do
  begin
    if I >= Sales.Events.Count then
    begin
      Slots[I].Visibility := TWinUIVisibility.Collapsed;
      Continue;
    end;
    Event := Sales.Events[I];
    DayIndex := EnsureRange(Trunc(Event.Day - StartOfTheWeek(Event.Day)), 0, 4);
    Slots[I].Visibility := TWinUIVisibility.Visible;
    Slots[I].Width := Column - 8;
    Slots[I].Height := Max(26, Event.Hours * HourHeight - 4);
    Slots[I].Margin := RADWinUI.Framework.Thickness(DayIndex * Column + 4, (Event.StartHour - FirstHour) * HourHeight + 2, 0, 0);
    Titles[I].Text := Event.Title;
    Metas[I].Text := Event.Time + '  ' + Event.Who;
  end;
  Hour := HourOf(Now) + MinuteOf(Now) / 60;
  if (FWeek = 0) and (DayOfTheWeek(Date) <= 5) and (Hour >= FirstHour) and (Hour <= 18) then
  begin
    NowLine.Visibility := TWinUIVisibility.Visible;
    NowLine.Width := Column;
    NowLine.Margin := RADWinUI.Framework.Thickness((DayOfTheWeek(Date) - 1) * Column, (Hour - FirstHour) * HourHeight - 5, 0, 0);
  end
  else
    NowLine.Visibility := TWinUIVisibility.Collapsed;
end;

procedure TCalendarPage.LayerSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
begin
  Place;
end;

procedure TCalendarPage.PreviousClick(Sender: TObject);
begin
  Dec(FWeek);
  Fill;
end;

procedure TCalendarPage.TodayClick(Sender: TObject);
begin
  FWeek := 0;
  Fill;
end;

procedure TCalendarPage.NextClick(Sender: TObject);
begin
  Inc(FWeek);
  Fill;
end;

end.
