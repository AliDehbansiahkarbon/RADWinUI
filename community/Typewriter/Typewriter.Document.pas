unit Typewriter.Document;

{
  The text on the typewriter, without anything on screen: the characters, the
  caret and the selection, the wrapping into lines of the paper's width, the
  pages, and undo and redo.

  The text keeps #10 between lines and #12 for a page break. Offsets count
  from 0: offset 0 is before the first character, Length(Text) after the last.
  Long lines wrap at the last space that fits, as in Notepad with word wrap,
  so a line of the text may take several rows of the paper. Rows fill pages
  of LinesPerPage rows each, and a page break starts the next page.

  The unit uses only the System unit, so its logic can be tested anywhere.
}

interface

const
  PageBreak = #12;

type
  /// <summary>One row of the paper: a piece of one line of the text.</summary>
  TTypeRow = record
    Start: Integer;       // offset of its first character
    Len: Integer;         // characters in it, a space hanging past the margin included
    Page: Integer;        // from 0
    Slot: Integer;        // the row on its page, from 0
    LastOfLine: Boolean;  // a line break, a page break or the end of the text follows
  end;

  TTypeMove = (tmLeft, tmRight, tmWordLeft, tmWordRight, tmUp, tmDown,
    tmRowStart, tmRowEnd, tmDocStart, tmDocEnd, tmPageUp, tmPageDown);

  TTypeEditKind = (tekTyping, tekDeleteBack, tekDeleteForward, tekOther);

  TTypeEdit = record
    Id: Integer;
    Kind: TTypeEditKind;
    Pos: Integer;
    Removed: string;
    Inserted: string;
    CaretBefore, AnchorBefore: Integer;
    CaretAfter, AnchorAfter: Integer;
  end;

  TTypewriterDocument = class
  private
    FText: string;
    FCaret: Integer;
    FAnchor: Integer;
    FGoalCol: Integer;            // the column Up and Down keep, -1 for the caret's own
    FColumns: Integer;
    FLinesPerPage: Integer;
    FRows: array of TTypeRow;
    FRowCount: Integer;
    FUndo: array of TTypeEdit;
    FUndoCount: Integer;
    FRedo: array of TTypeEdit;
    FRedoCount: Integer;
    FNextId: Integer;
    FSavedId: Integer;
    FMergeOpen: Boolean;          // the next edit may join the last one in the undo list
    procedure Layout;
    procedure AddRow(AStart, ALen: Integer; ALastOfLine: Boolean; var APage, ASlot: Integer);
    procedure SetColumns(AValue: Integer);
    procedure SetLinesPerPage(AValue: Integer);
    function GetRow(AIndex: Integer): TTypeRow;
    function GetSelStart: Integer;
    function GetSelLength: Integer;
    function GetModified: Boolean;
    function StateId: Integer;
    function CharClass(AOffset: Integer): Integer;
    function WordLeftOf(AOffset: Integer): Integer;
    function WordRightOf(AOffset: Integer): Integer;
    function MaxCol(ARow: Integer): Integer;
    procedure PushUndo(const AEdit: TTypeEdit);
    procedure ReplaceRange(AFrom, ATo: Integer; const AText: string; AKind: TTypeEditKind);
    procedure Apply(AFrom, ALength: Integer; const AText: string);
  public
    constructor Create(AColumns, ALinesPerPage: Integer);

    /// <summary>Replaces the whole text, with an empty undo list. ASaved marks it as saved.</summary>
    procedure Load(const AText: string; ASaved: Boolean);
    /// <summary>Text from outside: line ends become #10, tabs spaces, other control characters go.</summary>
    class function Clean(const AText: string; AColumn: Integer = 0): string; static;

    // Rows and pages
    function RowOf(AOffset: Integer): Integer;
    function ColOf(AOffset: Integer): Integer;
    function RowText(ARow: Integer): string;
    function FirstRowOfPage(APage: Integer): Integer;
    function PageCount: Integer;
    function OffsetAt(ARow, ACol: Integer): Integer;
    function CaretRow: Integer;
    function CaretCol: Integer;
    function CaretPage: Integer;

    // Caret and selection
    procedure Move(AMove: TTypeMove; AExtend: Boolean);
    procedure SetCaret(AOffset: Integer; AExtend: Boolean);
    procedure Select(AAnchor, ACaret: Integer);
    procedure SelectAll;
    procedure SelectWordAt(AOffset: Integer);
    procedure GoToPage(APage: Integer);
    function SelText: string;
    function HasSelection: Boolean;

    // Editing
    procedure InsertText(const AText: string; AKind: TTypeEditKind = tekOther);
    procedure TypeChar(AChar: Char);
    procedure DeleteBack(AWord: Boolean);
    procedure DeleteForward(AWord: Boolean);
    procedure DeleteSelection;
    function CanUndo: Boolean;
    function CanRedo: Boolean;
    procedure Undo;
    procedure Redo;
    /// <summary>The next edit starts its own step in the undo list.</summary>
    procedure BreakUndoGroup;
    procedure MarkSaved;

    // Counts for the status bar
    procedure LineAndColumn(out ALine, ACol: Integer);
    function CharCount: Integer;
    function WordCount: Integer;

    property Text: string read FText;
    property Caret: Integer read FCaret;
    property Anchor: Integer read FAnchor;
    property SelStart: Integer read GetSelStart;
    property SelLength: Integer read GetSelLength;
    property Columns: Integer read FColumns write SetColumns;
    property LinesPerPage: Integer read FLinesPerPage write SetLinesPerPage;
    property RowCount: Integer read FRowCount;
    property Rows[AIndex: Integer]: TTypeRow read GetRow;
    property Modified: Boolean read GetModified;
  end;

implementation

const
  MaxUndo = 4000;

function IsBreak(AChar: Char): Boolean; inline;
begin
  Result := (AChar = #10) or (AChar = PageBreak);
end;

function Min(A, B: Integer): Integer; inline;
begin
  if A < B then Result := A else Result := B;
end;

function Max(A, B: Integer): Integer; inline;
begin
  if A > B then Result := A else Result := B;
end;

function Clamp(AValue, ALow, AHigh: Integer): Integer; inline;
begin
  Result := Max(ALow, Min(AHigh, AValue));
end;

{ TTypewriterDocument }

constructor TTypewriterDocument.Create(AColumns, ALinesPerPage: Integer);
begin
  inherited Create;
  FColumns := Max(8, AColumns);
  FLinesPerPage := Max(4, ALinesPerPage);
  FGoalCol := -1;
  Layout;
end;

class function TTypewriterDocument.Clean(const AText: string; AColumn: Integer): string;
const
  TabSize = 5;
var
  I, Count, Col: Integer;
  C: Char;
  procedure Put(AChar: Char);
  begin
    if Count >= Length(Result) then
      SetLength(Result, Length(Result) * 2 + 16);
    Inc(Count);
    Result[Count] := AChar;
  end;
begin
  Result := '';
  SetLength(Result, Length(AText));
  Count := 0;
  Col := AColumn;
  I := 1;
  while I <= Length(AText) do
  begin
    C := AText[I];
    if C = #13 then
    begin
      // CR LF and a lone CR are one line break each
      Put(#10);
      Col := 0;
      if (I < Length(AText)) and (AText[I + 1] = #10) then
        Inc(I);
    end
    else if IsBreak(C) then
    begin
      Put(C);
      Col := 0;
    end
    else if C = #9 then
      repeat
        Put(' ');
        Inc(Col);
      until Col mod TabSize = 0
    else if (C >= ' ') and (C <> #127) and (C <> #$FEFF) then
    begin
      Put(C);
      Inc(Col);
    end;
    Inc(I);
  end;
  SetLength(Result, Count);
end;

procedure TTypewriterDocument.Load(const AText: string; ASaved: Boolean);
begin
  FText := Clean(AText);
  FCaret := 0;
  FAnchor := 0;
  FGoalCol := -1;
  FUndoCount := 0;
  FRedoCount := 0;
  FMergeOpen := False;
  if ASaved then
    FSavedId := 0
  else
    FSavedId := -1;
  Layout;
end;

{ Layout }

procedure TTypewriterDocument.AddRow(AStart, ALen: Integer; ALastOfLine: Boolean; var APage, ASlot: Integer);
begin
  if FRowCount >= Length(FRows) then
    SetLength(FRows, Length(FRows) * 2 + 64);
  FRows[FRowCount].Start := AStart;
  FRows[FRowCount].Len := ALen;
  FRows[FRowCount].Page := APage;
  FRows[FRowCount].Slot := ASlot;
  FRows[FRowCount].LastOfLine := ALastOfLine;
  Inc(FRowCount);
  Inc(ASlot);
  if ASlot >= FLinesPerPage then
  begin
    ASlot := 0;
    Inc(APage);
  end;
end;

procedure TTypewriterDocument.Layout;
var
  LineStart, LineEnd, S, P, Total, Page, Slot: Integer;
begin
  FRowCount := 0;
  Page := 0;
  Slot := 0;
  Total := Length(FText);
  LineStart := 0;
  repeat
    LineEnd := LineStart;
    while (LineEnd < Total) and not IsBreak(FText[LineEnd + 1]) do
      Inc(LineEnd);
    // Wrap the line [LineStart, LineEnd) into rows of at most FColumns letters
    S := LineStart;
    while LineEnd - S > FColumns do
    begin
      // The last space that still fits ends the row. A space right at the
      // margin hangs past it, as Notepad keeps it at the end of the row.
      P := S + FColumns;
      while (P > S) and (FText[P + 1] <> ' ') do
        Dec(P);
      if P > S then
      begin
        AddRow(S, P - S + 1, False, Page, Slot);
        S := P + 1;
      end
      else
      begin
        // One word longer than the line: it breaks at the margin
        AddRow(S, FColumns, False, Page, Slot);
        Inc(S, FColumns);
      end;
    end;
    AddRow(S, LineEnd - S, True, Page, Slot);
    if LineEnd >= Total then
      Break;
    // A page break sends the next line to the top of a new page
    if (FText[LineEnd + 1] = PageBreak) and (Slot <> 0) then
    begin
      Slot := 0;
      Inc(Page);
    end;
    LineStart := LineEnd + 1;
  until False;
end;

procedure TTypewriterDocument.SetColumns(AValue: Integer);
begin
  AValue := Max(8, AValue);
  if AValue = FColumns then
    Exit;
  FColumns := AValue;
  FGoalCol := -1;
  Layout;
end;

procedure TTypewriterDocument.SetLinesPerPage(AValue: Integer);
begin
  AValue := Max(4, AValue);
  if AValue = FLinesPerPage then
    Exit;
  FLinesPerPage := AValue;
  Layout;
end;

function TTypewriterDocument.GetRow(AIndex: Integer): TTypeRow;
begin
  Result := FRows[AIndex];
end;

function TTypewriterDocument.RowOf(AOffset: Integer): Integer;
var
  Lo, Hi, Mid: Integer;
begin
  // The last row that starts at or before AOffset. At a soft wrap the offset
  // belongs to the start of the next row, as the caret in a word processor.
  Lo := 0;
  Hi := FRowCount - 1;
  while Lo < Hi do
  begin
    Mid := (Lo + Hi + 1) div 2;
    if FRows[Mid].Start <= AOffset then
      Lo := Mid
    else
      Hi := Mid - 1;
  end;
  Result := Lo;
end;

function TTypewriterDocument.ColOf(AOffset: Integer): Integer;
begin
  Result := AOffset - FRows[RowOf(AOffset)].Start;
end;

function TTypewriterDocument.RowText(ARow: Integer): string;
begin
  Result := Copy(FText, FRows[ARow].Start + 1, FRows[ARow].Len);
end;

function TTypewriterDocument.FirstRowOfPage(APage: Integer): Integer;
var
  Lo, Hi, Mid: Integer;
begin
  // The first row whose page is APage or later
  Lo := 0;
  Hi := FRowCount - 1;
  while Lo < Hi do
  begin
    Mid := (Lo + Hi) div 2;
    if FRows[Mid].Page >= APage then
      Hi := Mid
    else
      Lo := Mid + 1;
  end;
  Result := Lo;
end;

function TTypewriterDocument.PageCount: Integer;
begin
  Result := FRows[FRowCount - 1].Page + 1;
end;

function TTypewriterDocument.MaxCol(ARow: Integer): Integer;
begin
  // The caret can stand after the last letter only where the line ends.
  // At a soft wrap that place is the start of the next row.
  if FRows[ARow].LastOfLine then
    Result := FRows[ARow].Len
  else
    Result := Max(0, FRows[ARow].Len - 1);
end;

function TTypewriterDocument.OffsetAt(ARow, ACol: Integer): Integer;
begin
  ARow := Clamp(ARow, 0, FRowCount - 1);
  Result := FRows[ARow].Start + Clamp(ACol, 0, MaxCol(ARow));
end;

function TTypewriterDocument.CaretRow: Integer;
begin
  Result := RowOf(FCaret);
end;

function TTypewriterDocument.CaretCol: Integer;
begin
  Result := ColOf(FCaret);
end;

function TTypewriterDocument.CaretPage: Integer;
begin
  Result := FRows[CaretRow].Page;
end;

{ Caret and selection }

function TTypewriterDocument.GetSelStart: Integer;
begin
  Result := Min(FCaret, FAnchor);
end;

function TTypewriterDocument.GetSelLength: Integer;
begin
  Result := Abs(FCaret - FAnchor);
end;

function TTypewriterDocument.HasSelection: Boolean;
begin
  Result := FCaret <> FAnchor;
end;

function TTypewriterDocument.SelText: string;
begin
  Result := Copy(FText, SelStart + 1, SelLength);
end;

function TTypewriterDocument.CharClass(AOffset: Integer): Integer;
var
  C: Char;
begin
  // 0 space, 1 letters and digits, 2 punctuation, 3 a line or page break
  C := FText[AOffset + 1];
  if IsBreak(C) then
    Result := 3
  else if C = ' ' then
    Result := 0
  else if (C >= #$80) or ((C >= '0') and (C <= '9')) or ((C >= 'A') and (C <= 'Z')) or
    ((C >= 'a') and (C <= 'z')) or (C = '_') then
    Result := 1
  else
    Result := 2;
end;

function TTypewriterDocument.WordRightOf(AOffset: Integer): Integer;
var
  Kind: Integer;
begin
  // Ctrl+Right: over the rest of this word, then over the spaces after it
  Result := AOffset;
  if Result >= Length(FText) then
    Exit;
  Kind := CharClass(Result);
  if Kind = 3 then
    Exit(Result + 1);
  if Kind <> 0 then
    while (Result < Length(FText)) and (CharClass(Result) = Kind) do
      Inc(Result);
  while (Result < Length(FText)) and (CharClass(Result) = 0) do
    Inc(Result);
end;

function TTypewriterDocument.WordLeftOf(AOffset: Integer): Integer;
var
  Kind: Integer;
begin
  // Ctrl+Left: back over spaces, then to the start of the word before them
  Result := AOffset;
  while (Result > 0) and (CharClass(Result - 1) = 0) do
    Dec(Result);
  if Result = 0 then
    Exit;
  Kind := CharClass(Result - 1);
  if Kind = 3 then
  begin
    if Result = AOffset then
      Dec(Result);
    Exit;
  end;
  while (Result > 0) and (CharClass(Result - 1) = Kind) do
    Dec(Result);
end;

procedure TTypewriterDocument.SetCaret(AOffset: Integer; AExtend: Boolean);
begin
  FCaret := Clamp(AOffset, 0, Length(FText));
  if not AExtend then
    FAnchor := FCaret;
  FGoalCol := -1;
  FMergeOpen := False;
end;

procedure TTypewriterDocument.Select(AAnchor, ACaret: Integer);
begin
  FAnchor := Clamp(AAnchor, 0, Length(FText));
  FCaret := Clamp(ACaret, 0, Length(FText));
  FGoalCol := -1;
  FMergeOpen := False;
end;

procedure TTypewriterDocument.SelectAll;
begin
  Select(0, Length(FText));
end;

procedure TTypewriterDocument.SelectWordAt(AOffset: Integer);
var
  First, Last, Kind: Integer;
begin
  AOffset := Clamp(AOffset, 0, Length(FText));
  if AOffset >= Length(FText) then
  begin
    if AOffset = 0 then
      Exit;
    Dec(AOffset);
  end;
  Kind := CharClass(AOffset);
  if Kind = 3 then
  begin
    Select(AOffset, AOffset);
    Exit;
  end;
  First := AOffset;
  while (First > 0) and (CharClass(First - 1) = Kind) do
    Dec(First);
  Last := AOffset + 1;
  while (Last < Length(FText)) and (CharClass(Last) = Kind) do
    Inc(Last);
  // A word takes its trailing spaces along, as in Notepad
  if Kind <> 0 then
    while (Last < Length(FText)) and (CharClass(Last) = 0) do
      Inc(Last);
  Select(First, Last);
end;

procedure TTypewriterDocument.GoToPage(APage: Integer);
begin
  APage := Clamp(APage, 0, PageCount - 1);
  SetCaret(FRows[FirstRowOfPage(APage)].Start, False);
end;

procedure TTypewriterDocument.Move(AMove: TTypeMove; AExtend: Boolean);
var
  Row, Goal, Target: Integer;
  KeepGoal: Boolean;
begin
  KeepGoal := False;
  Target := FCaret;
  case AMove of
    tmLeft:
      if HasSelection and not AExtend then
        Target := SelStart
      else
        Target := FCaret - 1;
    tmRight:
      if HasSelection and not AExtend then
        Target := SelStart + SelLength
      else
        Target := FCaret + 1;
    tmWordLeft: Target := WordLeftOf(FCaret);
    tmWordRight: Target := WordRightOf(FCaret);
    tmUp, tmDown, tmPageUp, tmPageDown:
      begin
        Row := CaretRow;
        if FGoalCol >= 0 then
          Goal := FGoalCol
        else
          Goal := CaretCol;
        case AMove of
          tmUp: Dec(Row);
          tmDown: Inc(Row);
          tmPageUp: Dec(Row, FLinesPerPage);
          tmPageDown: Inc(Row, FLinesPerPage);
        end;
        if Row < 0 then
          Target := 0
        else if Row >= FRowCount then
          Target := Length(FText)
        else
          Target := OffsetAt(Row, Goal);
        KeepGoal := (Row >= 0) and (Row < FRowCount);
        FCaret := Clamp(Target, 0, Length(FText));
        if not AExtend then
          FAnchor := FCaret;
        FMergeOpen := False;
        if KeepGoal then
          FGoalCol := Goal
        else
          FGoalCol := -1;
        Exit;
      end;
    tmRowStart: Target := FRows[CaretRow].Start;
    tmRowEnd:
      begin
        Row := CaretRow;
        Target := FRows[Row].Start + MaxCol(Row);
      end;
    tmDocStart: Target := 0;
    tmDocEnd: Target := Length(FText);
  end;
  if not KeepGoal then
    SetCaret(Target, AExtend);
end;

{ Editing }

function TTypewriterDocument.StateId: Integer;
begin
  if FUndoCount = 0 then
    Result := 0
  else
    Result := FUndo[FUndoCount - 1].Id;
end;

function TTypewriterDocument.GetModified: Boolean;
begin
  Result := StateId <> FSavedId;
end;

procedure TTypewriterDocument.MarkSaved;
begin
  FSavedId := StateId;
  FMergeOpen := False;
end;

procedure TTypewriterDocument.BreakUndoGroup;
begin
  FMergeOpen := False;
end;

procedure TTypewriterDocument.PushUndo(const AEdit: TTypeEdit);
var
  I: Integer;
begin
  if FUndoCount >= MaxUndo then
  begin
    // The oldest steps go first
    for I := MaxUndo div 4 to FUndoCount - 1 do
      FUndo[I - MaxUndo div 4] := FUndo[I];
    Dec(FUndoCount, MaxUndo div 4);
  end;
  if FUndoCount >= Length(FUndo) then
    SetLength(FUndo, Length(FUndo) * 2 + 32);
  FUndo[FUndoCount] := AEdit;
  Inc(FUndoCount);
end;

procedure TTypewriterDocument.Apply(AFrom, ALength: Integer; const AText: string);
begin
  Delete(FText, AFrom + 1, ALength);
  Insert(AText, FText, AFrom + 1);
  Layout;
end;

procedure TTypewriterDocument.ReplaceRange(AFrom, ATo: Integer; const AText: string; AKind: TTypeEditKind);
var
  Edit: TTypeEdit;
  Removed: string;
  Last: ^TTypeEdit;
  Merged: Boolean;
begin
  if (AFrom = ATo) and (AText = '') then
    Exit;
  Removed := Copy(FText, AFrom + 1, ATo - AFrom);
  Merged := False;
  if FMergeOpen and (FUndoCount > 0) and (FUndo[FUndoCount - 1].Kind = AKind) and (FRedoCount = 0) then
  begin
    Last := @FUndo[FUndoCount - 1];
    case AKind of
      tekTyping:
        // Letters typed one after the other are one step, until a new word starts
        if (Removed = '') and (AText <> '') and (Last.Inserted <> '') and
          (AFrom = Last.Pos + Length(Last.Inserted)) and not IsBreak(AText[1]) and
          not IsBreak(Last.Inserted[Length(Last.Inserted)]) and
          not ((AText[1] <> ' ') and (Last.Inserted[Length(Last.Inserted)] = ' ')) then
        begin
          Last.Inserted := Last.Inserted + AText;
          Merged := True;
        end;
      tekDeleteBack:
        if (AText = '') and (ATo = Last.Pos) then
        begin
          Last.Removed := Removed + Last.Removed;
          Last.Pos := AFrom;
          Merged := True;
        end;
      tekDeleteForward:
        if (AText = '') and (AFrom = Last.Pos) then
        begin
          Last.Removed := Last.Removed + Removed;
          Merged := True;
        end;
    end;
  end;
  if not Merged then
  begin
    Inc(FNextId);
    Edit.Id := FNextId;
    Edit.Kind := AKind;
    Edit.Pos := AFrom;
    Edit.Removed := Removed;
    Edit.Inserted := AText;
    Edit.CaretBefore := FCaret;
    Edit.AnchorBefore := FAnchor;
    PushUndo(Edit);
  end
  else
  begin
    // A merged step is a new state of the text: the saved mark no longer fits
    Inc(FNextId);
    FUndo[FUndoCount - 1].Id := FNextId;
  end;
  FRedoCount := 0;
  Apply(AFrom, ATo - AFrom, AText);
  FCaret := AFrom + Length(AText);
  FAnchor := FCaret;
  FGoalCol := -1;
  FUndo[FUndoCount - 1].CaretAfter := FCaret;
  FUndo[FUndoCount - 1].AnchorAfter := FAnchor;
  FMergeOpen := AKind <> tekOther;
end;

procedure TTypewriterDocument.InsertText(const AText: string; AKind: TTypeEditKind);
begin
  ReplaceRange(SelStart, SelStart + SelLength, AText, AKind);
end;

procedure TTypewriterDocument.TypeChar(AChar: Char);
begin
  if HasSelection then
    FMergeOpen := False;
  InsertText(AChar, tekTyping);
end;

procedure TTypewriterDocument.DeleteSelection;
begin
  if HasSelection then
    ReplaceRange(SelStart, SelStart + SelLength, '', tekOther);
end;

procedure TTypewriterDocument.DeleteBack(AWord: Boolean);
begin
  if HasSelection then
    DeleteSelection
  else if FCaret > 0 then
    if AWord then
      ReplaceRange(WordLeftOf(FCaret), FCaret, '', tekOther)
    else
      ReplaceRange(FCaret - 1, FCaret, '', tekDeleteBack);
end;

procedure TTypewriterDocument.DeleteForward(AWord: Boolean);
begin
  if HasSelection then
    DeleteSelection
  else if FCaret < Length(FText) then
    if AWord then
      ReplaceRange(FCaret, WordRightOf(FCaret), '', tekOther)
    else
      ReplaceRange(FCaret, FCaret + 1, '', tekDeleteForward);
end;

function TTypewriterDocument.CanUndo: Boolean;
begin
  Result := FUndoCount > 0;
end;

function TTypewriterDocument.CanRedo: Boolean;
begin
  Result := FRedoCount > 0;
end;

procedure TTypewriterDocument.Undo;
var
  Edit: TTypeEdit;
begin
  if FUndoCount = 0 then
    Exit;
  Edit := FUndo[FUndoCount - 1];
  Dec(FUndoCount);
  Apply(Edit.Pos, Length(Edit.Inserted), Edit.Removed);
  FCaret := Edit.CaretBefore;
  FAnchor := Edit.AnchorBefore;
  FGoalCol := -1;
  FMergeOpen := False;
  if FRedoCount >= Length(FRedo) then
    SetLength(FRedo, Length(FRedo) * 2 + 32);
  FRedo[FRedoCount] := Edit;
  Inc(FRedoCount);
end;

procedure TTypewriterDocument.Redo;
var
  Edit: TTypeEdit;
begin
  if FRedoCount = 0 then
    Exit;
  Edit := FRedo[FRedoCount - 1];
  Dec(FRedoCount);
  Apply(Edit.Pos, Length(Edit.Removed), Edit.Inserted);
  FCaret := Edit.CaretAfter;
  FAnchor := Edit.AnchorAfter;
  FGoalCol := -1;
  FMergeOpen := False;
  if FUndoCount >= Length(FUndo) then
    SetLength(FUndo, Length(FUndo) * 2 + 32);
  FUndo[FUndoCount] := Edit;
  Inc(FUndoCount);
end;

{ Counts }

procedure TTypewriterDocument.LineAndColumn(out ALine, ACol: Integer);
var
  I, LineStart: Integer;
begin
  ALine := 1;
  LineStart := 0;
  for I := 1 to FCaret do
    if IsBreak(FText[I]) then
    begin
      Inc(ALine);
      LineStart := I;
    end;
  ACol := FCaret - LineStart + 1;
end;

function TTypewriterDocument.CharCount: Integer;
var
  C: Char;
begin
  Result := 0;
  for C in FText do
    if not IsBreak(C) then
      Inc(Result);
end;

function TTypewriterDocument.WordCount: Integer;
var
  C: Char;
  InWord: Boolean;
begin
  Result := 0;
  InWord := False;
  for C in FText do
    if (C = ' ') or IsBreak(C) then
      InWord := False
    else if not InWord then
    begin
      InWord := True;
      Inc(Result);
    end;
end;

end.
