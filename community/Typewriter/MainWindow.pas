unit MainWindow;

{
  The typewriter: every key types one letter onto the sheet with a little
  jitter and a slightly different ink, the carriage with its lamp steps on,
  Enter returns the carriage and feeds the paper one line up. The bell rings
  eight letters before the right margin, as on the real machine.

  Behind the paper it is a plain text editor, as Notepad: the caret, the
  selection with the keyboard and the mouse, undo and redo, the clipboard,
  files, and pages of 60 lines. Typewriter.Document holds the text, this unit
  shows it on the sheet and plays the sounds.

  The text and the settings are kept in %LOCALAPPDATA%\Typewriter between runs.
}

interface

uses
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Forms,
  RADWinUI.Dialogs,
  Typewriter.Document,
  Typewriter.Sounds,
  Typewriter.Audio,
  Typewriter.Lamp,
  MainWindow.Xaml;

type
  // One row of the sheet on screen: its letters and its selection mark
  TSlotView = class
  public
    Text: string;
    Glyphs: TList<TWinUITextBlock>;
    Mark: TWinUIRectangle;
    constructor Create;
    destructor Destroy; override;
  end;

  TDragMode = (dmNone, dmSelect, dmResize);

  TMainWindow = class(TMainWindowBase)   // generated from MainWindow.xaml
  private
    FDoc: TTypewriterDocument;
    FSlots: array of TSlotView;
    FViewPage: Integer;              // the page in the platen
    FViewOffset: Integer;            // rows the platen is turned back from the caret
    FShownSlot: Integer;             // the row of the page level with the platen
    FPaperLeft: Single;
    FInkFont: TWinUIFontFamily;
    FInk: array[0..4] of TWinUISolidColorBrush;
    FSelectionBrush: TWinUISolidColorBrush;
    FAmber, FGreen, FRed, FDark: TWinUISolidColorBrush;
    FSynth: TTypewriterSynth;
    FMixer: TTypewriterMixer;
    FBell: Boolean;
    FLampOn: Boolean;
    FTheme: Integer;                 // 0 system, 1 light, 2 dark
    FFileName: string;
    FQueue: string;                  // clipboard text still to type
    FQueueTimer: TWinUITimer;
    FLightTimer: TWinUITimer;
    FCaretTimer: TWinUITimer;
    FPageTimer: TWinUITimer;
    FPageStep: Integer;
    FTurnForward: Boolean;
    FAnimating: Boolean;
    FComposing: Boolean;
    FImeText: Boolean;               // the text box holds text from an input method
    FDeadKey: Char;                  // an accent key waiting for its letter
    FRtl: Boolean;                   // right to left: lines start at the right margin
    FChord: Integer;                 // Ctrl+Shift held: 1 left ones, 2 right ones
    FDragMode: TDragMode;
    FSaveDialog: TWinUISaveDialog;
    FOpenDialog: TWinUIOpenDialog;
    FLoading: Boolean;
    FReady: Boolean;
    FSmokeTest: Boolean;
    FSmokePhase: Integer;
    FSmokeReport: TStringList;
    FSmokeTimer: TWinUITimer;
    FPictureFolder: string;          // -pictures <folder>: README screenshots
    FPictureStep: Integer;
    FPicturesPending: Integer;
    FPictureTimer: TWinUITimer;
    function DataFolder: string;
    function MakeBrush(AColor: Cardinal): TWinUISolidColorBrush;
    function DocName: string;
    function PaperWidth: Single;
    function SlotView(ASlot: Integer): TSlotView;
    function Glyph(AView: TSlotView; ASlot, ACol: Integer): TWinUITextBlock;
    procedure UpdateSlot(ASlot: Integer; const AText: string);
    procedure RenderPage;
    procedure UpdateMarks;
    procedure UpdateStatus;
    procedure Refresh(ACarriageMs, APaperMs: Integer);
    procedure TurnPage(AForward: Boolean);
    procedure MoveCarriage(ADuration: Integer);
    procedure MovePaper(ADuration: Integer);
    procedure MoveGrips(ADuration: Integer);
    procedure ApplyColumns(AColumns: Integer; ADuration: Integer = 160);
    procedure ApplyTheme(ATheme: Integer);
    procedure ApplyVolume(APercent: Integer);
    procedure ApplyDirection(ARtl: Boolean);
    function CaretCell: Integer;
    procedure UpdateMarginLight;
    procedure UpdateLamp;
    procedure UpdateSoundMenu;
    // Typing and editing
    function TypeText(const AText: string; ASound: Boolean = True): Boolean;
    procedure KeyMove(AMove: TTypeMove; AShift: Boolean);
    procedure EraseBack(AWord: Boolean);
    procedure EraseForward(AWord: Boolean);
    procedure Jam;
    procedure Strike(AHeavy: Boolean);
    procedure UndoStep(ARedo: Boolean);
    procedure TurnPlaten(ARows: Integer);
    procedure GoToPage(APage: Integer);
    function DoKey(AKey: TWinUIVirtualKey; ACtrl, AShift: Boolean): Boolean;
    function KeyText(AKey: Cardinal): string;
    // Clipboard and files
    function ClipboardText: string;
    procedure SetClipboardText(const AText: string);
    procedure CopySelection;
    procedure CutSelection;
    procedure PasteClipboard;
    procedure TypeClipboard;
    procedure AskToSave(const AThen: TProc);
    procedure SaveDocument(const AThen: TProc);
    procedure SaveDocumentAs(const AThen: TProc);
    procedure WriteDocument(const AFileName: string);
    procedure NewDocument;
    procedure OpenDocument;
    procedure LoadState;
    procedure SaveState;
    procedure TypeDemo;
    procedure FocusInput;
    // The mouse on the stage
    function StagePoint(E: TWinUIPointerRoutedEventArgs): TWinUIPoint;
    function OffsetAtPoint(const APoint: TWinUIPoint): Integer;
    function OnPaper(const APoint: TWinUIPoint): Boolean;
    function OnGrip(const APoint: TWinUIPoint): Boolean;
    procedure ResizeTo(const APoint: TWinUIPoint);
    procedure QueueTick(Sender: TObject);
    procedure LightTick(Sender: TObject);
    procedure CaretTick(Sender: TObject);
    procedure PageTick(Sender: TObject);
    procedure WindowActivated(Sender: TObject; E: TWinUIWindowActivatedEventArgs);
    procedure RunSmokeTest;
    procedure SmokeTick(Sender: TObject);
    procedure SmokeCheck(const AName: string; AOk: Boolean);
    procedure PictureTick(Sender: TObject);
    procedure TakePicture(const AName: string);
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure RootLoaded(Sender: TObject);
    procedure InputPreviewKeyDown(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
    procedure InputPreviewKeyUp(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
    procedure InputTextChanged(Sender: TObject);
    procedure InputCompositionStarted(Sender: TObject);
    procedure InputCompositionEnded(Sender: TObject);
    procedure StagePointerPressed(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
    procedure StagePointerMoved(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
    procedure StagePointerReleased(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
    procedure StagePointerCaptureLost(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
    procedure StageDoubleTapped(Sender: TObject; E: TWinUIDoubleTappedRoutedEventArgs);
    procedure StagePointerWheelChanged(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
    // File
    procedure MenuNewClick(Sender: TObject);
    procedure MenuOpenClick(Sender: TObject);
    procedure MenuSaveClick(Sender: TObject);
    procedure MenuSaveAsClick(Sender: TObject);
    procedure MenuExitClick(Sender: TObject);
    // Edit
    procedure MenuUndoClick(Sender: TObject);
    procedure MenuRedoClick(Sender: TObject);
    procedure MenuCutClick(Sender: TObject);
    procedure MenuCopyClick(Sender: TObject);
    procedure MenuPasteClick(Sender: TObject);
    procedure MenuTypeClipboardClick(Sender: TObject);
    procedure MenuDeleteClick(Sender: TObject);
    procedure MenuSelectAllClick(Sender: TObject);
    procedure MenuTimeDateClick(Sender: TObject);
    procedure MenuPageBreakClick(Sender: TObject);
    // View
    procedure ThemeLightClick(Sender: TObject);
    procedure ThemeDarkClick(Sender: TObject);
    procedure ThemeSystemClick(Sender: TObject);
    procedure Width40Click(Sender: TObject);
    procedure Width54Click(Sender: TObject);
    procedure Width64Click(Sender: TObject);
    procedure Width72Click(Sender: TObject);
    procedure MenuWiderClick(Sender: TObject);
    procedure MenuNarrowerClick(Sender: TObject);
    procedure MenuPrevPageClick(Sender: TObject);
    procedure MenuNextPageClick(Sender: TObject);
    procedure MenuLampClick(Sender: TObject);
    procedure MenuRightToLeftClick(Sender: TObject);
    procedure MenuStatusBarClick(Sender: TObject);
    // Sound
    procedure MenuSoundClick(Sender: TObject);
    procedure MenuBellClick(Sender: TObject);
    procedure Volume25Click(Sender: TObject);
    procedure Volume50Click(Sender: TObject);
    procedure Volume80Click(Sender: TObject);
    procedure Volume100Click(Sender: TObject);
    // Pages
    procedure FirstPageButtonClick(Sender: TObject);
    procedure PrevPageButtonClick(Sender: TObject);
    procedure NextPageButtonClick(Sender: TObject);
    procedure LastPageButtonClick(Sender: TObject);
    procedure NewPageButtonClick(Sender: TObject);
  end;

implementation

uses
  Winapi.Windows,
  System.IOUtils,
  System.IniFiles,
  System.Math,
  System.UITypes,
  RADWinUI.Motion,
  Typewriter.Strike,
  Typewriter.Bidi,
  Typewriter.Snapshot;

const
  StageWidth = 1100;
  LinesPerPage = 60;
  DefaultColumns = 54;
  MinColumns = 30;
  MaxColumns = 76;
  PaperMargin = 56;      // blank paper left and right of the letters
  CharWidth = 12;        // Courier New at 20 pixels
  LineHeight = 28;
  PlatenY = 566;         // stage y of the line level with the platen
  BellDistance = 8;      // letters before the margin
  TabSize = 5;
  MaxChars = 300000;
  StrikeLightMs = 110;

{ TSlotView }

constructor TSlotView.Create;
begin
  inherited;
  Glyphs := TList<TWinUITextBlock>.Create;
end;

destructor TSlotView.Destroy;
begin
  Glyphs.Free;
  inherited;
end;

{ TMainWindow }

constructor TMainWindow.Create;
const
  // Ribbon ink is never quite even: a few shades of near black
  InkColors: array[0..4] of Cardinal = ($F51C1B19, $EB242220, $E32A2825, $FF161514, $DB302D29);
var
  I: Integer;
begin
  inherited;
  Randomize;
  FSmokeTest := FindCmdLineSwitch('smoke-test');
  FDoc := TTypewriterDocument.Create(DefaultColumns, LinesPerPage);
  SetLength(FSlots, LinesPerPage);
  // The letters use the font the placeholder was given in XAML
  FInkFont := Placeholder.FontFamily;
  BeamImage.Source := MakeBeamBitmap(Self);
  for I := 0 to High(FInk) do
  begin
    FInk[I] := MakeBrush(InkColors[I] and $FFFFFF);
    FInk[I].Opacity := (InkColors[I] shr 24) / 255;
  end;
  FSelectionBrush := MakeBrush($3D7DD9);
  FSelectionBrush.Opacity := 0.35;
  FAmber := MakeBrush($FF9F2E);
  FGreen := MakeBrush($4CD964);
  FRed := MakeBrush($FF453A);
  FDark := MakeBrush($2A2A2A);
  FSynth := TTypewriterSynth.Create(44100, GetTickCount);
  FMixer := TTypewriterMixer.Create(FSynth.SampleRate);
  FMixer.Volume := 0.8;
  FBell := True;
  FLampOn := True;

  FQueueTimer := TWinUITimer.Create;
  FQueueTimer.Interval := 90;
  FQueueTimer.OnTimer := QueueTick;
  FLightTimer := TWinUITimer.Create;
  FLightTimer.Interval := StrikeLightMs;
  FLightTimer.OnTimer := LightTick;
  FCaretTimer := TWinUITimer.Create;
  FCaretTimer.Interval := 530;
  FCaretTimer.OnTimer := CaretTick;
  FPageTimer := TWinUITimer.Create;
  FPageTimer.OnTimer := PageTick;
  FSaveDialog := TWinUISaveDialog.Create;
  FSaveDialog.Title := 'Save the text';
  FSaveDialog.Filter := 'Text files (*.txt)|*.txt|All files (*.*)|*.*';
  FSaveDialog.DefaultExt := 'txt';
  FOpenDialog := TWinUIOpenDialog.Create;
  FOpenDialog.Title := 'Open a text file';
  FOpenDialog.Filter := 'Text files (*.txt)|*.txt|All files (*.*)|*.*';

  if SameText(ParamStr(1), '-pictures') and (ParamStr(2) <> '') then
    FPictureFolder := ParamStr(2);
  Activated.Add(WindowActivated);
  ApplyColumns(DefaultColumns, 1);
  if FPictureFolder <> '' then
    TypeDemo
  else if not FSmokeTest then
    LoadState;
  UpdateLamp;
  UpdateSoundMenu;
  Refresh(1, 1);
  MoveGrips(1);
  FCaretTimer.Enabled := True;
  FReady := True;
  if FSmokeTest then
    RunSmokeTest;
  if FPictureFolder <> '' then
  begin
    FPictureTimer := TWinUITimer.Create;
    FPictureTimer.Interval := 1500;
    FPictureTimer.OnTimer := PictureTick;
    FPictureTimer.Enabled := True;
  end;
end;

destructor TMainWindow.Destroy;
var
  View: TSlotView;
begin
  if FReady and not FSmokeTest and (FPictureFolder = '') then
    SaveState;
  FSmokeTimer.Free;
  FSmokeReport.Free;
  FPictureTimer.Free;
  FPageTimer.Free;
  FCaretTimer.Free;
  FLightTimer.Free;
  FQueueTimer.Free;
  FMixer.Free;
  FSynth.Free;
  FSaveDialog.Free;
  FOpenDialog.Free;
  for View in FSlots do
    View.Free;
  FDoc.Free;
  inherited;
end;

function TMainWindow.DataFolder: string;
begin
  Result := TPath.Combine(GetEnvironmentVariable('LOCALAPPDATA'), 'Typewriter');
end;

function TMainWindow.MakeBrush(AColor: Cardinal): TWinUISolidColorBrush;
var
  C: TWinUIColor;
begin
  C.A := $FF;
  C.R := (AColor shr 16) and $FF;
  C.G := (AColor shr 8) and $FF;
  C.B := AColor and $FF;
  Result := TWinUISolidColorBrush.Create(Self);
  Result.Color := C;
end;

function TMainWindow.DocName: string;
begin
  if FFileName = '' then
    Result := 'Untitled'
  else
    Result := ExtractFileName(FFileName);
end;

function TMainWindow.PaperWidth: Single;
begin
  Result := FDoc.Columns * CharWidth + 2 * PaperMargin;
end;

{ The sheet on screen }

function TMainWindow.SlotView(ASlot: Integer): TSlotView;
begin
  if FSlots[ASlot] = nil then
    FSlots[ASlot] := TSlotView.Create;
  Result := FSlots[ASlot];
end;

function TMainWindow.Glyph(AView: TSlotView; ASlot, ACol: Integer): TWinUITextBlock;
var
  Block: TWinUITextBlock;
begin
  // Letters are made when a row first needs them and reused after that
  while AView.Glyphs.Count <= ACol do
  begin
    Block := TWinUITextBlock.Create(Self);
    Block.FontFamily := FInkFont;
    Block.FontSize := 20;
    Block.Width := CharWidth;
    Block.TextAlignment := TWinUITextAlignment.Center;
    Block.HorizontalAlignment := TWinUIHorizontalAlignment.Left;
    Block.VerticalAlignment := TWinUIVerticalAlignment.Top;
    Block.IsHitTestVisible := False;
    Block.Visibility := TWinUIVisibility.Collapsed;
    Ink.Children.Add(Block);
    AView.Glyphs.Add(Block);
  end;
  Result := AView.Glyphs[ACol];
end;

procedure TMainWindow.UpdateSlot(ASlot: Integer; const AText: string);
var
  View: TSlotView;
  Block: TWinUITextBlock;
  I: Integer;
  OldChar, NewChar: Char;
begin
  View := SlotView(ASlot);
  if View.Text = AText then
    Exit;
  // Only the letters that changed are touched, so a letter keeps its place and ink
  for I := 1 to Max(Length(View.Text), Length(AText)) do
  begin
    if I <= Length(View.Text) then
      OldChar := View.Text[I]
    else
      OldChar := ' ';
    if (I <= Length(AText)) and (I <= FDoc.Columns) then
      NewChar := AText[I]
    else
      NewChar := ' ';
    if OldChar = NewChar then
      Continue;
    if NewChar = ' ' then
    begin
      if I <= View.Glyphs.Count then
        View.Glyphs[I - 1].Visibility := TWinUIVisibility.Collapsed;
      Continue;
    end;
    Block := Glyph(View, ASlot, I - 1);
    Block.Text := NewChar;
    // Typebars never land in quite the same place, nor with the same force
    Block.Margin := Thickness((I - 1) * CharWidth + (Random - 0.5) * 0.9,
      ASlot * LineHeight + (Random - 0.5) * 1.4, 0, 0);
    Block.Foreground := FInk[Random(Length(FInk))];
    Block.Visibility := TWinUIVisibility.Visible;
  end;
  View.Text := AText;
end;

procedure TMainWindow.RenderPage;
var
  Texts: array of string;
  Row, Slot: Integer;
begin
  SetLength(Texts, LinesPerPage);
  Row := FDoc.FirstRowOfPage(FViewPage);
  while (Row < FDoc.RowCount) and (FDoc.Rows[Row].Page = FViewPage) do
  begin
    Texts[FDoc.Rows[Row].Slot] := VisualRow(FDoc.RowText(Row), FDoc.Columns, FRtl);
    Inc(Row);
  end;
  for Slot := 0 to LinesPerPage - 1 do
    UpdateSlot(Slot, Texts[Slot]);
  if FDoc.Text = '' then
    Placeholder.Visibility := TWinUIVisibility.Visible
  else
    Placeholder.Visibility := TWinUIVisibility.Collapsed;
end;

procedure TMainWindow.UpdateMarks;
var
  Row, Slot, SelFrom, SelTo, A, B, RowEnd, I, Left, Right: Integer;
  Width, X: Single;
  Shown: array of Boolean;
  View: TSlotView;
  Cells: TCellArray;
  Ltr: TFlagArray;
begin
  SetLength(Shown, LinesPerPage);
  SelFrom := FDoc.SelStart;
  SelTo := SelFrom + FDoc.SelLength;
  if SelTo > SelFrom then
  begin
    Row := FDoc.FirstRowOfPage(FViewPage);
    while (Row < FDoc.RowCount) and (FDoc.Rows[Row].Page = FViewPage) do
    begin
      RowEnd := FDoc.Rows[Row].Start + FDoc.Rows[Row].Len;
      A := Max(SelFrom, FDoc.Rows[Row].Start);
      B := Min(SelTo, RowEnd);
      // The cells of the selected characters, which right to left may run either way
      LayoutRow(FDoc.RowText(Row), FDoc.Columns, FRtl, Cells, Ltr);
      Left := MaxInt;
      Right := -1;
      for I := A - FDoc.Rows[Row].Start to B - FDoc.Rows[Row].Start - 1 do
        if (Cells[I] >= 0) and (Cells[I] < FDoc.Columns) then
        begin
          Left := Min(Left, Cells[I]);
          Right := Max(Right, Cells[I]);
        end;
      if Right >= Left then
      begin
        X := Left * CharWidth;
        Width := (Right - Left + 1) * CharWidth;
      end
      else
      begin
        X := CaretEdge(FDoc.RowText(Row), FDoc.Rows[Row].Len, FDoc.Columns, FRtl) * CharWidth;
        Width := 0;
      end;
      // A selected line break shows as a little more selection after the line,
      // on its left side right to left
      if FDoc.Rows[Row].LastOfLine and (SelTo > RowEnd) and (SelFrom <= RowEnd) then
      begin
        Width := Width + CharWidth / 2;
        if FRtl then
          X := X - CharWidth / 2;
      end;
      if Width > 0 then
      begin
        Slot := FDoc.Rows[Row].Slot;
        View := SlotView(Slot);
        if View.Mark = nil then
        begin
          View.Mark := TWinUIRectangle.Create(Self);
          View.Mark.Fill := FSelectionBrush;
          View.Mark.Height := LineHeight;
          View.Mark.HorizontalAlignment := TWinUIHorizontalAlignment.Left;
          View.Mark.VerticalAlignment := TWinUIVerticalAlignment.Top;
          Marks.Children.Add(View.Mark);
        end;
        View.Mark.Width := Width;
        View.Mark.Margin := Thickness(X, Slot * LineHeight - 2, 0, 0);
        View.Mark.Visibility := TWinUIVisibility.Visible;
        Shown[Slot] := True;
      end;
      Inc(Row);
    end;
  end;
  for Slot := 0 to LinesPerPage - 1 do
    if not Shown[Slot] and (FSlots[Slot] <> nil) and (FSlots[Slot].Mark <> nil) then
      FSlots[Slot].Mark.Visibility := TWinUIVisibility.Collapsed;
  // The caret: a thin bar where the next letter goes
  Row := FDoc.CaretRow;
  if FDoc.Rows[Row].Page = FViewPage then
  begin
    CaretBar.Margin := Thickness(CaretEdge(FDoc.RowText(Row), FDoc.CaretCol, FDoc.Columns, FRtl) * CharWidth - 1,
      FDoc.Rows[Row].Slot * LineHeight, 0, 0);
    CaretBar.Visibility := TWinUIVisibility.Visible;
    CaretBar.Opacity := 1;
    FCaretTimer.Enabled := False;
    FCaretTimer.Enabled := True;
  end
  else
    CaretBar.Visibility := TWinUIVisibility.Collapsed;
end;

procedure TMainWindow.UpdateStatus;
var
  Line, Col, Pages, Chars: Integer;
  Star: string;
begin
  FDoc.LineAndColumn(Line, Col);
  PositionText.Text := Format('Ln %d, Col %d', [Line, Col]);
  Chars := FDoc.CharCount;
  if FDoc.HasSelection then
    CountText.Text := Format('%d of %d characters', [Length(StringReplace(StringReplace(FDoc.SelText,
      #10, '', [rfReplaceAll]), PageBreak, '', [rfReplaceAll])), Chars])
  else
    CountText.Text := Format('%d characters, %d words', [Chars, FDoc.WordCount]);
  Pages := FDoc.PageCount;
  PageText.Text := Format('Page %d of %d', [FDoc.CaretPage + 1, Pages]);
  PageNumberText.Text := PageText.Text;
  WidthText.Text := Format('%d letters a line', [FDoc.Columns]);
  FirstPageButton.IsEnabled := FDoc.CaretPage > 0;
  PrevPageButton.IsEnabled := FDoc.CaretPage > 0;
  NextPageButton.IsEnabled := FDoc.CaretPage < Pages - 1;
  LastPageButton.IsEnabled := FDoc.CaretPage < Pages - 1;
  MenuPrevPage.IsEnabled := FDoc.CaretPage > 0;
  MenuNextPage.IsEnabled := FDoc.CaretPage < Pages - 1;
  MenuUndo.IsEnabled := FDoc.CanUndo;
  MenuRedo.IsEnabled := FDoc.CanRedo;
  MenuCut.IsEnabled := FDoc.HasSelection;
  MenuCopy.IsEnabled := FDoc.HasSelection;
  MenuDelete.IsEnabled := FDoc.HasSelection;
  ContextCut.IsEnabled := FDoc.HasSelection;
  ContextCopy.IsEnabled := FDoc.HasSelection;
  if FDoc.Modified then
    Star := '*'
  else
    Star := '';
  Title := Star + DocName + ' - Typewriter';
  AppTitleBar.Subtitle := Star + DocName;
end;

procedure TMainWindow.Refresh(ACarriageMs, APaperMs: Integer);
begin
  UpdateStatus;
  if FAnimating then
    Exit;
  if FDoc.CaretPage <> FViewPage then
  begin
    // A new page goes into the machine, unless the app is just starting
    if (ACarriageMs > 1) and FReady then
    begin
      TurnPage(FDoc.CaretPage > FViewPage);
      Exit;
    end;
    FViewPage := FDoc.CaretPage;
  end;
  RenderPage;
  UpdateMarks;
  MovePaper(APaperMs);
  MoveCarriage(ACarriageMs);
  UpdateMarginLight;
end;

procedure TMainWindow.TurnPage(AForward: Boolean);
begin
  // Out with the sheet: up and away when going forward, down when going back
  FAnimating := True;
  FTurnForward := AForward;
  FMixer.Play(FSynth.NewSheet, 0.8);
  TWinUIMotion.Hide(Lamp);
  if AForward then
    TWinUIMotion.SlideTo(Sheet, FPaperLeft, -(FShownSlot * LineHeight) - 900, 300)
  else
    TWinUIMotion.SlideTo(Sheet, FPaperLeft, 500, 300);
  FPageStep := 1;
  FPageTimer.Interval := 320;
  FPageTimer.Enabled := True;
end;

procedure TMainWindow.PageTick(Sender: TObject);
var
  Target: Single;
begin
  FPageTimer.Enabled := False;
  case FPageStep of
    1:
      begin
        // In with the other page, rolled in from the side it comes from
        FViewPage := FDoc.CaretPage;
        FViewOffset := 0;
        RenderPage;
        UpdateMarks;
        FShownSlot := FDoc.Rows[FDoc.CaretRow].Slot;
        Target := -(FShownSlot * LineHeight);
        if FTurnForward then
          TWinUIMotion.SlideTo(Sheet, FPaperLeft, 420, 1)
        else
          TWinUIMotion.SlideTo(Sheet, FPaperLeft, Target - 900, 1);
        TWinUIMotion.SlideTo(Sheet, FPaperLeft, Target, 450);
        TWinUIMotion.SlideTo(Lamp, 0, FShownSlot * LineHeight, 1);
        MoveCarriage(400);
        FPageStep := 2;
        FPageTimer.Interval := 470;
        FPageTimer.Enabled := True;
      end;
    2:
      begin
        TWinUIMotion.Reset(Lamp);
        FPageStep := 0;
        FAnimating := False;
        Refresh(120, 1);
      end;
  end;
end;

function TMainWindow.CaretCell: Integer;
var
  Edge: Integer;
begin
  // The cell the next letter lands in: right of the caret left to right,
  // left of it right to left
  Edge := CaretEdge(FDoc.RowText(FDoc.CaretRow), FDoc.CaretCol, FDoc.Columns, FRtl);
  if FRtl then
    Dec(Edge);
  Result := EnsureRange(Edge, -1, FDoc.Columns);
end;

procedure TMainWindow.MoveCarriage(ADuration: Integer);
var
  Cell: Integer;
begin
  Cell := CaretCell;
  TWinUIMotion.SlideTo(Head, FPaperLeft + Cell * CharWidth, 0, ADuration);
  TWinUIMotion.SlideTo(Beam, Cell * CharWidth, 0, ADuration);
end;

procedure TMainWindow.MovePaper(ADuration: Integer);
var
  CaretSlot: Integer;
begin
  // The sheet goes up a line per return. The lamp lives on the sheet, so it
  // moves down by the same amount and stays level with the platen.
  CaretSlot := FDoc.Rows[FDoc.CaretRow].Slot;
  FShownSlot := EnsureRange(CaretSlot - FViewOffset, 0, LinesPerPage - 1);
  FViewOffset := CaretSlot - FShownSlot;
  TWinUIMotion.SlideTo(Sheet, FPaperLeft, -(FShownSlot * LineHeight), ADuration);
  TWinUIMotion.SlideTo(Lamp, 0, FShownSlot * LineHeight, ADuration);
end;

procedure TMainWindow.MoveGrips(ADuration: Integer);
begin
  TWinUIMotion.SlideTo(GripLeft, FPaperLeft - 3, 0, ADuration);
  TWinUIMotion.SlideTo(GripRight, FPaperLeft + PaperWidth - 3, 0, ADuration);
end;

procedure TMainWindow.ApplyColumns(AColumns: Integer; ADuration: Integer);
var
  Width: Single;
  Clip: TWinUIRectangleGeometry;
  R: TWinUIRect;
begin
  AColumns := EnsureRange(AColumns, MinColumns, MaxColumns);
  FDoc.Columns := AColumns;
  Width := PaperWidth;
  FPaperLeft := Round((StageWidth - Width) / 2);
  Sheet.Width := Width;
  Paper.Width := Width;
  Ink.Width := Width - PaperMargin;
  Marks.Width := Width - PaperMargin;
  // The lamp's light ends at the edges of the paper
  R.X := 0;
  R.Y := 0;
  R.Width := Width;
  R.Height := Sheet.Height;
  Clip := TWinUIRectangleGeometry.Create(Self);
  Clip.Rect := R;
  Sheet.Clip := Clip;
  Width40.IsChecked := AColumns = 40;
  Width54.IsChecked := AColumns = 54;
  Width64.IsChecked := AColumns = 64;
  Width72.IsChecked := AColumns = 72;
  WidthBadgeText.Text := Format('%d letters a line', [AColumns]);
  if FReady then
  begin
    MoveGrips(ADuration);
    Refresh(ADuration, ADuration);
  end;
end;

procedure TMainWindow.ApplyTheme(ATheme: Integer);
begin
  FTheme := EnsureRange(ATheme, 0, 2);
  case FTheme of
    1:
      begin
        Root.RequestedTheme := TWinUIElementTheme.Light;
        AppWindow.TitleBar.PreferredTheme := TWinUITitleBarTheme.Light;
      end;
    2:
      begin
        Root.RequestedTheme := TWinUIElementTheme.Dark;
        AppWindow.TitleBar.PreferredTheme := TWinUITitleBarTheme.Dark;
      end;
  else
    Root.RequestedTheme := TWinUIElementTheme.Default;
    AppWindow.TitleBar.PreferredTheme := TWinUITitleBarTheme.UseDefaultAppMode;
  end;
  ThemeSystem.IsChecked := FTheme = 0;
  ThemeLight.IsChecked := FTheme = 1;
  ThemeDark.IsChecked := FTheme = 2;
end;

procedure TMainWindow.ApplyVolume(APercent: Integer);
begin
  FMixer.Volume := EnsureRange(APercent, 0, 100) / 100;
  UpdateSoundMenu;
end;

procedure TMainWindow.ApplyDirection(ARtl: Boolean);
begin
  FRtl := ARtl;
  MenuRightToLeft.IsChecked := ARtl;
  if ARtl then
  begin
    DirectionText.Text := 'Right to left';
    Placeholder.HorizontalAlignment := TWinUIHorizontalAlignment.Right;
  end
  else
  begin
    DirectionText.Text := 'Left to right';
    Placeholder.HorizontalAlignment := TWinUIHorizontalAlignment.Left;
  end;
  if FReady then
    Refresh(300, 1);
end;

procedure TMainWindow.UpdateSoundMenu;
var
  Percent: Integer;
begin
  Percent := Round(FMixer.Volume * 100);
  Volume25.IsChecked := Percent = 25;
  Volume50.IsChecked := Percent = 50;
  Volume80.IsChecked := Percent = 80;
  Volume100.IsChecked := Percent = 100;
  MenuSound.IsChecked := not FMixer.Muted;
  MenuBell.IsChecked := FBell;
  if FMixer.Muted then
    SoundText.Text := 'Muted'
  else
    SoundText.Text := Format('Sound %d %%', [Percent]);
end;

procedure TMainWindow.UpdateMarginLight;
var
  Col: Integer;
begin
  Col := FDoc.CaretCol;
  if Col >= FDoc.Columns then
    MarginLight.Fill := FRed
  else if Col >= FDoc.Columns - BellDistance then
    MarginLight.Fill := FAmber
  else
    MarginLight.Fill := FDark;
end;

procedure TMainWindow.UpdateLamp;
begin
  MenuLamp.IsChecked := FLampOn;
  if FLampOn then
  begin
    Lamp.Visibility := TWinUIVisibility.Visible;
    PowerLight.Fill := FAmber;
  end
  else
  begin
    Lamp.Visibility := TWinUIVisibility.Collapsed;
    PowerLight.Fill := FDark;
  end;
end;

{ Typing and editing }

function TMainWindow.TypeText(const AText: string; ASound: Boolean): Boolean;
var
  OldRow, OldCol: Integer;
  Last: Char;
  Travel: Single;
  Heavy, Wrapped: Boolean;
begin
  Result := False;
  if AText = '' then
    Exit;
  if Length(FDoc.Text) - FDoc.SelLength + Length(AText) > MaxChars then
  begin
    Jam;
    Exit;
  end;
  OldRow := FDoc.CaretRow;
  OldCol := FDoc.CaretCol;
  if Length(AText) = 1 then
    FDoc.TypeChar(AText[1])
  else
    FDoc.InsertText(AText);
  FViewOffset := 0;
  Result := True;
  if FLoading then
    Exit;
  Last := AText[Length(AText)];
  Wrapped := FDoc.CaretRow <> OldRow;
  if ASound then
  begin
    if (Last = #10) or (Last = PageBreak) then
      FMixer.Play(FSynth.CarriageReturn(Max(OldCol / FDoc.Columns, 0.1)), 1)
    else
    begin
      if Wrapped then
        FMixer.Play(FSynth.CarriageReturn(Max(OldCol / FDoc.Columns, 0.1)), 0.7);
      if Last = ' ' then
        FMixer.Play(FSynth.Space, 0.9, 0.97 + Random * 0.06)
      else
      begin
        Heavy := (Last <> LowerCase(Last)) or CharInSet(Last, ['.', ',', '!', '?', ':', ';']);
        FMixer.Play(FSynth.KeyStrike(Heavy), 0.85 + Random * 0.15, 0.96 + Random * 0.08);
        Strike(Heavy);
      end;
      if FBell and not Wrapped and (FDoc.CaretCol = FDoc.Columns - BellDistance) then
        FMixer.Play(FSynth.Bell, 0.8, 1, 25);
    end;
  end;
  if Wrapped then
  begin
    Travel := OldCol / FDoc.Columns;
    Refresh(160 + Round(320 * Travel), 220);
  end
  else
    Refresh(70, 160);
end;

procedure TMainWindow.KeyMove(AMove: TTypeMove; AShift: Boolean);
begin
  FDoc.Move(AMove, AShift);
  FViewOffset := 0;
  Refresh(140, 200);
end;

procedure TMainWindow.EraseBack(AWord: Boolean);
begin
  if not FDoc.HasSelection and (FDoc.Caret = 0) then
  begin
    Jam;
    Exit;
  end;
  FDoc.DeleteBack(AWord);
  FViewOffset := 0;
  // The letter is lifted off the paper: this typewriter has a good eraser
  FMixer.Play(FSynth.Backspace, 0.9, 0.97 + Random * 0.06);
  Refresh(90, 200);
end;

procedure TMainWindow.EraseForward(AWord: Boolean);
begin
  if not FDoc.HasSelection and (FDoc.Caret = Length(FDoc.Text)) then
  begin
    Jam;
    Exit;
  end;
  FDoc.DeleteForward(AWord);
  FViewOffset := 0;
  FMixer.Play(FSynth.Backspace, 0.8, 1.03 + Random * 0.06);
  Refresh(90, 200);
end;

procedure TMainWindow.Jam;
begin
  if FLoading then
    Exit;
  FMixer.Play(FSynth.Jam, 0.9);
  MarginLight.Fill := FRed;
  TWinUIMotion.Pulse(MarginLight, 1.6);
end;

procedure TMainWindow.Strike(AHeavy: Boolean);
begin
  // The typebar guide jumps as the letter hits, the first light blinks green
  if AHeavy then
    StrikeJump(Typebar, 7)
  else
    StrikeJump(Typebar, 5);
  StrikeLight.Fill := FGreen;
  FLightTimer.Enabled := False;
  FLightTimer.Enabled := True;
end;

procedure TMainWindow.UndoStep(ARedo: Boolean);
begin
  if ARedo then
  begin
    if not FDoc.CanRedo then
      Exit;
    FDoc.Redo;
  end
  else
  begin
    if not FDoc.CanUndo then
      Exit;
    FDoc.Undo;
  end;
  FViewOffset := 0;
  FMixer.Play(FSynth.Backspace, 0.7, 0.9);
  Refresh(160, 220);
end;

procedure TMainWindow.TurnPlaten(ARows: Integer);
begin
  // The knob of the platen: the paper turns, the caret stays where it is
  FViewOffset := FViewOffset + ARows;
  MovePaper(180);
end;

procedure TMainWindow.GoToPage(APage: Integer);
begin
  APage := EnsureRange(APage, 0, FDoc.PageCount - 1);
  if APage = FDoc.CaretPage then
    Exit;
  FDoc.GoToPage(APage);
  FViewOffset := 0;
  Refresh(400, 300);
end;

function TMainWindow.DoKey(AKey: TWinUIVirtualKey; ACtrl, AShift: Boolean): Boolean;
var
  Spaces: Integer;
begin
  Result := True;
  if ACtrl then
    case AKey of
      TWinUIVirtualKey.A: begin FDoc.SelectAll; Refresh(140, 200); end;
      TWinUIVirtualKey.C, TWinUIVirtualKey.Insert: CopySelection;
      TWinUIVirtualKey.X: CutSelection;
      TWinUIVirtualKey.V:
        if AShift then
          TypeClipboard
        else
          PasteClipboard;
      TWinUIVirtualKey.Z: UndoStep(AShift);
      TWinUIVirtualKey.Y: UndoStep(True);
      TWinUIVirtualKey.S:
        if AShift then
          SaveDocumentAs(nil)
        else
          SaveDocument(nil);
      TWinUIVirtualKey.O: OpenDocument;
      TWinUIVirtualKey.N: NewDocument;
      TWinUIVirtualKey.M: MenuSoundClick(nil);
      // Right to left, the left arrow goes on through the text and the right one back
      TWinUIVirtualKey.Left:
        if FRtl then
          KeyMove(tmWordRight, AShift)
        else
          KeyMove(tmWordLeft, AShift);
      TWinUIVirtualKey.Right:
        if FRtl then
          KeyMove(tmWordLeft, AShift)
        else
          KeyMove(tmWordRight, AShift);
      TWinUIVirtualKey.Up: TurnPlaten(1);
      TWinUIVirtualKey.Down: TurnPlaten(-1);
      TWinUIVirtualKey.Home: KeyMove(tmDocStart, AShift);
      TWinUIVirtualKey.&End: KeyMove(tmDocEnd, AShift);
      TWinUIVirtualKey.PageUp: GoToPage(FDoc.CaretPage - 1);
      TWinUIVirtualKey.PageDown: GoToPage(FDoc.CaretPage + 1);
      TWinUIVirtualKey.Back: EraseBack(True);
      TWinUIVirtualKey.Delete: EraseForward(True);
      TWinUIVirtualKey.Enter: TypeText(PageBreak);
      TWinUIVirtualKey.Add: ApplyColumns(FDoc.Columns + 2);
      TWinUIVirtualKey.Subtract: ApplyColumns(FDoc.Columns - 2);
    else
      // The plus and minus keys of the main keyboard
      case Ord(AKey) of
        187: ApplyColumns(FDoc.Columns + 2);
        189: ApplyColumns(FDoc.Columns - 2);
      else
        Result := False;
      end;
    end
  else
    case AKey of
      TWinUIVirtualKey.Left:
        if FRtl then
          KeyMove(tmRight, AShift)
        else
          KeyMove(tmLeft, AShift);
      TWinUIVirtualKey.Right:
        if FRtl then
          KeyMove(tmLeft, AShift)
        else
          KeyMove(tmRight, AShift);
      TWinUIVirtualKey.Up: KeyMove(tmUp, AShift);
      TWinUIVirtualKey.Down: KeyMove(tmDown, AShift);
      TWinUIVirtualKey.Home: KeyMove(tmRowStart, AShift);
      TWinUIVirtualKey.&End: KeyMove(tmRowEnd, AShift);
      TWinUIVirtualKey.PageUp: KeyMove(tmPageUp, AShift);
      TWinUIVirtualKey.PageDown: KeyMove(tmPageDown, AShift);
      TWinUIVirtualKey.Back: EraseBack(False);
      TWinUIVirtualKey.Delete:
        if AShift then
          CutSelection
        else
          EraseForward(False);
      TWinUIVirtualKey.Insert:
        if AShift then
          PasteClipboard
        else
          Result := False;
      TWinUIVirtualKey.Enter: TypeText(#10);
      TWinUIVirtualKey.Tab:
        if not AShift then
        begin
          Spaces := TabSize - FDoc.CaretCol mod TabSize;
          TypeText(StringOfChar(' ', Spaces));
        end;
      TWinUIVirtualKey.Escape:
        begin
          FDoc.SetCaret(FDoc.Caret, False);
          FViewOffset := 0;
          Refresh(140, 200);
        end;
      TWinUIVirtualKey.F5: MenuTimeDateClick(nil);
    else
      Result := False;
    end;
end;

{ Clipboard and files }

function TMainWindow.ClipboardText: string;
var
  Data: THandle;
  P: PChar;
begin
  Result := '';
  if not OpenClipboard(THandle(AppWindow.Id.Value)) then
    Exit;
  try
    Data := GetClipboardData(CF_UNICODETEXT);
    if Data <> 0 then
    begin
      P := GlobalLock(Data);
      if P <> nil then
      try
        Result := P;
      finally
        GlobalUnlock(Data);
      end;
    end;
  finally
    CloseClipboard;
  end;
end;

procedure TMainWindow.SetClipboardText(const AText: string);
var
  Data: HGLOBAL;
  P: PChar;
begin
  if not OpenClipboard(THandle(AppWindow.Id.Value)) then
    Exit;
  try
    EmptyClipboard;
    Data := GlobalAlloc(GMEM_MOVEABLE, (Length(AText) + 1) * SizeOf(Char));
    if Data = 0 then
      Exit;
    P := GlobalLock(Data);
    Move(PChar(AText)^, P^, (Length(AText) + 1) * SizeOf(Char));
    GlobalUnlock(Data);
    if SetClipboardData(CF_UNICODETEXT, Data) = 0 then
      GlobalFree(Data);
  finally
    CloseClipboard;
  end;
end;

procedure TMainWindow.CopySelection;
begin
  if FDoc.HasSelection then
    SetClipboardText(StringReplace(FDoc.SelText, #10, sLineBreak, [rfReplaceAll]));
end;

procedure TMainWindow.CutSelection;
begin
  if not FDoc.HasSelection then
    Exit;
  CopySelection;
  EraseBack(False);
end;

procedure TMainWindow.PasteClipboard;
var
  Text: string;
begin
  Text := TTypewriterDocument.Clean(ClipboardText, FDoc.CaretCol);
  if Text = '' then
    Exit;
  FQueue := '';
  if TypeText(Text, False) then
    FMixer.Play(FSynth.KeyStrike(True), 1);
end;

procedure TMainWindow.TypeClipboard;
var
  Text: string;
begin
  Text := TTypewriterDocument.Clean(ClipboardText, FDoc.CaretCol);
  if Text = '' then
    Exit;
  FQueue := FQueue + Text;
  FQueueTimer.Interval := 60;
  FQueueTimer.Enabled := True;
end;

procedure TMainWindow.QueueTick(Sender: TObject);
var
  C: Char;
begin
  if FQueue = '' then
  begin
    FQueueTimer.Enabled := False;
    Exit;
  end;
  if FAnimating then
    Exit;
  C := FQueue[1];
  Delete(FQueue, 1, 1);
  if not TypeText(C) then
    FQueue := '';
  // A typist's rhythm: quicker inside words, a breath after them, longer after a return
  case C of
    #10, PageBreak: FQueueTimer.Interval := 700 + Random(200);
    ' ': FQueueTimer.Interval := 130 + Random(90);
  else
    FQueueTimer.Interval := 70 + Random(80);
  end;
end;

procedure TMainWindow.LightTick(Sender: TObject);
begin
  FLightTimer.Enabled := False;
  StrikeLight.Fill := FAmber;
end;

procedure TMainWindow.CaretTick(Sender: TObject);
begin
  if CaretBar.Opacity > 0.5 then
    CaretBar.Opacity := 0
  else
    CaretBar.Opacity := 1;
end;

procedure TMainWindow.WriteDocument(const AFileName: string);
var
  Text: string;
begin
  // UTF-8 without a byte order mark and Windows line ends, as Notepad saves
  Text := StringReplace(FDoc.Text, #10, sLineBreak, [rfReplaceAll]);
  TFile.WriteAllBytes(AFileName, TEncoding.UTF8.GetBytes(Text));
end;

procedure TMainWindow.SaveDocument(const AThen: TProc);
begin
  if FFileName = '' then
  begin
    SaveDocumentAs(AThen);
    Exit;
  end;
  try
    WriteDocument(FFileName);
  except
    on E: Exception do
    begin
      MessageDlg('The text could not be saved.' + sLineBreak + E.Message, TMsgDlgType.mtError, [TMsgDlgBtn.mbOK]);
      Exit;
    end;
  end;
  FDoc.MarkSaved;
  UpdateStatus;
  FocusInput;
  if Assigned(AThen) then
    AThen;
end;

procedure TMainWindow.SaveDocumentAs(const AThen: TProc);
begin
  if FFileName = '' then
    FSaveDialog.FileName := 'Untitled.txt'
  else
    FSaveDialog.FileName := ExtractFileName(FFileName);
  FSaveDialog.Execute(
    procedure(AOk: Boolean)
    begin
      if AOk then
      begin
        FFileName := FSaveDialog.FileName;
        SaveDocument(AThen);
      end
      else
        FocusInput;
    end);
end;

procedure TMainWindow.AskToSave(const AThen: TProc);
begin
  // Notepad's question before the text goes away
  if not FDoc.Modified or ((FDoc.Text = '') and (FFileName = '')) then
  begin
    AThen;
    Exit;
  end;
  MessageDlg('Do you want to save the changes to ' + DocName + '?', TMsgDlgType.mtConfirmation,
    [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo, TMsgDlgBtn.mbCancel],
    procedure(AResult: TModalResult)
    begin
      case AResult of
        mrYes: SaveDocument(AThen);
        mrNo: AThen;
      else
        FocusInput;
      end;
    end);
end;

procedure TMainWindow.NewDocument;
begin
  AskToSave(
    procedure
    begin
      FQueue := '';
      FFileName := '';
      FDoc.Load('', True);
      FViewOffset := 0;
      Refresh(400, 300);
      FocusInput;
    end);
end;

procedure TMainWindow.OpenDocument;
begin
  AskToSave(
    procedure
    begin
      FOpenDialog.Execute(
        procedure(AOk: Boolean)
        var
          Bytes: TBytes;
          Encoding: TEncoding;
          Skip: Integer;
        begin
          if AOk then
          try
            Bytes := TFile.ReadAllBytes(FOpenDialog.FileName);
            Encoding := nil;
            Skip := TEncoding.GetBufferEncoding(Bytes, Encoding, TEncoding.UTF8);
            FQueue := '';
            FDoc.Load(Encoding.GetString(Bytes, Skip, Length(Bytes) - Skip), True);
            FFileName := FOpenDialog.FileName;
            FViewOffset := 0;
            Refresh(400, 300);
          except
            on E: Exception do
              MessageDlg('The file could not be opened.' + sLineBreak + E.Message, TMsgDlgType.mtError, [TMsgDlgBtn.mbOK]);
          end;
          FocusInput;
        end);
    end);
end;

procedure TMainWindow.LoadState;
var
  Ini: TMemIniFile;
  FileName: string;
  Modified: Boolean;
  Caret: Integer;
begin
  Ini := TMemIniFile.Create(TPath.Combine(DataFolder, 'Settings.ini'));
  try
    FMixer.Volume := Ini.ReadInteger('Sound', 'Volume', 80) / 100;
    FMixer.Muted := Ini.ReadBool('Sound', 'Muted', False);
    FBell := Ini.ReadBool('Sound', 'Bell', True);
    FLampOn := Ini.ReadBool('Desk', 'Lamp', True);
    ApplyTheme(Ini.ReadInteger('Desk', 'Theme', 0));
    MenuStatusBar.IsChecked := Ini.ReadBool('Desk', 'StatusBar', True);
    if not MenuStatusBar.IsChecked then
      StatusBar.Visibility := TWinUIVisibility.Collapsed;
    ApplyColumns(Ini.ReadInteger('Desk', 'Columns', DefaultColumns), 1);
    ApplyDirection(Ini.ReadBool('Desk', 'RightToLeft', False));
    FFileName := Ini.ReadString('Document', 'FileName', '');
    Modified := Ini.ReadBool('Document', 'Modified', False);
    Caret := Ini.ReadInteger('Document', 'Caret', -1);
  finally
    Ini.Free;
  end;
  // The text comes back as it was left, with the caret where it was
  FileName := TPath.Combine(DataFolder, 'Sheet.txt');
  if not TFile.Exists(FileName) then
    Exit;
  FDoc.Load(TFile.ReadAllText(FileName, TEncoding.UTF8), not Modified);
  if Caret < 0 then
    Caret := Length(FDoc.Text);
  FDoc.SetCaret(Caret, False);
end;

procedure TMainWindow.SaveState;
var
  Ini: TMemIniFile;
begin
  try
    ForceDirectories(DataFolder);
    TFile.WriteAllText(TPath.Combine(DataFolder, 'Sheet.txt'),
      StringReplace(FDoc.Text, #10, sLineBreak, [rfReplaceAll]), TEncoding.UTF8);
    Ini := TMemIniFile.Create(TPath.Combine(DataFolder, 'Settings.ini'));
    try
      Ini.WriteInteger('Sound', 'Volume', Round(FMixer.Volume * 100));
      Ini.WriteBool('Sound', 'Muted', FMixer.Muted);
      Ini.WriteBool('Sound', 'Bell', FBell);
      Ini.WriteBool('Desk', 'Lamp', FLampOn);
      Ini.WriteInteger('Desk', 'Theme', FTheme);
      Ini.WriteBool('Desk', 'StatusBar', StatusBar.Visibility = TWinUIVisibility.Visible);
      Ini.WriteInteger('Desk', 'Columns', FDoc.Columns);
      Ini.WriteBool('Desk', 'RightToLeft', FRtl);
      Ini.WriteString('Document', 'FileName', FFileName);
      Ini.WriteBool('Document', 'Modified', FDoc.Modified);
      Ini.WriteInteger('Document', 'Caret', FDoc.Caret);
      Ini.UpdateFile;
    finally
      Ini.Free;
    end;
  except
    // A text that cannot be kept must not stop the app from closing
  end;
end;

procedure TMainWindow.TypeDemo;
const
  Demo = 'Dear friend,'#10#10'The night is quiet and the lamp is warm.'#10 +
    'Every key lands with a small, honest sound,'#10'and the words wait on the paper for the next.'#10#10 +
    'Made with RADWinUI, one letter at a';
begin
  FDoc.Load(Demo, True);
  FDoc.SetCaret(Length(Demo), False);
end;

procedure TMainWindow.FocusInput;
begin
  Input.Focus(TWinUIFocusState.Programmatic);
end;

procedure TMainWindow.WindowActivated(Sender: TObject; E: TWinUIWindowActivatedEventArgs);
begin
  // After the window comes to the front, once WinUI has finished with it
  if E.WindowActivationState <> TWinUIWindowActivationState.Deactivated then
    TWinUIApp.Queue(
      procedure
      begin
        FocusInput;
      end);
end;

procedure TMainWindow.RootLoaded(Sender: TObject);
begin
  FocusInput;
end;

{ Keyboard }

function NormalizeString(ANormForm: Integer; ASource: PWideChar; ASourceLength: Integer;
  ADest: PWideChar; ADestLength: Integer): Integer; stdcall; external kernel32 name 'NormalizeString';

function TMainWindow.KeyText(AKey: Cardinal): string;
const
  // Accent keys and the combining marks they put on the next letter
  Accents: string = '`'#$00B4'''^~'#$00A8'"'#$00B0#$00B8#$02C7;
  AccentMarks: string = #$0300#$0301#$0301#$0302#$0303#$0308#$0308#$030A#$0327#$030C;
  NormalizationC = 1;
var
  State: TKeyboardState;
  Buffer: array[0..15] of WideChar;
  Layout: HKL;
  Count, I: Integer;
  Mark, Combined: string;
begin
  // The characters a key gives with the keyboard layout of the user, read
  // straight from Windows. Flag 4 leaves the layout's own state untouched.
  Result := '';
  if not GetKeyboardState(State) then
    Exit;
  // Ctrl alone gives control characters; Ctrl with Alt is AltGr and gives letters
  if (State[VK_CONTROL] and $80 <> 0) and (State[VK_MENU] and $80 = 0) then
    Exit;
  Layout := GetKeyboardLayout(0);
  Count := ToUnicodeEx(AKey, MapVirtualKeyEx(AKey, 0, Layout), State, @Buffer[0], Length(Buffer), 4, Layout);
  if Count < 0 then
  begin
    FDeadKey := Buffer[0];
    Result := #0;  // taken, nothing to type yet
    Exit;
  end;
  for I := 0 to Count - 1 do
    if Buffer[I] >= ' ' then
      Result := Result + Buffer[I];
  if (FDeadKey <> #0) and (Result <> '') then
  begin
    if Result = ' ' then
      Result := FDeadKey
    else
    begin
      I := Pos(FDeadKey, Accents);
      Combined := '';
      if I > 0 then
      begin
        Mark := Result[1] + AccentMarks[I];
        SetLength(Combined, 8);
        Count := NormalizeString(NormalizationC, PWideChar(Mark), Length(Mark), PWideChar(Combined), Length(Combined));
        if Count = 1 then
          SetLength(Combined, 1)
        else
          Combined := '';
      end;
      if Combined <> '' then
        Result := Combined + Copy(Result, 2, MaxInt)
      else
        Result := FDeadKey + Result;
    end;
    FDeadKey := #0;
  end;
end;

procedure TMainWindow.InputPreviewKeyDown(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
var
  Ctrl, Shift, Alt: Boolean;
  Text: string;
  C: Char;
begin
  // Shift, Ctrl and Alt alone do nothing yet. Ctrl and Shift of one side,
  // released with no other key in between, set the writing direction as in Notepad.
  if (Ord(E.Key) in [VK_SHIFT, VK_CONTROL, VK_MENU]) or
    ((Ord(E.Key) >= VK_LSHIFT) and (Ord(E.Key) <= VK_RMENU)) then
  begin
    if GetKeyState(VK_MENU) < 0 then
      FChord := 0
    else if (GetKeyState(VK_LCONTROL) < 0) and (GetKeyState(VK_LSHIFT) < 0) and
      (GetKeyState(VK_RCONTROL) >= 0) and (GetKeyState(VK_RSHIFT) >= 0) then
      FChord := 1
    else if (GetKeyState(VK_RCONTROL) < 0) and (GetKeyState(VK_RSHIFT) < 0) and
      (GetKeyState(VK_LCONTROL) >= 0) and (GetKeyState(VK_LSHIFT) >= 0) then
      FChord := 2
    else if (GetKeyState(VK_CONTROL) < 0) and (GetKeyState(VK_SHIFT) < 0) then
      FChord := 0;
    Exit;
  end;
  FChord := 0;
  Alt := GetKeyState(VK_MENU) < 0;
  Ctrl := GetKeyState(VK_CONTROL) < 0;
  Shift := GetKeyState(VK_SHIFT) < 0;
  // Alt alone opens the menus
  if Alt and not Ctrl then
    Exit;
  // An input method (Chinese, Japanese, Korean...) types through the text box itself
  if FComposing or (Ord(E.Key) = 229) then
    Exit;
  FQueue := '';
  if not Alt and DoKey(E.Key, Ctrl, Shift) then
  begin
    E.Handled := True;
    Exit;
  end;
  // Letters are typed from here, and the key does not reach the text box
  Text := KeyText(Ord(E.Key));
  if Text = '' then
    Exit;
  E.Handled := True;
  if Text = #0 then
    Exit;
  for C in Text do
    TypeText(C);
end;

procedure TMainWindow.InputPreviewKeyUp(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
var
  Chord: Integer;
begin
  if FChord = 0 then
    Exit;
  if not ((Ord(E.Key) in [VK_SHIFT, VK_CONTROL]) or (Ord(E.Key) in [VK_LSHIFT..VK_RCONTROL])) then
    Exit;
  Chord := FChord;
  FChord := 0;
  if (Chord = 2) <> FRtl then
    ApplyDirection(Chord = 2);
end;

procedure TMainWindow.InputTextChanged(Sender: TObject);
var
  Text: string;
begin
  Text := Input.Text;
  if FComposing or (Text = '') then
    Exit;
  Input.Text := '';
  // Keys are typed in InputPreviewKeyDown. Only the text of an input method
  // arrives here, and anything else that slipped through is dropped.
  if not FImeText then
    Exit;
  FImeText := False;
  Text := TTypewriterDocument.Clean(Text, FDoc.CaretCol);
  FQueue := '';
  if TypeText(Text, False) then
    FMixer.Play(FSynth.KeyStrike(True), 1);
end;

procedure TMainWindow.InputCompositionStarted(Sender: TObject);
begin
  FComposing := True;
  FImeText := True;
end;

procedure TMainWindow.InputCompositionEnded(Sender: TObject);
begin
  FComposing := False;
  TWinUIApp.Queue(
    procedure
    begin
      InputTextChanged(nil);
    end);
end;

{ The mouse }

function TMainWindow.StagePoint(E: TWinUIPointerRoutedEventArgs): TWinUIPoint;
begin
  Result := E.GetCurrentPoint(Stage).Position;
end;

function TMainWindow.OnPaper(const APoint: TWinUIPoint): Boolean;
begin
  Result := (APoint.X >= FPaperLeft) and (APoint.X <= FPaperLeft + PaperWidth) and
    (APoint.Y >= 60) and (APoint.Y <= 640);
end;

function TMainWindow.OnGrip(const APoint: TWinUIPoint): Boolean;
begin
  Result := (APoint.Y >= 150) and (APoint.Y <= 600) and
    ((Abs(APoint.X - FPaperLeft) <= 10) or (Abs(APoint.X - (FPaperLeft + PaperWidth)) <= 10));
end;

function TMainWindow.OffsetAtPoint(const APoint: TWinUIPoint): Integer;
var
  Slot, Col, First, Row: Integer;
begin
  // Positions come from the stage and the known layout of the sheet, so the
  // sliding of the sheet on the compositor does not matter
  Slot := FShownSlot + Floor((APoint.Y - PlatenY + 2) / LineHeight);
  Slot := EnsureRange(Slot, 0, LinesPerPage - 1);
  First := FDoc.FirstRowOfPage(FViewPage);
  Row := First + Slot;
  if (Row >= FDoc.RowCount) or (FDoc.Rows[Row].Page <> FViewPage) then
  begin
    // Below the last line of the page: its last row
    Row := First;
    while (Row + 1 < FDoc.RowCount) and (FDoc.Rows[Row + 1].Page = FViewPage) do
      Inc(Row);
  end;
  Col := ColAtX(FDoc.RowText(Row), (APoint.X - FPaperLeft - PaperMargin) / CharWidth, FDoc.Columns, FRtl);
  Result := FDoc.OffsetAt(Row, Col);
end;

procedure TMainWindow.ResizeTo(const APoint: TWinUIPoint);
var
  Columns: Integer;
begin
  // The paper stays centred, so the edge is half the paper's width from the middle
  Columns := Round((Abs(APoint.X - StageWidth / 2) * 2 - 2 * PaperMargin) / CharWidth);
  Columns := EnsureRange(Columns, MinColumns, MaxColumns);
  if Columns <> FDoc.Columns then
    ApplyColumns(Columns, 60);
end;

procedure TMainWindow.StagePointerPressed(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
var
  Point: TWinUIPoint;
begin
  if not E.GetCurrentPoint(Stage).Properties.IsLeftButtonPressed or FAnimating then
    Exit;
  Point := StagePoint(E);
  FQueue := '';
  if OnGrip(Point) then
  begin
    FDragMode := dmResize;
    WidthBadge.Visibility := TWinUIVisibility.Visible;
    GripLeft.Opacity := 0.9;
    GripRight.Opacity := 0.9;
  end
  else if OnPaper(Point) then
  begin
    // The caret goes where the paper was clicked; the paper stays where it is
    // until the next letter is typed
    FDragMode := dmSelect;
    FDoc.SetCaret(OffsetAtPoint(Point), GetKeyState(VK_SHIFT) < 0);
    FViewOffset := FDoc.Rows[FDoc.CaretRow].Slot - FShownSlot;
    Refresh(140, 200);
  end
  else
    Exit;
  Stage.CapturePointer(E.Pointer);
  E.Handled := True;
end;

procedure TMainWindow.StagePointerMoved(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
var
  Point: TWinUIPoint;
  Offset: Integer;
begin
  Point := StagePoint(E);
  case FDragMode of
    dmResize: ResizeTo(Point);
    dmSelect:
      begin
        Offset := OffsetAtPoint(Point);
        if Offset <> FDoc.Caret then
        begin
          FDoc.Select(FDoc.Anchor, Offset);
          FViewOffset := FDoc.Rows[FDoc.CaretRow].Slot - FShownSlot;
          Refresh(140, 200);
        end;
      end;
  else
    // The edges light up under the mouse to show they can be dragged
    if OnGrip(Point) then
    begin
      GripLeft.Opacity := 0.7;
      GripRight.Opacity := 0.7;
    end
    else
    begin
      GripLeft.Opacity := 0.25;
      GripRight.Opacity := 0.25;
    end;
  end;
end;

procedure TMainWindow.StagePointerReleased(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
begin
  if FDragMode <> dmNone then
    Stage.ReleasePointerCapture(E.Pointer);
  StagePointerCaptureLost(Sender, E);
  FocusInput;
end;

procedure TMainWindow.StagePointerCaptureLost(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
begin
  if FDragMode = dmResize then
  begin
    WidthBadge.Visibility := TWinUIVisibility.Collapsed;
    GripLeft.Opacity := 0.25;
    GripRight.Opacity := 0.25;
  end;
  FDragMode := dmNone;
end;

procedure TMainWindow.StageDoubleTapped(Sender: TObject; E: TWinUIDoubleTappedRoutedEventArgs);
var
  Point: TWinUIPoint;
begin
  Point := E.GetPosition(Stage);
  if not OnPaper(Point) or OnGrip(Point) then
    Exit;
  FDoc.SelectWordAt(OffsetAtPoint(Point));
  FViewOffset := FDoc.Rows[FDoc.CaretRow].Slot - FShownSlot;
  Refresh(140, 200);
  E.Handled := True;
end;

procedure TMainWindow.StagePointerWheelChanged(Sender: TObject; E: TWinUIPointerRoutedEventArgs);
var
  Delta: Integer;
begin
  // The wheel turns the platen to read the lines above and below; typing turns it back
  Delta := E.GetCurrentPoint(Stage).Properties.MouseWheelDelta;
  if GetKeyState(VK_CONTROL) < 0 then
  begin
    // Ctrl and the wheel make the paper wider or narrower
    if Delta > 0 then
      ApplyColumns(FDoc.Columns + 2)
    else if Delta < 0 then
      ApplyColumns(FDoc.Columns - 2);
  end
  else if Delta > 0 then
    TurnPlaten(1)
  else if Delta < 0 then
    TurnPlaten(-1);
  E.Handled := True;
end;

{ File menu }

procedure TMainWindow.MenuNewClick(Sender: TObject);
begin
  NewDocument;
end;

procedure TMainWindow.MenuOpenClick(Sender: TObject);
begin
  OpenDocument;
end;

procedure TMainWindow.MenuSaveClick(Sender: TObject);
begin
  SaveDocument(nil);
end;

procedure TMainWindow.MenuSaveAsClick(Sender: TObject);
begin
  SaveDocumentAs(nil);
end;

procedure TMainWindow.MenuExitClick(Sender: TObject);
begin
  Close;
end;

{ Edit menu }

procedure TMainWindow.MenuUndoClick(Sender: TObject);
begin
  UndoStep(False);
  FocusInput;
end;

procedure TMainWindow.MenuRedoClick(Sender: TObject);
begin
  UndoStep(True);
  FocusInput;
end;

procedure TMainWindow.MenuCutClick(Sender: TObject);
begin
  CutSelection;
  FocusInput;
end;

procedure TMainWindow.MenuCopyClick(Sender: TObject);
begin
  CopySelection;
  FocusInput;
end;

procedure TMainWindow.MenuPasteClick(Sender: TObject);
begin
  PasteClipboard;
  FocusInput;
end;

procedure TMainWindow.MenuTypeClipboardClick(Sender: TObject);
begin
  TypeClipboard;
  FocusInput;
end;

procedure TMainWindow.MenuDeleteClick(Sender: TObject);
begin
  if FDoc.HasSelection then
    EraseBack(False);
  FocusInput;
end;

procedure TMainWindow.MenuSelectAllClick(Sender: TObject);
begin
  FDoc.SelectAll;
  Refresh(140, 200);
  FocusInput;
end;

procedure TMainWindow.MenuTimeDateClick(Sender: TObject);
begin
  TypeText(FormatDateTime('t ddddd', Now));
  FocusInput;
end;

procedure TMainWindow.MenuPageBreakClick(Sender: TObject);
begin
  TypeText(PageBreak);
  FocusInput;
end;

{ View menu }

procedure TMainWindow.ThemeLightClick(Sender: TObject);
begin
  ApplyTheme(1);
  FocusInput;
end;

procedure TMainWindow.ThemeDarkClick(Sender: TObject);
begin
  ApplyTheme(2);
  FocusInput;
end;

procedure TMainWindow.ThemeSystemClick(Sender: TObject);
begin
  ApplyTheme(0);
  FocusInput;
end;

procedure TMainWindow.Width40Click(Sender: TObject);
begin
  ApplyColumns(40);
  FocusInput;
end;

procedure TMainWindow.Width54Click(Sender: TObject);
begin
  ApplyColumns(54);
  FocusInput;
end;

procedure TMainWindow.Width64Click(Sender: TObject);
begin
  ApplyColumns(64);
  FocusInput;
end;

procedure TMainWindow.Width72Click(Sender: TObject);
begin
  ApplyColumns(72);
  FocusInput;
end;

procedure TMainWindow.MenuWiderClick(Sender: TObject);
begin
  ApplyColumns(FDoc.Columns + 2);
  FocusInput;
end;

procedure TMainWindow.MenuNarrowerClick(Sender: TObject);
begin
  ApplyColumns(FDoc.Columns - 2);
  FocusInput;
end;

procedure TMainWindow.MenuPrevPageClick(Sender: TObject);
begin
  GoToPage(FDoc.CaretPage - 1);
  FocusInput;
end;

procedure TMainWindow.MenuNextPageClick(Sender: TObject);
begin
  GoToPage(FDoc.CaretPage + 1);
  FocusInput;
end;

procedure TMainWindow.MenuLampClick(Sender: TObject);
begin
  FLampOn := MenuLamp.IsChecked;
  UpdateLamp;
  FocusInput;
end;

procedure TMainWindow.MenuRightToLeftClick(Sender: TObject);
begin
  ApplyDirection(MenuRightToLeft.IsChecked);
  FocusInput;
end;

procedure TMainWindow.MenuStatusBarClick(Sender: TObject);
begin
  if MenuStatusBar.IsChecked then
    StatusBar.Visibility := TWinUIVisibility.Visible
  else
    StatusBar.Visibility := TWinUIVisibility.Collapsed;
  FocusInput;
end;

{ Sound menu }

procedure TMainWindow.MenuSoundClick(Sender: TObject);
begin
  FMixer.Muted := not FMixer.Muted;
  if FMixer.Muted then
    FMixer.Silence;
  UpdateSoundMenu;
  FocusInput;
end;

procedure TMainWindow.MenuBellClick(Sender: TObject);
begin
  FBell := MenuBell.IsChecked;
  UpdateSoundMenu;
  FocusInput;
end;

procedure TMainWindow.Volume25Click(Sender: TObject);
begin
  ApplyVolume(25);
  FocusInput;
end;

procedure TMainWindow.Volume50Click(Sender: TObject);
begin
  ApplyVolume(50);
  FocusInput;
end;

procedure TMainWindow.Volume80Click(Sender: TObject);
begin
  ApplyVolume(80);
  FocusInput;
end;

procedure TMainWindow.Volume100Click(Sender: TObject);
begin
  ApplyVolume(100);
  FocusInput;
end;

{ Page bar }

procedure TMainWindow.FirstPageButtonClick(Sender: TObject);
begin
  GoToPage(0);
end;

procedure TMainWindow.PrevPageButtonClick(Sender: TObject);
begin
  GoToPage(FDoc.CaretPage - 1);
end;

procedure TMainWindow.NextPageButtonClick(Sender: TObject);
begin
  GoToPage(FDoc.CaretPage + 1);
end;

procedure TMainWindow.LastPageButtonClick(Sender: TObject);
begin
  GoToPage(FDoc.PageCount - 1);
end;

procedure TMainWindow.NewPageButtonClick(Sender: TObject);
begin
  // A new page after the end of the text
  FDoc.SetCaret(Length(FDoc.Text), False);
  TypeText(PageBreak);
end;

{ Smoke test: types, edits, undoes, adds a page and changes the paper without a
  hand on the keyboard, then writes what it found to %TEMP%\Typewriter-smoke-test.txt }

procedure TMainWindow.SmokeCheck(const AName: string; AOk: Boolean);
begin
  FSmokeReport.Add(AName + ': ' + BoolToStr(AOk, True));
end;

procedure TMainWindow.RunSmokeTest;
var
  I, Visible: Integer;
  Block: TWinUITextBlock;
  View: TSlotView;
  Expected: string;
begin
  FSmokeReport := TStringList.Create;
  for I := 1 to 60 do
    TypeText('a');
  SmokeCheck('wrap at the margin', (FDoc.CaretRow = 1) and (FDoc.CaretCol = 6));
  DoKey(TWinUIVirtualKey.Back, False, False);
  SmokeCheck('backspace', FDoc.CaretCol = 5);
  DoKey(TWinUIVirtualKey.Enter, False, False);
  TypeText('Z');
  TypeText(' ');
  TypeText(#$0416);
  Expected := StringOfChar('a', 59) + #10 + 'Z ' + #$0416;
  SmokeCheck('text', FDoc.Text = Expected);
  Visible := 0;
  for View in FSlots do
    if View <> nil then
      for Block in View.Glyphs do
        if Block.Visibility = TWinUIVisibility.Visible then
          Inc(Visible);
  SmokeCheck('letters on the sheet', Visible = 59 + 2);
  DoKey(TWinUIVirtualKey.Z, True, False);
  SmokeCheck('undo', FDoc.Text = StringOfChar('a', 59) + #10 + 'Z ');
  DoKey(TWinUIVirtualKey.Y, True, False);
  SmokeCheck('redo', FDoc.Text = Expected);
  DoKey(TWinUIVirtualKey.Left, True, True);
  SmokeCheck('select a word', FDoc.SelText = #$0416);
  DoKey(TWinUIVirtualKey.A, True, False);
  DoKey(TWinUIVirtualKey.Delete, False, False);
  SmokeCheck('select all and delete', (FDoc.Text = '') and (Placeholder.Visibility = TWinUIVisibility.Visible));
  DoKey(TWinUIVirtualKey.Z, True, False);
  SmokeCheck('undo the delete', FDoc.Text = Expected);
  DoKey(TWinUIVirtualKey.End, True, False);
  DoKey(TWinUIVirtualKey.Enter, True, False);
  SmokeCheck('new page', (FDoc.PageCount = 2) and (FDoc.CaretPage = 1));
  FSmokePhase := 1;
  FSmokeTimer := TWinUITimer.Create;
  FSmokeTimer.Interval := 1500;
  FSmokeTimer.OnTimer := SmokeTick;
  FSmokeTimer.Enabled := True;
end;

procedure TMainWindow.SmokeTick(Sender: TObject);
begin
  case FSmokePhase of
    1:
      begin
        SmokeCheck('page turned', (FViewPage = 1) and (PageNumberText.Text = 'Page 2 of 2') and not FAnimating);
        ApplyColumns(30);
        SmokeCheck('narrow paper', (FDoc.Columns = 30) and (Paper.Width = 30 * CharWidth + 2 * PaperMargin) and
          (FDoc.Rows[1].Len = 29));
        FirstPageButtonClick(nil);
      end;
    2:
      begin
        SmokeCheck('back to page 1', (FViewPage = 0) and (FDoc.Caret = 0));
        // Right to left: the Persian word salam starts at the right margin, joined
        FDoc.Load(#$0633#$0644#$0627#$0645, True);
        FDoc.SetCaret(4, False);
        ApplyDirection(True);
        SmokeCheck('right to left', Copy(FSlots[0].Text, FDoc.Columns - 3, 4) = #$FEE1#$FE8E#$FEE0#$FEB3);
        SmokeCheck('right to left caret', CaretCell = FDoc.Columns - 5);
        ApplyDirection(False);
        FSmokeTimer.Enabled := False;
        FSmokeReport.SaveToFile(TPath.Combine(TPath.GetTempPath, 'Typewriter-smoke-test.txt'));
        Close;
      end;
  end;
  Inc(FSmokePhase);
end;

{ README pictures: Typewriter.exe -pictures <folder> types a few lines and
  saves dark.png and light.png of the whole window there, then quits }

procedure TMainWindow.TakePicture(const AName: string);
begin
  Inc(FPicturesPending);
  SaveSnapshot(Self, Root, TPath.Combine(FPictureFolder, AName),
    procedure(const AError: string)
    begin
      if AError <> '' then
        TFile.WriteAllText(TPath.Combine(FPictureFolder, ChangeFileExt(AName, '-error.txt')), AError);
      Dec(FPicturesPending);
    end);
end;

procedure TMainWindow.PictureTick(Sender: TObject);
begin
  case FPictureStep of
    0:
      begin
        ForceDirectories(FPictureFolder);
        ApplyTheme(2);
        FPictureTimer.Interval := 900;
      end;
    1: TakePicture('dark.png');
    2: ApplyTheme(1);
    3: TakePicture('light.png');
  else
    if FPicturesPending = 0 then
    begin
      FPictureTimer.Enabled := False;
      Close;
    end;
  end;
  Inc(FPictureStep);
end;

end.
