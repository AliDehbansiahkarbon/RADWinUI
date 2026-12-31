unit ReportsPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Pages,
  PrismData,
  ReportsPage.Xaml;

type
  TReportsPage = class(TReportsPageBase)   // generated from ReportsPage.xaml
  private
    procedure Fill;
    procedure DrawRing(AShare: Double);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  RADWinUI.Abi,
  RADWinUI.Motion,
  PrismTheme;

const
  RingSize = 190;
  RingThickness = 16;
  WonPerMonth: array[0..11] of Integer = (6, 7, 9, 8, 10, 11, 9, 12, 11, 14, 13, 12);

function Point(AX, AY: Double): TWinUIPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

constructor TReportsPage.Create;
begin
  inherited;
  ApplyLook(Resources);
end;

procedure TReportsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
var
  Parts: TArray<TWinUIObject>;
  I: Integer;
begin
  Fill;
  if Motion then
  begin
    Parts := [Header, RateCard, BarsCard, TeamCard];
    for I := 0 to High(Parts) do
      TWinUIMotion.Enter(Parts[I], 30 + I * 70, 500, 22);
    Parts := [Bar0, Bar1, Bar2, Bar3, Bar4, Bar5, Bar6, Bar7, Bar8, Bar9, Bar10, Bar11];
    for I := 0 to High(Parts) do
      TWinUIMotion.Grow(Parts[I], True, 300 + I * 50, 650);
    Parts := [LeaderBar0, LeaderBar1, LeaderBar2];
    for I := 0 to High(Parts) do
      TWinUIMotion.Grow(Parts[I], False, 500 + I * 90, 800);
    TWinUIMotion.Sweep(Ring, -120, 300, 900);
  end;
end;

procedure TReportsPage.Fill;
var
  Bars: TArray<TWinUIBorder>;
  Values, Months: TArray<TWinUITextBlock>;
  I, Top, Best, Total: Integer;
begin
  Bars := [Bar0, Bar1, Bar2, Bar3, Bar4, Bar5, Bar6, Bar7, Bar8, Bar9, Bar10, Bar11];
  Values := [BarValue0, BarValue1, BarValue2, BarValue3, BarValue4, BarValue5, BarValue6, BarValue7, BarValue8,
    BarValue9, BarValue10, BarValue11];
  Months := [BarMonth0, BarMonth1, BarMonth2, BarMonth3, BarMonth4, BarMonth5, BarMonth6, BarMonth7, BarMonth8,
    BarMonth9, BarMonth10, BarMonth11];
  Top := MaxIntValue(WonPerMonth);
  Best := 0;
  Total := 0;
  // The last twelve months, this one last
  for I := 0 to 11 do
  begin
    Bars[I].Height := Max(8, 180 * WonPerMonth[I] / Top);
    Values[I].Text := IntToStr(WonPerMonth[I]);
    Months[I].Text := FormatDateTime('mmm', IncMonth(Date, I - 11), EN);
    Inc(Total, WonPerMonth[I]);
    if WonPerMonth[I] > WonPerMonth[Best] then
      Best := I;
  end;
  BarsHint.Text := Format('%d in the last 12 months, best in %s', [Total, FormatDateTime('mmmm', IncMonth(Date, Best - 11), EN)]);
  RateText.Text := '38%';
  DrawRing(0.38);
end;

procedure TReportsPage.DrawRing(AShare: Double);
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

end.
