program Typewriter;

{ A typewriter on your desk: a sheet in the platen, a carriage with a lamp, and the sounds of the real machine, made at run time. }

uses
  RADWinUI.Forms,
  Typewriter.Document in 'Typewriter.Document.pas',
  Typewriter.Bidi in 'Typewriter.Bidi.pas',
  Typewriter.Sounds in 'Typewriter.Sounds.pas',
  Typewriter.Audio in 'Typewriter.Audio.pas',
  Typewriter.Strike in 'Typewriter.Strike.pas',
  Typewriter.Lamp in 'Typewriter.Lamp.pas',
  Typewriter.Snapshot in 'Typewriter.Snapshot.pas',
  MainWindow.Xaml in 'MainWindow.Xaml.pas',
  MainWindow in 'MainWindow.pas';

begin
  ReportMemoryLeaksOnShutdown := True;
  TWinUIApp.Run(TMainWindow);
end.
