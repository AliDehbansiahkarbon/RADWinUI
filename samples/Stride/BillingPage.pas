unit BillingPage;

interface

uses
  System.SysUtils,
  System.UITypes,
  System.Generics.Collections,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  RADWinUI.Dialogs,
  ClinicData,
  BillingPage.Xaml;

type
  TBillingPage = class(TBillingPageBase)   // generated from BillingPage.xaml
  private
    FView: TWinUIBindableList<TInvoice>;
    FPayers: TWinUIBindableList<TShareRow>;
    FFilter: string;
    FSaveDialog: TWinUISaveDialog;
    procedure Fill;
    procedure FillMonths;
    procedure FillPayers;
    procedure ApplyFilter;
    procedure ExportTo(const AFileName: string);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure FilterClick(Sender: TObject);
    procedure InvoiceClick(Sender: TObject; E: TWinUIItemClickEventArgs);
    procedure ExportClick(Sender: TObject);
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  System.IOUtils,
  RADWinUI.Abi,
  RADWinUI.Motion,
  ClinicTheme,
  MainWindow;

const
  Filters: array[0..3] of string = ('all', 'pending', 'overdue', 'paid');
  ChartHeight = 150;

procedure SetChecked(AButton: TWinUIToggleButton; AValue: Boolean);
begin
  AButton.IsChecked := PropertyValue.CreateBoolean(AValue) as IReference_Boolean;
end;

constructor TBillingPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  FView := TWinUIBindableList<TInvoice>.Create(False);
  FPayers := TWinUIBindableList<TShareRow>.Create(True);
  InvoiceList.ItemsSource := FView;
  PayerList.ItemsSource := FPayers;
  FFilter := 'pending';
end;

destructor TBillingPage.Destroy;
begin
  inherited;
  FView.Free;
  FPayers.Free;
  FSaveDialog.Free;
end;

procedure TBillingPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
var
  Bars: TArray<TWinUIObject>;
  I: Integer;
begin
  Fill;
  ApplyFilter;
  if not Motion then
    Exit;
  TWinUIMotion.Enter(Header, 30, 460, 20);
  TWinUIMotion.Enter(InvoicedCard, 90, 480, 22);
  TWinUIMotion.Enter(OpenCard, 140, 480, 22);
  TWinUIMotion.Enter(MonthsCard, 150, 480, 22);
  TWinUIMotion.Enter(PayersCard, 210, 480, 22);
  TWinUIMotion.Enter(ListCard, 270, 520, 26);
  Bars := [MBar0, MBar1, MBar2, MBar3, MBar4, MBar5];
  for I := 0 to High(Bars) do
    TWinUIMotion.Grow(Bars[I], True, 380 + I * 70, 620);
end;

procedure TBillingPage.Fill;
var
  Month: TDate;
  Invoiced, Open: Currency;
  Count, I: Integer;
  Inv: TInvoice;
begin
  Month := StartOfTheMonth(Date);
  Invoiced := 0;
  Open := 0;
  Count := 0;
  for I := 0 to Clinic.Invoices.Count - 1 do
  begin
    Inv := Clinic.Invoices[I];
    if Inv.Date >= Month then
    begin
      Invoiced := Invoiced + Inv.Amount;
      Inc(Count);
    end;
    if not Inv.IsPaid then
      Open := Open + Inv.Amount;
  end;
  InvoicedValue.Text := Money(Invoiced);
  OpenValue.Text := Money(Open);
  SummaryText.Text := Format('%s so far: %d invoices', [FormatDateTime('mmmm', Date, EN), Count]);
  FillMonths;
  FillPayers;
end;

// Six months of revenue, this month last and white hot
procedure TBillingPage.FillMonths;
var
  Bars: TArray<TWinUIBorder>;
  Values, Names: TArray<TWinUITextBlock>;
  Sums: array[0..5] of Currency;
  Month: TDate;
  Top, Total: Double;
  I, M: Integer;
  Inv: TInvoice;
begin
  Bars := [MBar0, MBar1, MBar2, MBar3, MBar4, MBar5];
  Values := [MVal0, MVal1, MVal2, MVal3, MVal4, MVal5];
  Names := [MDay0, MDay1, MDay2, MDay3, MDay4, MDay5];
  Month := StartOfTheMonth(IncMonth(Date, -5));
  for M := 0 to 5 do
    Sums[M] := 0;
  for I := 0 to Clinic.Invoices.Count - 1 do
  begin
    Inv := Clinic.Invoices[I];
    if Inv.Date < Month then
      Continue;
    M := (YearOf(Inv.Date) - YearOf(Month)) * 12 + MonthOf(Inv.Date) - MonthOf(Month);
    if (M >= 0) and (M <= 5) then
      Sums[M] := Sums[M] + Inv.Amount;
  end;
  Top := 1;
  Total := 0;
  for M := 0 to 5 do
  begin
    Top := Max(Top, Sums[M]);
    Total := Total + Sums[M];
  end;
  for M := 0 to 5 do
  begin
    Bars[M].Height := Max(10, ChartHeight * Sums[M] / Top);
    Values[M].Text := Format('$%.1fk', [Sums[M] / 1000], EN);
    if M = 5 then
      Names[M].Text := 'This month'
    else
      Names[M].Text := FormatDateTime('mmm', IncMonth(Month, M), EN);
  end;
  MonthsHint.Text := Format('Six months, %s', [Money(Total)]);
  // Compare whole months only: the current one is not over yet
  if Sums[0] > 0 then
    GrowthText.Text := Format('%s since %s', [PercentChange((Sums[4] - Sums[0]) / Sums[0] * 100),
      FormatDateTime('mmmm', Month, EN)])
  else
    GrowthText.Text := 'Growing';
end;

procedure TBillingPage.FillPayers;
var
  Sums: TDictionary<string, Currency>;
  Names: TArray<string>;
  Month: TDate;
  Total: Double;
  Value: Currency;
  I, J: Integer;
  Inv: TInvoice;
  Name: string;
begin
  Month := StartOfTheMonth(Date);
  Sums := TDictionary<string, Currency>.Create;
  try
    Total := 0;
    for I := 0 to Clinic.Invoices.Count - 1 do
    begin
      Inv := Clinic.Invoices[I];
      if Inv.Date < Month then
        Continue;
      if not Sums.TryGetValue(Inv.Payer, Value) then
        Value := 0;
      Sums.AddOrSetValue(Inv.Payer, Value + Inv.Amount);
      Total := Total + Inv.Amount;
    end;
    // Largest payer first
    Names := Sums.Keys.ToArray;
    for I := 0 to High(Names) - 1 do
      for J := I + 1 to High(Names) do
        if Sums[Names[J]] > Sums[Names[I]] then
        begin
          Name := Names[I];
          Names[I] := Names[J];
          Names[J] := Name;
        end;
    FPayers.Clear;
    for Name in Names do
      FPayers.Add(TShareRow.Create(Name, Money(Sums[Name]), 100 * Sums[Name] / Max(1, Total)));
  finally
    Sums.Free;
  end;
end;

procedure TBillingPage.ApplyFilter;
var
  Chips: TArray<TWinUIToggleButton>;
  I: Integer;
  Inv: TInvoice;
  Match: Boolean;
begin
  Chips := [Filter0, Filter1, Filter2, Filter3];
  for I := 0 to 3 do
    SetChecked(Chips[I], Filters[I] = FFilter);
  FView.Clear;
  // Newest first
  for I := Clinic.Invoices.Count - 1 downto 0 do
  begin
    Inv := Clinic.Invoices[I];
    if FFilter = 'pending' then
      Match := Inv.IsPending
    else if FFilter = 'overdue' then
      Match := Inv.IsOverdue
    else if FFilter = 'paid' then
      Match := Inv.IsPaid
    else
      Match := True;
    if Match then
      FView.Add(Inv);
  end;
end;

procedure TBillingPage.FilterClick(Sender: TObject);
begin
  FFilter := (Sender as TWinUIFrameworkElement).Tag.AsString;
  ApplyFilter;
  if Motion then
    TWinUIMotion.Enter(InvoiceList, 0, 360, 12);
end;

procedure TBillingPage.InvoiceClick(Sender: TObject; E: TWinUIItemClickEventArgs);
var
  Clicked: IInterface;
  Inv: TInvoice;
  I: Integer;
begin
  Clicked := E.ClickedItem.Obj as IInterface;
  Inv := nil;
  for I := 0 to FView.Count - 1 do
    if (FView.BindableAt(I) as IInterface) = Clicked then
      Inv := FView[I];
  if Inv = nil then
    Exit;
  case Inv.Status of
    TInvoiceStatus.Pending:
      MessageDlg(Format('Record the payment of %s from %s for %s?', [Inv.AmountText, Inv.Payer, Inv.NumberText]),
        mtConfirmation, mbYesNo,
        procedure(AResult: TModalResult)
        begin
          if AResult <> mrYes then
            Exit;
          Inv.Status := TInvoiceStatus.Paid;
          Clinic.Invoices.ItemChanged(Inv);
          StrideWindow.Notify(MakeInitials(Inv.PatientName), 'Payment recorded',
            Format('%s, %s from %s', [Inv.NumberText, Inv.AmountText, Inv.Payer]));
          Fill;
          ApplyFilter;
        end);
    TInvoiceStatus.Overdue:
      MessageDlg(Format('%s is overdue. Send a reminder to %s?', [Inv.NumberText, Inv.Payer]), mtWarning, mbYesNo,
        procedure(AResult: TModalResult)
        begin
          if AResult = mrYes then
            StrideWindow.Notify(MakeInitials(Inv.PatientName), 'Reminder sent',
              Format('%s, %s to %s', [Inv.NumberText, Inv.AmountText, Inv.Payer]));
        end);
  else
    ShowMessageFmt('%s was paid by %s: %s.', [Inv.NumberText, Inv.Payer, Inv.AmountText]);
  end;
end;

procedure TBillingPage.ExportClick(Sender: TObject);
begin
  if FSaveDialog = nil then
  begin
    FSaveDialog := TWinUISaveDialog.Create;
    FSaveDialog.Title := 'Export invoices';
    FSaveDialog.Filter := 'CSV files (*.csv)|*.csv';
    FSaveDialog.DefaultExt := 'csv';
    FSaveDialog.FileName := 'Stride invoices.csv';
  end;
  FSaveDialog.Execute(
    procedure(AOk: Boolean)
    begin
      if AOk then
        ExportTo(FSaveDialog.FileName);
    end);
end;

procedure TBillingPage.ExportTo(const AFileName: string);
var
  Lines: TStringBuilder;
  I: Integer;
  Inv: TInvoice;
begin
  Lines := TStringBuilder.Create;
  try
    Lines.AppendLine('Number,Patient,Treatment,Payer,Date,Amount,Status');
    for I := 0 to FView.Count - 1 do
    begin
      Inv := FView[I];
      Lines.AppendLine(Format('%s,"%s","%s","%s",%s,%s,%s', [Inv.NumberText, Inv.PatientName, Inv.What, Inv.Payer,
        FormatDateTime('yyyy-mm-dd', Inv.Date), CurrToStrF(Inv.Amount, ffFixed, 2, TFormatSettings.Invariant),
        Inv.StatusText]));
    end;
    TFile.WriteAllText(AFileName, Lines.ToString, TEncoding.UTF8);
  finally
    Lines.Free;
  end;
  StrideWindow.Notify('', Format('%d invoices exported', [FView.Count]), ExtractFileName(AFileName));
end;

end.
