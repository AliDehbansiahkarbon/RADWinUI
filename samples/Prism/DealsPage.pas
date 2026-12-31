unit DealsPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  PrismData,
  DealsPage.Xaml;

type
  TDealsPage = class(TDealsPageBase)   // generated from DealsPage.xaml
  private
    FColumns: array[0..3] of TWinUIBindableList<TDeal>;
    FNewCount: Integer;
    procedure Fill;
    function Matches(ADeal: TDeal): Boolean;
    procedure AddDeal;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure NewDealClick(Sender: TObject);
    procedure FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
    procedure OwnerChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
  end;

implementation

uses
  System.Math,
  System.DateUtils,
  RADWinUI.Motion,
  PrismTheme;

const
  Owners: array[0..3] of string = ('', 'ND', 'CM', 'JK');

constructor TDealsPage.Create;
var
  I: Integer;
  Lists: TArray<TWinUIItemsControl>;
begin
  inherited;
  ApplyLook(Resources);
  Lists := [List0, List1, List2, List3];
  for I := 0 to 3 do
  begin
    FColumns[I] := TWinUIBindableList<TDeal>.Create(False);
    Lists[I].ItemsSource := FColumns[I];
  end;
end;

destructor TDealsPage.Destroy;
var
  I: Integer;
begin
  inherited;
  for I := 0 to 3 do
    FColumns[I].Free;
end;

procedure TDealsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
var
  Parts: TArray<TWinUIObject>;
  I: Integer;
begin
  Fill;
  if Motion then
  begin
    Parts := [Header, FilterBar, Column0, Column1, Column2, Column3];
    for I := 0 to High(Parts) do
      TWinUIMotion.Enter(Parts[I], 30 + I * 60, 500, 20);
  end;
  if AArgs.Parameter.AsString = 'new' then
    AddDeal;
end;

function TDealsPage.Matches(ADeal: TDeal): Boolean;
var
  Text: string;
begin
  Text := LowerCase(Trim(FilterBox.Text));
  Result := (Text = '') or (Pos(Text, LowerCase(ADeal.Title + ' ' + ADeal.Company)) > 0);
  if Result and (OwnerBox.SelectedIndex > 0) then
    Result := ADeal.Owner = Owners[OwnerBox.SelectedIndex];
  if Result and (TemperatureBox.SelectedIndex > 0) then
    Result := Ord(ADeal.Temperature) = 3 - TemperatureBox.SelectedIndex;
end;

procedure TDealsPage.Fill;
var
  Stage: TStage;
  Deal: TDeal;
  Counts: TArray<TWinUITextBlock>;
  Values: TArray<TWinUITextBlock>;
  Total: Currency;
  Open: Integer;
begin
  Counts := [ColumnCount0, ColumnCount1, ColumnCount2, ColumnCount3];
  Values := [ColumnValue0, ColumnValue1, ColumnValue2, ColumnValue3];
  Open := 0;
  for Stage := TStage.Lead to TStage.Negotiation do
  begin
    FColumns[Ord(Stage)].Clear;
    Total := 0;
    for Deal in Sales.DealsIn(Stage) do
      if Matches(Deal) then
      begin
        FColumns[Ord(Stage)].Add(Deal);
        Total := Total + Deal.Amount;
      end;
    Inc(Open, FColumns[Ord(Stage)].Count);
    Counts[Ord(Stage)].Text := IntToStr(FColumns[Ord(Stage)].Count);
    Values[Ord(Stage)].Text := Format('%s - %d%% chance', [Money(Total, True), StageChance[Stage]]);
  end;
  SummaryText.Text := Format('%d open deals - %s in the pipeline - weighted forecast %s',
    [Open, Money(Sales.OpenValue, True), Money(Sales.WeightedForecast, True)]);
end;

procedure TDealsPage.FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
begin
  Fill;
end;

procedure TDealsPage.OwnerChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
begin
  Fill;
end;

procedure TDealsPage.NewDealClick(Sender: TObject);
begin
  AddDeal;
end;

// A new lead lands at the top of the first column, sliding in
procedure TDealsPage.AddDeal;
const
  Titles: array[0..3] of string = ('Starter plan - 10 seats', 'Support add-on', 'Annual plan - 25 seats', 'Data migration');
  Companies: array[0..3] of string = ('Orchid Studio', 'Bluefin Labs', 'Granite Works', 'Lumen Health');
var
  Deal: TDeal;
begin
  Deal := TDeal.Create(Titles[FNewCount mod 4], Companies[FNewCount mod 4], 'ND', 12000 + 7000 * (FNewCount mod 4),
    TStage.Lead, TTemperature.Warm, Date + 21 + FNewCount, 4);
  Inc(FNewCount);
  Sales.Deals.Insert(0, Deal);
  FilterBox.Text := '';
  Fill;
  if Motion then
    TWinUIMotion.Pulse(Column0, 1.02);
end;

end.
