unit ContactsPage;

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  PrismData,
  ContactsPage.Xaml;

type
  TContactsPage = class(TContactsPageBase)   // generated from ContactsPage.xaml
  private
    FPeople: TWinUIBindableList<TContact>;
    FCurrent: TContact;
    procedure Fill;
    procedure Show(AContact: TContact);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
    procedure PersonChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure MessageClick(Sender: TObject);
    procedure CallClick(Sender: TObject);
  end;

implementation

uses
  RADWinUI.Motion,
  PrismTheme,
  MainWindow;

constructor TContactsPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  FPeople := TWinUIBindableList<TContact>.Create(False);
  PeopleList.ItemsSource := FPeople;
end;

destructor TContactsPage.Destroy;
begin
  inherited;
  FPeople.Free;
end;

procedure TContactsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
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
    TWinUIMotion.Enter(ListCard, 100, 500, 24);
    TWinUIMotion.Enter(DetailCard, 170, 520, 26);
  end;
end;

procedure TContactsPage.Fill;
var
  Text: string;
  Contact: TContact;
begin
  Text := LowerCase(Trim(FilterBox.Text));
  FPeople.Clear;
  for Contact in Sales.Contacts do
    if (Text = '') or (Pos(Text, LowerCase(Contact.Name + ' ' + Contact.Company + ' ' + Contact.City)) > 0) then
      FPeople.Add(Contact);
  CountText.Text := Format('%d people at %d companies', [Sales.Contacts.Count, Sales.Companies.Count]);
  if FPeople.Count > 0 then
    PeopleList.SelectedIndex := 0;
end;

procedure TContactsPage.FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
begin
  Fill;
end;

procedure TContactsPage.PersonChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
var
  Index: Integer;
begin
  Index := PeopleList.SelectedIndex;
  if (Index >= 0) and (Index < FPeople.Count) then
    Show(FPeople[Index]);
end;

procedure TContactsPage.Show(AContact: TContact);
begin
  if AContact = FCurrent then
    Exit;
  FCurrent := AContact;
  DetailInitials.Text := AContact.Initials;
  DetailName.Text := AContact.Name;
  DetailRole.Text := AContact.Role + ' at ' + AContact.Company;
  DetailEmail.Text := AContact.Email;
  DetailPhone.Text := AContact.Phone;
  DetailCity.Text := AContact.City;
  DetailTouch.Text := AContact.LastTouch;
  DetailValue.Text := AContact.ValueText;
  ActionText.Text := '';
  if Motion then
    TWinUIMotion.Enter(DetailCard, 0, 360, 10);
end;

procedure TContactsPage.MessageClick(Sender: TObject);
begin
  PrismWindow.ShowPage(2);
end;

procedure TContactsPage.CallClick(Sender: TObject);
begin
  if FCurrent <> nil then
    ActionText.Text := Format('Calling %s at %s...', [FCurrent.Name, FCurrent.Phone]);
end;

end.
