unit Typewriter.Bidi;

{
  Right-to-left writing on a typewriter grid: every letter keeps its own cell,
  as on a Persian or Arabic typewriter.

  ShapeArabic picks the joined form of each Arabic and Persian letter (alone,
  at the end, at the start or in the middle of a word) from the Unicode
  presentation forms, so letters in separate cells still look joined.

  LayoutRow places a row of the text in the cells of the line. Right to left,
  the first letter sits at the right margin; runs of Latin letters and digits
  inside it still read left to right, as numbers and English words do in a
  Persian text.

  The unit uses only the System unit, so its logic can be tested anywhere.
}

interface

type
  TCellArray = array of Integer;
  TFlagArray = array of Boolean;

/// <summary>AText with each Arabic and Persian letter in its joined form.</summary>
function ShapeArabic(const AText: string): string;
/// <summary>The cell of each character of a row (from 0 at the left), and whether it reads left to right.</summary>
procedure LayoutRow(const AText: string; AColumns: Integer; ARtl: Boolean; out ACells: TCellArray; out ALtr: TFlagArray);
/// <summary>The row as it is seen, AColumns cells from left to right, letters shaped.</summary>
function VisualRow(const AText: string; AColumns: Integer; ARtl: Boolean): string;
/// <summary>The cell edge (0 to AColumns) where the caret before character ACol of the row stands.</summary>
function CaretEdge(const AText: string; ACol, AColumns: Integer; ARtl: Boolean): Integer;
/// <summary>The caret position in the row nearest to AX, a distance in cells from the left.</summary>
function ColAtX(const AText: string; AX: Double; AColumns: Integer; ARtl: Boolean): Integer;

implementation

function JoinType(C: Char): Integer;
begin
  // 0 joins nothing, 1 joins only the letter before it, 2 joins both sides,
  // 3 is a mark on a letter that the joining looks through
  case Ord(C) of
    $0622..$0625, $0627, $0629, $062F..$0632, $0648, $0649, $0698:
      Result := 1;
    $0626, $0628, $062A..$062E, $0633..$063A, $0640..$0647, $064A,
    $067E, $0686, $06A9, $06AF, $06CC:
      Result := 2;
    $064B..$065F, $0670:
      Result := 3;
  else
    Result := 0;
  end;
end;

function FormsOf(C: Char; out ABase, ACount: Integer): Boolean;
begin
  // The first presentation form (alone) and how many there are: alone,
  // at the end, at the start, in the middle
  ACount := 4;
  case Ord(C) of
    $0621: begin ABase := $FE80; ACount := 1; end;
    $0622: begin ABase := $FE81; ACount := 2; end;
    $0623: begin ABase := $FE83; ACount := 2; end;
    $0624: begin ABase := $FE85; ACount := 2; end;
    $0625: begin ABase := $FE87; ACount := 2; end;
    $0626: ABase := $FE89;
    $0627: begin ABase := $FE8D; ACount := 2; end;
    $0628: ABase := $FE8F;
    $0629: begin ABase := $FE93; ACount := 2; end;
    $062A: ABase := $FE95;
    $062B: ABase := $FE99;
    $062C: ABase := $FE9D;
    $062D: ABase := $FEA1;
    $062E: ABase := $FEA5;
    $062F: begin ABase := $FEA9; ACount := 2; end;
    $0630: begin ABase := $FEAB; ACount := 2; end;
    $0631: begin ABase := $FEAD; ACount := 2; end;
    $0632: begin ABase := $FEAF; ACount := 2; end;
    $0633: ABase := $FEB1;
    $0634: ABase := $FEB5;
    $0635: ABase := $FEB9;
    $0636: ABase := $FEBD;
    $0637: ABase := $FEC1;
    $0638: ABase := $FEC5;
    $0639: ABase := $FEC9;
    $063A: ABase := $FECD;
    $0641: ABase := $FED1;
    $0642: ABase := $FED5;
    $0643: ABase := $FED9;
    $0644: ABase := $FEDD;
    $0645: ABase := $FEE1;
    $0646: ABase := $FEE5;
    $0647: ABase := $FEE9;
    $0648: begin ABase := $FEED; ACount := 2; end;
    $0649: begin ABase := $FEEF; ACount := 2; end;
    $064A: ABase := $FEF1;
    $067E: ABase := $FB56;
    $0686: ABase := $FB7A;
    $0698: begin ABase := $FB8A; ACount := 2; end;
    $06A9: ABase := $FB8E;
    $06AF: ABase := $FB92;
    $06CC: ABase := $FBFC;
  else
    ABase := 0;
    ACount := 0;
  end;
  Result := ACount > 0;
end;

function ShapeArabic(const AText: string): string;
var
  I, J, Kind, Base, Count, Form: Integer;
  JoinsBefore, JoinsAfter: Boolean;
begin
  Result := AText;
  for I := 1 to Length(AText) do
  begin
    Kind := JoinType(AText[I]);
    if not (Kind in [1, 2]) or not FormsOf(AText[I], Base, Count) then
      Continue;
    // The letter before (to the right when written): it must join both sides
    J := I - 1;
    while (J >= 1) and (JoinType(AText[J]) = 3) do
      Dec(J);
    JoinsBefore := (J >= 1) and (JoinType(AText[J]) = 2);
    // The letter after: this one must join both sides, that one at least backwards
    J := I + 1;
    while (J <= Length(AText)) and (JoinType(AText[J]) = 3) do
      Inc(J);
    JoinsAfter := (Kind = 2) and (J <= Length(AText)) and (JoinType(AText[J]) in [1, 2]);
    if JoinsBefore and JoinsAfter then
      Form := 3
    else if JoinsBefore then
      Form := 1
    else if JoinsAfter then
      Form := 2
    else
      Form := 0;
    if Form >= Count then
      Form := Count - 1;
    Result[I] := Char(Base + Form);
  end;
end;

function Strength(C: Char): Integer;
begin
  // 1 reads left to right, 2 right to left, 0 takes the direction around it
  case Ord(C) of
    Ord('0')..Ord('9'), Ord('A')..Ord('Z'), Ord('a')..Ord('z'),
    $00C0..$024F, $0370..$052F, $0660..$0669, $06F0..$06F9, $1E00..$1FFF:
      Result := 1;
    $0590..$065F, $066A..$06EF, $06FA..$08FF, $FB1D..$FDFF, $FE70..$FEFF:
      Result := 2;
  else
    Result := 0;
  end;
end;

procedure LayoutRow(const AText: string; AColumns: Integer; ARtl: Boolean; out ACells: TCellArray; out ALtr: TFlagArray);
var
  N, I, J, Before, After, RunStart: Integer;
begin
  N := Length(AText);
  SetLength(ACells, N);
  SetLength(ALtr, N);
  if not ARtl then
  begin
    for I := 0 to N - 1 do
    begin
      ACells[I] := I;
      ALtr[I] := True;
    end;
    Exit;
  end;
  // Which characters read left to right: strong ones, and neutral ones with
  // a left-to-right character on both sides
  for I := 0 to N - 1 do
  begin
    case Strength(AText[I + 1]) of
      1: ALtr[I] := True;
      2: ALtr[I] := False;
    else
      Before := 0;
      J := I - 1;
      while (J >= 0) and (Before = 0) do
      begin
        Before := Strength(AText[J + 1]);
        Dec(J);
      end;
      After := 0;
      J := I + 1;
      while (J < N) and (After = 0) do
      begin
        After := Strength(AText[J + 1]);
        Inc(J);
      end;
      ALtr[I] := (Before = 1) and (After = 1);
    end;
  end;
  // From the right margin leftwards, a left-to-right run turned around
  I := 0;
  while I < N do
  begin
    if ALtr[I] then
    begin
      RunStart := I;
      while (I + 1 < N) and ALtr[I + 1] do
        Inc(I);
      for J := RunStart to I do
        ACells[J] := AColumns - 1 - (RunStart + I - J);
    end
    else
      ACells[I] := AColumns - 1 - I;
    Inc(I);
  end;
end;

function VisualRow(const AText: string; AColumns: Integer; ARtl: Boolean): string;
var
  Shaped: string;
  Cells: TCellArray;
  Ltr: TFlagArray;
  I: Integer;
begin
  Shaped := ShapeArabic(AText);
  if not ARtl then
    Exit(Copy(Shaped, 1, AColumns));
  LayoutRow(AText, AColumns, True, Cells, Ltr);
  Result := StringOfChar(' ', AColumns);
  for I := 0 to Length(Shaped) - 1 do
    if (Cells[I] >= 0) and (Cells[I] < AColumns) then
      Result[Cells[I] + 1] := Shaped[I + 1];
end;

function CaretEdge(const AText: string; ACol, AColumns: Integer; ARtl: Boolean): Integer;
var
  Cells: TCellArray;
  Ltr: TFlagArray;
  N: Integer;
begin
  if not ARtl then
    Exit(ACol);
  N := Length(AText);
  if N = 0 then
    Exit(AColumns);
  LayoutRow(AText, AColumns, True, Cells, Ltr);
  // Before a character: on its right side when it reads right to left, on
  // its left side when it reads left to right. After the last one: the other side.
  if ACol < N then
  begin
    if Ltr[ACol] then
      Result := Cells[ACol]
    else
      Result := Cells[ACol] + 1;
  end
  else if Ltr[N - 1] then
    Result := Cells[N - 1] + 1
  else
    Result := Cells[N - 1];
  if Result < 0 then
    Result := 0
  else if Result > AColumns then
    Result := AColumns;
end;

function ColAtX(const AText: string; AX: Double; AColumns: Integer; ARtl: Boolean): Integer;
var
  I: Integer;
  Distance, Best: Double;
begin
  Result := 0;
  Best := 1E9;
  for I := 0 to Length(AText) do
  begin
    Distance := Abs(CaretEdge(AText, I, AColumns, ARtl) - AX);
    if Distance < Best then
    begin
      Best := Distance;
      Result := I;
    end;
  end;
end;

end.
