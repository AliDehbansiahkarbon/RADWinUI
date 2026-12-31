program Prism;

{ A sales workspace in ten gem themes: a pipeline funnel and an assistant on
  the home page, a deal board, conversations, contacts, companies, a calendar,
  reports and settings. The sidebar opens, folds to icons or gives way to a
  floating dock, and every gem comes in dark and light. }

uses
  RADWinUI.Forms,
  PrismData in 'PrismData.pas',
  PrismTheme in 'PrismTheme.pas',
  HomePage.Xaml in 'HomePage.Xaml.pas',
  HomePage in 'HomePage.pas',
  DashboardPage.Xaml in 'DashboardPage.Xaml.pas',
  DashboardPage in 'DashboardPage.pas',
  ConversationsPage.Xaml in 'ConversationsPage.Xaml.pas',
  ConversationsPage in 'ConversationsPage.pas',
  ContactsPage.Xaml in 'ContactsPage.Xaml.pas',
  ContactsPage in 'ContactsPage.pas',
  CompaniesPage.Xaml in 'CompaniesPage.Xaml.pas',
  CompaniesPage in 'CompaniesPage.pas',
  DealsPage.Xaml in 'DealsPage.Xaml.pas',
  DealsPage in 'DealsPage.pas',
  CalendarPage.Xaml in 'CalendarPage.Xaml.pas',
  CalendarPage in 'CalendarPage.pas',
  ReportsPage.Xaml in 'ReportsPage.Xaml.pas',
  ReportsPage in 'ReportsPage.pas',
  SettingsPage.Xaml in 'SettingsPage.Xaml.pas',
  SettingsPage in 'SettingsPage.pas',
  MainWindow.Xaml in 'MainWindow.Xaml.pas',
  MainWindow in 'MainWindow.pas';

begin
  ReportMemoryLeaksOnShutdown := True;
  TWinUIApp.Run(TMainWindow);
end.
