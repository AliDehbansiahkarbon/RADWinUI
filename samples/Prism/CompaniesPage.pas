unit CompaniesPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  PrismData,
  CompaniesPage.Xaml;

type
  TCompaniesPage = class(TCompaniesPageBase)   // generated from CompaniesPage.xaml
  private
    FCompanies: TWinUIBindableList<TCompany>;
    procedure Fill;
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
  end;

implementation

uses
  RADWinUI.Motion,
  PrismTheme;

constructor TCompaniesPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  FCompanies := TWinUIBindableList<TCompany>.Create(False);
  CompanyList.ItemsSource := FCompanies;
end;

destructor TCompaniesPage.Destroy;
begin
  inherited;
  FCompanies.Free;
end;

procedure TCompaniesPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
var
  Search: string;
begin
  Search := AArgs.Parameter.AsString;
  if Search.StartsWith('search:') then
    FilterBox.Text := Copy(Search, 8, MaxInt);
  Fill;
  if Motion then
  begin
    TWinUIMotion.Enter(Header, 30, 460, 20);
    TWinUIMotion.Enter(Totals, 100, 500, 22);
  end;
end;

procedure TCompaniesPage.Fill;
var
  Text: string;
  Company: TCompany;
  Total: Currency;
  Healthy, Watch, Risk: Integer;
begin
  Text := LowerCase(Trim(FilterBox.Text));
  FCompanies.Clear;
  Total := 0;
  Healthy := 0;
  Watch := 0;
  Risk := 0;
  for Company in Sales.Companies do
  begin
    Total := Total + Company.Revenue;
    if Company.HealthScore >= 75 then
      Inc(Healthy)
    else if Company.HealthScore >= 50 then
      Inc(Watch)
    else
      Inc(Risk);
    if (Text = '') or (Pos(Text, LowerCase(Company.Name + ' ' + Company.Industry + ' ' + Company.City)) > 0) then
      FCompanies.Add(Company);
  end;
  CountText.Text := Format('%d accounts - %s revenue', [Sales.Companies.Count, Money(Total, True)]);
  HealthyCount.Text := IntToStr(Healthy);
  WatchCount.Text := IntToStr(Watch);
  RiskCount.Text := IntToStr(Risk);
end;

procedure TCompaniesPage.FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
begin
  Fill;
end;

end.
