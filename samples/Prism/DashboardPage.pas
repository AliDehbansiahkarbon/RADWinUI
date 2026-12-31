unit DashboardPage;

interface

uses
  System.SysUtils,
  System.Diagnostics,
  RADWinUI.Forms,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  PrismData,
  DashboardPage.Xaml;

type
  TDashboardPage = class(TDashboardPageBase)   // generated from DashboardPage.xaml
  private
    FGoals: TWinUIBindableList<TGoal>;
    FMonths: Integer;
    FDrawTimer: TWinUITimer;
    FDrawClock: TStopwatch;
    FReveal: Double;   // 0 to 1, how much of the line is drawn
    procedure DrawChart;
    procedure DrawTick(Sender: TObject);
    procedure ShowRange;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure ChartSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
    procedure RangeClick(Sender: TObject);
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  RADWinUI.Abi,
  RADWinUI.Motion,
  PrismTheme;

const
  DrawTime = 1200;

function Point(AX, AY: Double): TWinUIPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

procedure SetChecked(AButton: TWinUIToggleButton; AValue: Boolean);
begin
  AButton.IsChecked := PropertyValue.CreateBoolean(AValue) as IReference_Boolean;
end;

constructor TDashboardPage.Create;
var
  Goal: TGoal;
begin
  inherited;
  ApplyLook(Resources);
  FGoals := TWinUIBindableList<TGoal>.Create(False);
  for Goal in Sales.Goals do
    FGoals.Add(Goal);
  GoalList.ItemsSource := FGoals;
  FMonths := 12;
  FReveal := 1;
  FDrawTimer := TWinUITimer.Create;
  FDrawTimer.Interval := 15;
  FDrawTimer.OnTimer := DrawTick;
end;

destructor TDashboardPage.Destroy;
begin
  FDrawTimer.Free;
  inherited;
  FGoals.Free;
end;

procedure TDashboardPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
var
  Parts: TArray<TWinUIObject>;
  I: Integer;
begin
  ShowRange;
  if Motion then
  begin
    Parts := [Header, RevenueCard, GoalsCard, SourceCard];
    for I := 0 to High(Parts) do
      TWinUIMotion.Enter(Parts[I], 30 + I * 70, 520, 22);
    Parts := [SourceBar0, SourceBar1, SourceBar2, SourceBar3, SourceBar4];
    for I := 0 to High(Parts) do
      TWinUIMotion.Grow(Parts[I], False, 400 + I * 80, 800);
  end;
end;

procedure TDashboardPage.ShowRange;
var
  Last, First: Currency;
begin
  Last := Sales.Revenue[11];
  First := Sales.Revenue[12 - FMonths];
  MrrValue.Text := Money(Last);
  MrrDelta.Text := Format('+%.1f%% this month', [100 * (Last - Sales.Revenue[10]) / Sales.Revenue[10]], EN);
  FirstMonth.Text := Format('%s - %s', [FormatDateTime('mmmm', IncMonth(Date, -(FMonths - 1)), EN), Money(First, True)]);
  LastMonth.Text := Format('%s - %s', [FormatDateTime('mmmm', Date, EN), Money(Last, True)]);
  CustomersValue.Text := '127';
  ArpuValue.Text := Money(Last / 133);
  ChurnValue.Text := '1.9%';
  SetChecked(RangeYear, FMonths = 12);
  SetChecked(RangeHalf, FMonths = 6);
  SetChecked(RangeQuarter, FMonths = 3);
  if Motion then
  begin
    FReveal := 0;
    FDrawClock := TStopwatch.StartNew;
    FDrawTimer.Enabled := True;
  end;
  DrawChart;
end;

procedure TDashboardPage.RangeClick(Sender: TObject);
begin
  FMonths := StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 12);
  ShowRange;
end;

procedure TDashboardPage.ChartSizeChanged(Sender: TObject; E: TWinUISizeChangedEventArgs);
begin
  DrawChart;
end;

procedure TDashboardPage.DrawTick(Sender: TObject);
begin
  FReveal := FDrawClock.ElapsedMilliseconds / DrawTime;
  if FReveal >= 1 then
  begin
    FReveal := 1;
    FDrawTimer.Enabled := False;
  end;
  DrawChart;
end;

// The line rises from left to right as it is drawn: a smooth curve through the months,
// sampled between them with a cosine ease, and a soft area under it.
procedure TDashboardPage.DrawChart;
var
  Width, Height, Bottom, Top, X, Y, T, Shown: Double;
  LinePoints, AreaPoints: IVector_Point;
  I, Steps, Index: Integer;
  A, B: Double;
  Values: TArray<Double>;
begin
  Width := ChartHost.ActualWidth;
  Height := ChartHost.ActualHeight;
  if (Width < 10) or (Height < 10) then
    Exit;
  SetLength(Values, FMonths);
  for I := 0 to FMonths - 1 do
    Values[I] := Sales.Revenue[12 - FMonths + I];
  Bottom := MinValue(Values) * 0.9;
  Top := MaxValue(Values) * 1.04;
  LinePoints := Line.Points;
  LinePoints.Clear;
  AreaPoints := Area.Points;
  AreaPoints.Clear;
  Steps := 120;
  Shown := 1 - Power(1 - FReveal, 3);
  X := 0;
  Y := Height;
  for I := 0 to Round(Steps * Shown) do
  begin
    T := I / Steps * (FMonths - 1);
    Index := Min(Trunc(T), FMonths - 2);
    A := Values[Index];
    B := Values[Index + 1];
    T := T - Index;
    Y := Height - (A + (B - A) * (1 - Cos(T * Pi)) / 2 - Bottom) / (Top - Bottom) * (Height - 8);
    X := Width * I / Steps;
    LinePoints.Append(Point(X, Y));
    AreaPoints.Append(Point(X, Y));
  end;
  AreaPoints.Append(Point(X, Height));
  AreaPoints.Append(Point(0, Height));
  LastDot.Margin := RADWinUI.Framework.Thickness(X - 6, Y - 6, 0, 0);
  LastDot.Opacity := Ord(FReveal >= 1);
end;

end.
