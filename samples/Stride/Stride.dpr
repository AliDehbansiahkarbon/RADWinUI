program Stride;

{ A physiotherapy clinic's app on frosted glass: the day at a glance, a week
  schedule with booking, patient records with pain and treatment plans,
  insurer authorizations, an exercise library, billing and settings. }

uses
  RADWinUI.Forms,
  ClinicData in 'ClinicData.pas',
  ClinicTheme in 'ClinicTheme.pas',
  OverviewPage.Xaml in 'OverviewPage.Xaml.pas',
  OverviewPage in 'OverviewPage.pas',
  SchedulePage.Xaml in 'SchedulePage.Xaml.pas',
  SchedulePage in 'SchedulePage.pas',
  PatientsPage.Xaml in 'PatientsPage.Xaml.pas',
  PatientsPage in 'PatientsPage.pas',
  AuthorizationsPage.Xaml in 'AuthorizationsPage.Xaml.pas',
  AuthorizationsPage in 'AuthorizationsPage.pas',
  ExercisesPage.Xaml in 'ExercisesPage.Xaml.pas',
  ExercisesPage in 'ExercisesPage.pas',
  BillingPage.Xaml in 'BillingPage.Xaml.pas',
  BillingPage in 'BillingPage.pas',
  SettingsPage.Xaml in 'SettingsPage.Xaml.pas',
  SettingsPage in 'SettingsPage.pas',
  MainWindow.Xaml in 'MainWindow.Xaml.pas',
  MainWindow in 'MainWindow.pas';

begin
  ReportMemoryLeaksOnShutdown := True;
  TWinUIApp.Run(TMainWindow);
end.
