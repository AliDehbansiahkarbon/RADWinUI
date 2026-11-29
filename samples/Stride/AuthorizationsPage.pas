unit AuthorizationsPage;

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
  AuthorizationsPage.Xaml;

type
  TAuthorizationsPage = class(TAuthorizationsPageBase)   // generated from AuthorizationsPage.xaml
  private
    FView: TWinUIBindableList<TAuthorization>;
    FFilter: string;
    procedure ApplyFilter;
    procedure Fill;
    procedure FillWeeks;
    procedure DrawRing(AShare: Double);
    procedure ClinicChanged(Sender: TObject);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure FilterClick(Sender: TObject);
    procedure AuthClick(Sender: TObject; E: TWinUIItemClickEventArgs);
    procedure RenewAllClick(Sender: TObject);
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  System.Generics.Collections,
  System.Generics.Defaults,
  RADWinUI.Abi,
  RADWinUI.Motion,
  ClinicTheme,
  MainWindow;

const
  Filters: array[0..3] of string = ('expiring', 'sent', 'renewed', 'all');
  ChartHeight = 140;
  RingSize = 176;
  RingThickness = 16;

function Point(AX, AY: Double): TWinUIPoint;
begin
  Result.X := AX;
  Result.Y := AY;
end;

procedure SetChecked(AButton: TWinUIToggleButton; AValue: Boolean);
begin
  AButton.IsChecked := PropertyValue.CreateBoolean(AValue) as IReference_Boolean;
end;

constructor TAuthorizationsPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  FView := TWinUIBindableList<TAuthorization>.Create(False);
  AuthList.ItemsSource := FView;
  FFilter := 'expiring';
  Clinic.Listen(ClinicChanged);
end;

destructor TAuthorizationsPage.Destroy;
begin
  Clinic.Unlisten(ClinicChanged);
  inherited;
  FView.Free;
end;

procedure TAuthorizationsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
var
  Bars: TArray<TWinUIObject>;
  I: Integer;
begin
  Fill;
  ApplyFilter;
  if not Motion then
    Exit;
  TWinUIMotion.Enter(Header, 30, 460, 20);
  TWinUIMotion.Enter(WeeksCard, 90, 480, 22);
  TWinUIMotion.Enter(RenewedCard, 150, 480, 22);
  TWinUIMotion.Enter(ListCard, 210, 520, 26);
  Bars := [WBar0, WBar1, WBar2, WBar3, WBar4, WBar5];
  for I := 0 to High(Bars) do
    TWinUIMotion.Grow(Bars[I], True, 380 + I * 70, 620);
  TWinUIMotion.Sweep(Ring, -120, 420, 900);
end;

procedure TAuthorizationsPage.ClinicChanged(Sender: TObject);
begin
  Fill;
end;

procedure TAuthorizationsPage.Fill;
var
  Renewed, Total, I: Integer;
begin
  SummaryText.Text := Format('%d to renew before %s', [Clinic.ExpiringCount,
    FormatDateTime('mmmm d', EncodeDate(YearOf(Date), 12, 31), EN)]);
  RenewAllButton.IsEnabled := Clinic.ExpiringCount > 0;
  Renewed := 0;
  Total := Clinic.Authorizations.Count;
  for I := 0 to Total - 1 do
    if Clinic.Authorizations[I].IsRenewed then
      Inc(Renewed);
  RenewedPercent.Text := Format('%d%%', [Round(100 * Renewed / Max(1, Total))]);
  RenewedText.Text := Format('%d of %d authorizations', [Renewed, Total]);
  DrawRing(Renewed / Max(1, Total));
  FillWeeks;
end;

// Six weeks from this one: what ends in each and still waits for a renewal request
procedure TAuthorizationsPage.FillWeeks;
var
  Bars: TArray<TWinUIBorder>;
  Values, Days: TArray<TWinUITextBlock>;
  Monday: TDate;
  Counts: array[0..5] of Integer;
  I, W, Top: Integer;
  A: TAuthorization;
begin
  Bars := [WBar0, WBar1, WBar2, WBar3, WBar4, WBar5];
  Values := [WVal0, WVal1, WVal2, WVal3, WVal4, WVal5];
  Days := [WDay0, WDay1, WDay2, WDay3, WDay4, WDay5];
  Monday := StartOfTheWeek(Date);
  for W := 0 to 5 do
    Counts[W] := 0;
  for I := 0 to Clinic.Authorizations.Count - 1 do
  begin
    A := Clinic.Authorizations[I];
    if not A.IsUrgent then
      Continue;
    W := Trunc(A.Expires - Monday) div 7;
    if (W >= 0) and (W <= 5) then
      Inc(Counts[W]);
  end;
  Top := 1;
  for W := 0 to 5 do
    Top := Max(Top, Counts[W]);
  for W := 0 to 5 do
  begin
    Bars[W].Height := Max(6, ChartHeight * Counts[W] / Top);
    if Counts[W] = 0 then
      Bars[W].Opacity := 0.25
    else
      Bars[W].Opacity := 1;
    Values[W].Text := IntToStr(Counts[W]);
    if W = 0 then
      Days[W].Text := 'This week'
    else
      Days[W].Text := FormatDateTime('mmm d', Monday + 7 * W, EN);
  end;
  WeeksTitle.Text := Format('Ending by %s', [FormatDateTime('mmmm d', Monday + 41, EN)]);
  SoonText.Text := Format('%d this week', [Counts[0]]);
end;

procedure TAuthorizationsPage.DrawRing(AShare: Double);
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
  AShare := EnsureRange(AShare, 0.005, 1);
  Steps := Max(2, Round(96 * AShare));
  for I := 0 to Steps do
  begin
    Angle := 2 * Pi * AShare * I / Steps;
    Arc.Append(Point(C + R * Sin(Angle), C - R * Cos(Angle)));
  end;
end;

procedure TAuthorizationsPage.ApplyFilter;
var
  Chips: TArray<TWinUIToggleButton>;
  Sorted: TArray<TAuthorization>;
  I: Integer;
  A: TAuthorization;
  Match: Boolean;
begin
  Chips := [Filter0, Filter1, Filter2, Filter3];
  for I := 0 to 3 do
    SetChecked(Chips[I], Filters[I] = FFilter);
  FView.Clear;
  // The soonest end first
  SetLength(Sorted, Clinic.Authorizations.Count);
  for I := 0 to High(Sorted) do
    Sorted[I] := Clinic.Authorizations[I];
  TArray.Sort<TAuthorization>(Sorted, TComparer<TAuthorization>.Construct(
    function(const ALeft, ARight: TAuthorization): Integer
    begin
      Result := CompareValue(ALeft.Expires, ARight.Expires);
    end));
  for A in Sorted do
  begin
    if FFilter = 'expiring' then
      Match := A.IsUrgent
    else if FFilter = 'sent' then
      Match := A.IsSent
    else if FFilter = 'renewed' then
      Match := A.IsRenewed
    else
      Match := True;
    if Match then
      FView.Add(A);
  end;
  if FView.Count = 0 then
    EmptyText.Visibility := TWinUIVisibility.Visible
  else
    EmptyText.Visibility := TWinUIVisibility.Collapsed;
end;

procedure TAuthorizationsPage.FilterClick(Sender: TObject);
begin
  FFilter := (Sender as TWinUIFrameworkElement).Tag.AsString;
  ApplyFilter;
  if Motion then
    TWinUIMotion.Enter(AuthList, 0, 360, 12);
end;

// The clicked row is the WinRT object XAML sees: compare COM identities
procedure TAuthorizationsPage.AuthClick(Sender: TObject; E: TWinUIItemClickEventArgs);
var
  Clicked: IInterface;
  A: TAuthorization;
  I: Integer;
begin
  Clicked := E.ClickedItem.Obj as IInterface;
  A := nil;
  for I := 0 to FView.Count - 1 do
    if (FView.BindableAt(I) as IInterface) = Clicked then
      A := FView[I];
  if A = nil then
    Exit;
  case A.State of
    TAuthState.Expiring, TAuthState.Open:
      MessageDlg(Format('Ask %s to renew %s for %s? %s, it %s.', [A.Insurer, A.Code, A.PatientName, A.UsageText,
        LowerCase(A.DaysText)]), mtConfirmation, mbYesNo,
        procedure(AResult: TModalResult)
        begin
          if AResult <> mrYes then
            Exit;
          Clinic.Renew(A);
          StrideWindow.Notify(A.Initials, 'Renewal requested', Format('%s, %s', [A.PatientName, A.Insurer]));
          ApplyFilter;
        end);
    TAuthState.Sent:
      MessageDlg(Format('Did %s approve the renewal for %s?', [A.Insurer, A.PatientName]), mtConfirmation, mbYesNo,
        procedure(AResult: TModalResult)
        begin
          if AResult <> mrYes then
            Exit;
          Clinic.Renew(A);
          StrideWindow.Notify(A.Initials, 'Authorization renewed', Format('%s, %s for 90 more days', [A.PatientName, A.Insurer]));
          ApplyFilter;
        end);
  else
    ShowMessageFmt('%s is renewed until %s.', [A.Code, A.ExpiresText]);
  end;
end;

procedure TAuthorizationsPage.RenewAllClick(Sender: TObject);
var
  Count: Integer;
begin
  Count := Clinic.ExpiringCount;
  if Count = 0 then
    Exit;
  MessageDlg(Format('Send %d renewal requests to the insurers now?', [Count]), mtConfirmation, mbYesNo,
    procedure(AResult: TModalResult)
    var
      I: Integer;
    begin
      if AResult <> mrYes then
        Exit;
      for I := 0 to Clinic.Authorizations.Count - 1 do
        if Clinic.Authorizations[I].IsUrgent then
          Clinic.Renew(Clinic.Authorizations[I]);
      StrideWindow.Notify('', Format('%d renewal requests sent', [Count]), 'The insurers answer within two working days');
      FFilter := 'sent';
      ApplyFilter;
    end);
end;

end.
