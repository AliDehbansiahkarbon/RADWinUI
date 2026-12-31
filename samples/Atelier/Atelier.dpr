program Atelier;

{ A style studio: one Styler and a StyleBook give the whole app its look. }

uses
  RADWinUI.Forms,
  MainWindow.Xaml in 'MainWindow.Xaml.pas',
  MainWindow in 'MainWindow.pas';

begin
  ReportMemoryLeaksOnShutdown := True;
  TWinUIApp.Run(TMainWindow);
end.
