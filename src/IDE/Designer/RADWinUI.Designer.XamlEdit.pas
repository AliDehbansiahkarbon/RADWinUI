unit RADWinUI.Designer.XamlEdit;

{
  Minimal edits of XAML text for the designer. XAML text stays
  the source of truth: the property grid changes one attribute of one start
  tag and leaves every other character as it was (formatting, comments,
  attribute order). Elements are named by the position of their '<' as the
  preview reports it: 1-based line and column, columns in UTF-16 characters.
  No ToolsAPI and no WinUI, tests\Designer\XamlEditTest checks it.

  Structure edits insert, move and delete whole elements: a
  new child goes on its own line with the indentation of its siblings, and
  an element alone on its lines takes those lines with it when it goes.
  ApplyDesignerEvent turns an INSERT, MOVE or DELETE the preview reports
  into one of them, for the IDE and for the tests alike.
}

interface

uses
  System.SysUtils;

type
  EXamlEdit = class(Exception);

  /// <summary>An element's start tag: 1-based line and column.</summary>
  TXamlPosition = record
    Line, Column: Integer;
    class function Create(ALine, AColumn: Integer): TXamlPosition; static;
  end;

  /// <summary>A Ctrl+Arrow move of one element: its new left and top in its Grid or Canvas.</summary>
  TXamlNudge = record
    Line, Column, Left, Top: Integer;
  end;

  /// <summary>
  ///   A burst of Ctrl+Arrow keys on a multi-selection. Its first key (MOVEMULTI) is written over the
  ///   source as it is, which becomes the burst's base. Later keys (NUDGEMULTI) name the elements by
  ///   their start tags in the base, so they are written over the base, and the result replaces the
  ///   source: the burst's edits never take anything else back.
  /// </summary>
  TXamlNudgeBurst = record
    Base, Text: string; // the source when the burst began, and as its last key left it
    At: Cardinal;       // when that key came
    /// <summary>ASource after AEvent at ANow (ms): what replaces it. Raises EXamlEdit as ApplyDesignerEvent.</summary>
    function Next(const ASource, AEvent: string; ANow: Cardinal): string;
  end;

  TXamlElement = record
    Tag, Name: string;
    ParentIndex, Line, Column, Start, Stop, TagEnd: Integer;
    DesignOnly: Boolean;
  end;

/// <summary>Source hierarchy, including property elements, positions are UTF-16 and 1-based.</summary>
function XamlElements(const AXaml: string): TArray<TXamlElement>;
/// <summary>The document root and a Window's required content cannot be deleted.</summary>
function CanDeleteElement(const AXaml: string; ALine, ACol: Integer): Boolean;
/// <summary>VCL-style Align derived from native WinUI alignment properties.</summary>
function AlignOf(const AXaml: string; ALine, ACol: Integer): string;
/// <summary>Align a Grid child, writing native Grid tracks and attached properties.</summary>
function SetAlign(AXaml: string; ALine, ACol: Integer; const AAlign: string): string;

/// <summary>
///   AXaml with attribute AName of the start tag at ALine:ACol set to AValue:
///   the value is replaced in place (same quote style), or the attribute is
///   added after the last one (on its own line, aligned, when the tag spans lines).
/// </summary>
function SetAttribute(AXaml: string; ALine, ACol: Integer; const AName, AValue: string): string;
/// <summary>AXaml without attribute AName of the start tag at ALine:ACol (unchanged when absent).</summary>
function RemoveAttribute(AXaml: string; ALine, ACol: Integer; const AName: string): string;
/// <summary>The value of attribute AName of the start tag at ALine:ACol, unescaped, False when absent.</summary>
function GetAttribute(const AXaml: string; ALine, ACol: Integer; const AName: string; out AValue: string): Boolean;

/// <summary>AXaml without the element whose start tag is at ALine:ACol.</summary>
function DeleteElement(AXaml: string; ALine, ACol: Integer): string;
/// <summary>The selected element as clipboard XAML, without changing its content.</summary>
function CopyElement(const AXaml: string; ALine, ACol: Integer): string;
/// <summary>
///   Paste one clipboard element into a selected Grid, StackPanel or Canvas,
///   or after another selected control. Gives named elements fresh unique names.
/// </summary>
function PasteElement(AXaml: string; ALine, ACol: Integer; const ASnippet: string): string;
/// <summary>
///   AXaml with AElement as child number AIndex (0-based, past the end appends)
///   of the panel whose start tag is at APanelLine:APanelCol.
/// </summary>
function InsertChild(AXaml: string; APanelLine, APanelCol, AIndex: Integer; const AElement: string): string;
/// <summary>
///   AXaml with the element at ALine:ACol moved to child AIndex of the panel at
///   APanelLine:APanelCol (AIndex counts the element where it is now). ARow and
///   AColumn set Grid.Row and Grid.Column, -1 removes them (not a Grid).
/// </summary>
function MoveElement(AXaml: string; ALine, ACol, APanelLine, APanelCol, AIndex, ARow, AColumn: Integer): string;
/// <summary>
///   The XAML a toolbox item inserts. Common controls get a starter value, other valid XAML names are empty.
///   RADWinUI's own controls (GlowTile) come with their rw: prefix.
/// </summary>
function ToolboxXaml(const ATag: string; ARow, AColumn: Integer): string;
/// <summary>AXaml with xmlns:APrefix="AUri" on its root element, unchanged when it declares APrefix already.</summary>
function EnsureNamespace(const AXaml, APrefix, AUri: string): string;
/// <summary>A unique Pascal-compatible component name, such as Button1.</summary>
function NewElementName(const AXaml, ATag: string): string;
/// <summary>
///   AXaml after one structure event of the preview (RADWinUI.Preview.Host):
///   INSERT <tag> <panel line> <panel column> <index> <row> <column>,
///   MOVE <line> <column> <panel line> <panel column> <index> <row> <column>,
///   DELETE <line> <column>, and free placement:
///   PLACE <line> <column> <panel line> <panel column> Grid|Canvas <row> <column> <left> <top>,
///   INSERTAT <tag> <panel line> <panel column> Grid|Canvas <row> <column> <left> <top>,
///   and NUDGEMULTI or MOVEMULTI <line> <column> <left> <top>;... for several elements.
///   Raises EXamlEdit for anything else.
/// </summary>
function ApplyDesignerEvent(AXaml: string; const AEvent: string): string;
/// <summary>
///   AXaml with the element at ALine:ACol placed at ALeft, ATop (DIPs) in the
///   panel at APanelLine:APanelCol: in a Grid, Margin with HorizontalAlignment
///   and VerticalAlignment Left/Top in cell ARow, AColumn, in a Canvas,
///   Canvas.Left and Canvas.Top. An element of another panel moves into it.
/// </summary>
function PlaceElement(AXaml: string; ALine, ACol, APanelLine, APanelCol: Integer; const AKind: string;
  ARow, AColumn, ALeft, ATop: Integer): string;
/// <summary>
///   Whether ReorderElement moves the element at ALine:ACol: it has siblings in a panel
///   (not the Window's content) and is not already last (AToFront) or first.
/// </summary>
function CanReorderElement(const AXaml: string; ALine, ACol: Integer; AToFront: Boolean): Boolean;
/// <summary>
///   AXaml with the element at ALine:ACol as the last child of its parent (AToFront: drawn
///   on top of its siblings) or the first. Grid.Row, Grid.Column and the rest stay as they are.
/// </summary>
function ReorderElement(AXaml: string; ALine, ACol: Integer; AToFront: Boolean): string;
/// <summary>
///   AXaml with one more star row (AColumn False) or column in the Grid at ALine:ACol. A Grid
///   without definitions gets two, the first one is the row or column it had implicitly.
/// </summary>
function AddGridTrack(AXaml: string; ALine, ACol: Integer; AColumn: Boolean): string;
/// <summary>The item element of an items control (TabViewItem for TabView), '' when ATag has none.</summary>
function ItemTagOf(const ATag: string): string;
/// <summary>
///   AXaml with one more item in the items control at ALine:ACol, labeled after the items it
///   has ("Tab 3"). Raises EXamlEdit when its items come from an ItemsSource.
/// </summary>
function AddItem(AXaml: string; ALine, ACol: Integer): string;
/// <summary>
///   Whether NudgeElement can place the element at ALine:ACol: a child of a Canvas, or of a
///   Grid that Align does not lay out. The Window's content and other panels' children cannot.
/// </summary>
function CanNudgeElement(const AXaml: string; ALine, ACol: Integer): Boolean;
/// <summary>
///   AXaml with the element at ALine:ACol at ALeft, ATop (DIPs) in its parent, like a free
///   move: Canvas.Left and Canvas.Top in a Canvas, Margin with Left/Top alignment in a Grid
///   (its row and column stay). Raises EXamlEdit where CanNudgeElement is False.
/// </summary>
function NudgeElement(AXaml: string; ALine, ACol, ALeft, ATop: Integer): string;
/// <summary>
///   Ctrl+/ in the XAML editor, for the lines from ASelStart to ASelEnd (0-based UTF-16, the
///   cursor when equal): each line becomes indentation + "<!-- " + its text + " -->". When every
///   selected line is a comment, or the lines are one comment, the markers go. Empty lines stay,
///   lines that hold "--" (which a XAML comment cannot contain) are left as they are.
/// </summary>
function ToggleXamlComment(const AXaml: string; ASelStart, ASelEnd: Integer): string; overload;
/// <summary>As above; ASkipped are the 1-based numbers of lines left as they were because they hold "--".</summary>
function ToggleXamlComment(const AXaml: string; ASelStart, ASelEnd: Integer;
  out ASkipped: TArray<Integer>): string; overload;
/// <summary>
///   The designer's multi-selection: AXaml without the elements at APositions, in one change
///   (an element inside another selected one goes with it).
/// </summary>
function DeleteElements(AXaml: string; const APositions: TArray<TXamlPosition>): string;
/// <summary>The XAML of the elements at APositions in document order, one per line, for the clipboard.</summary>
function CopyElements(const AXaml: string; const APositions: TArray<TXamlPosition>): string;
/// <summary>AXaml with attribute AName set to AValue (removed when '') on each element at APositions.</summary>
function SetAttributeOn(AXaml: string; const APositions: TArray<TXamlPosition>; const AName, AValue: string): string;
/// <summary>AXaml with each element of AMoves at its new place, as NudgeElement does for one.</summary>
function NudgeElements(AXaml: string; const AMoves: TArray<TXamlNudge>): string;
/// <summary>
///   Ctrl with the key that types "/" in a keyboard layout, from VkKeyScanEx('/', Layout):
///   Ctrl+/ on US (VK_OEM_2), Ctrl+Shift+7 on Turkish Q. 0 when the layout has no such key,
///   or types "/" with AltGr, which Ctrl cannot be combined with.
/// </summary>
function SlashShortCut(AVkScan: SmallInt): Word;

implementation

uses
  System.Classes,
  System.StrUtils,
  System.Math,
  System.RegularExpressions,
  RADWinUI.Designer.Palette;

const
  AttributePattern = '(\s+)([\w.:]+)(\s*=\s*)("[^"]*"|''[^'']*'')';

/// 1-based index of the character at ALine:ACol.
function IndexOf(const AXaml: string; ALine, ACol: Integer): Integer;
var
  Line: Integer;
begin
  Result := 1;
  Line := 1;
  while (Line < ALine) and (Result <= Length(AXaml)) do
  begin
    if AXaml[Result] = #10 then
      Inc(Line);
    Inc(Result);
  end;
  Result := Result + ACol - 1;
end;

/// The start tag at ALine:ACol.
function TagAt(const AXaml: string; ALine, ACol: Integer): TMatch;
var
  Start: Integer;
begin
  Start := IndexOf(AXaml, ALine, ACol);
  if (Start < 1) or (Start > Length(AXaml)) or (AXaml[Start] <> '<') then
    raise EXamlEdit.CreateFmt('No start tag at line %d, column %d', [ALine, ACol]);
  Result := TRegEx.Match(AXaml.Substring(Start - 1), '^<[A-Za-z_][\w:.]*(?:' + AttributePattern + ')*\s*/?>');
  if not Result.Success then
    raise EXamlEdit.CreateFmt('No well-formed start tag at line %d, column %d', [ALine, ACol]);
end;

function Escape(const AValue: string; AQuote: Char): string;
begin
  Result := AValue.Replace('&', '&amp;').Replace('<', '&lt;');
  if AQuote = '"' then
    Result := Result.Replace('"', '&quot;')
  else
    Result := Result.Replace('''', '&apos;');
end;

function Unescape(const AValue: string): string;
begin
  Result := AValue.Replace('&lt;', '<').Replace('&gt;', '>').Replace('&quot;', '"').Replace('&apos;', '''')
    .Replace('&amp;', '&');
end;

/// The attribute AName in ATag, False when absent.
function FindAttribute(const ATag, AName: string; out AMatch: TMatch): Boolean;
var
  Matches: TMatchCollection;
  I: Integer;
begin
  Matches := TRegEx.Matches(ATag, AttributePattern);
  for I := 0 to Matches.Count - 1 do
    if Matches[I].Groups[2].Value = AName then
    begin
      AMatch := Matches[I];
      Exit(True);
    end;
  Result := False;
end;

function SetAttribute(AXaml: string; ALine, ACol: Integer; const AName, AValue: string): string;
var
  Tag, Last: TMatch;
  Matches: TMatchCollection;
  Start, At, I: Integer;
  Text, Indent: string;
  Quote: Char;
begin
  if not TRegEx.IsMatch(AName, '^[A-Za-z_][\w.:]*$') then
    raise EXamlEdit.CreateFmt('"%s" is not an attribute name', [AName]);
  Tag := TagAt(AXaml, ALine, ACol);
  Start := IndexOf(AXaml, ALine, ACol);
  Text := Tag.Value;
  if FindAttribute(Text, AName, Last) then
  begin
    Quote := Last.Groups[4].Value[1];
    Text := Text.Substring(0, Last.Groups[4].Index - 1) + Quote + Escape(AValue, Quote) + Quote +
      Text.Substring(Last.Groups[4].Index - 1 + Last.Groups[4].Length);
  end
  else
  begin
    // After the last attribute (or the tag name), in the tag's own layout
    At := TRegEx.Match(Text, '^<[A-Za-z_][\w:.]*').Length;
    Indent := ' ';
    Matches := TRegEx.Matches(Text, AttributePattern);
    for I := 0 to Matches.Count - 1 do
    begin
      At := Matches[I].Index - 1 + Matches[I].Length;
      if Matches[I].Groups[1].Value.Contains(#10) then
        Indent := Matches[I].Groups[1].Value;
    end;
    Text := Text.Substring(0, At) + Indent + AName + '="' + Escape(AValue, '"') + '"' + Text.Substring(At);
  end;
  Result := AXaml.Substring(0, Start - 1) + Text + AXaml.Substring(Start - 1 + Tag.Length);
end;

function RemoveAttribute(AXaml: string; ALine, ACol: Integer; const AName: string): string;
var
  Tag, Attribute: TMatch;
  Start: Integer;
  Text: string;
begin
  Tag := TagAt(AXaml, ALine, ACol);
  Start := IndexOf(AXaml, ALine, ACol);
  if not FindAttribute(Tag.Value, AName, Attribute) then
    Exit(AXaml);
  Text := Tag.Value.Remove(Attribute.Index - 1, Attribute.Length);
  Result := AXaml.Substring(0, Start - 1) + Text + AXaml.Substring(Start - 1 + Tag.Length);
end;

function GetAttribute(const AXaml: string; ALine, ACol: Integer; const AName: string; out AValue: string): Boolean;
var
  Attribute: TMatch;
begin
  Result := FindAttribute(TagAt(AXaml, ALine, ACol).Value, AName, Attribute);
  if Result then
    AValue := Unescape(Attribute.Groups[4].Value.Substring(1, Attribute.Groups[4].Length - 2))
  else
    AValue := '';
end;

const
  TagPattern = '<!--.*?-->|<(/?)([A-Za-z_][\w:.]*)(?:\s+[\w.:]+\s*=\s*(?:"[^"]*"|''[^'']*''))*\s*(/?)>';

type
  TRange = record
    Start, Stop: Integer; // 1-based, Stop is just after the element
  end;

function XamlElements(const AXaml: string): TArray<TXamlElement>;
var
  Match, Attribute: TMatch;
  Matches: TMatchCollection;
  Stack: TArray<Integer>;
  Element: TXamlElement;
  At, Line, Col, N: Integer;
begin
  Result := nil;
  At := 1;
  Line := 1;
  Col := 1;
  N := 0;
  Matches := TRegEx.Matches(AXaml, '<!\[CDATA\[.*?\]\]>|<\?.*?\?>|' + TagPattern, [roSingleLine]);
  SetLength(Result, Matches.Count);
  for Match in Matches do
  begin
    while At < Match.Index do
    begin
      if AXaml[At] = #10 then
      begin
        Inc(Line);
        Col := 1;
      end
      else
        Inc(Col);
      Inc(At);
    end;
    if Match.Value.StartsWith('<!') or Match.Value.StartsWith('<?') then
      Continue;
    if Match.Groups[1].Value = '/' then
    begin
      if (Length(Stack) = 0) or (Result[Stack[High(Stack)]].Tag <> Match.Groups[2].Value) then
        raise EXamlEdit.Create('Mismatched XAML end tag');
      Result[Stack[High(Stack)]].Stop := Match.Index + Match.Length;
      SetLength(Stack, Length(Stack) - 1);
      Continue;
    end;
    Element := Default(TXamlElement);
    Element.Tag := Match.Groups[2].Value;
    Element.ParentIndex := -1;
    if Length(Stack) > 0 then
      Element.ParentIndex := Stack[High(Stack)];
    Element.DesignOnly := Element.Tag.StartsWith('d:') or
      ((Element.ParentIndex >= 0) and Result[Element.ParentIndex].DesignOnly);
    Element.Line := Line;
    Element.Column := Col;
    Element.Start := Match.Index;
    Element.TagEnd := Match.Index + Match.Length;
    Element.Stop := Element.TagEnd;
    if FindAttribute(Match.Value, 'x:Name', Attribute) or FindAttribute(Match.Value, 'Name', Attribute) or
      (MatchStr(Element.Tag, ['Window', 'Page', 'UserControl']) and FindAttribute(Match.Value, 'x:Class', Attribute)) then
      Element.Name := Unescape(Attribute.Groups[4].Value.Substring(1, Attribute.Groups[4].Length - 2));
    Result[N] := Element;
    if Match.Groups[3].Value <> '/' then
      Stack := Stack + [N];
    Inc(N);
  end;
  if Length(Stack) <> 0 then
    raise EXamlEdit.Create('The XAML has an unfinished element');
  SetLength(Result, N);
end;

function CanDeleteElement(const AXaml: string; ALine, ACol: Integer): Boolean;
var
  Elements: TArray<TXamlElement>;
  Element: TXamlElement;
begin
  Elements := XamlElements(AXaml);
  for Element in Elements do
    if (Element.Line = ALine) and (Element.Column = ACol) then
      Exit((Element.ParentIndex >= 0) and not MatchStr(Elements[Element.ParentIndex].Tag, ['Window', 'Page', 'UserControl']));
  Result := False;
end;

function AlignOf(const AXaml: string; ALine, ACol: Integer): string;
var
  H, V: string;
begin
  Result := 'alNone';
  GetAttribute(AXaml, ALine, ACol, 'HorizontalAlignment', H);
  GetAttribute(AXaml, ALine, ACol, 'VerticalAlignment', V);
  if (H = '') and (V = '') then
    Exit;
  if H = '' then H := 'Stretch';
  if V = '' then V := 'Stretch';
  if H = 'Stretch' then
  begin
    if V = 'Top' then Result := 'alTop'
    else if V = 'Bottom' then Result := 'alBottom'
    else if V = 'Stretch' then Result := 'alClient';
  end
  else if V = 'Stretch' then
  begin
    if H = 'Left' then Result := 'alLeft'
    else if H = 'Right' then Result := 'alRight';
  end;
end;

/// The element whose start tag begins at AStart.
function ElementAt(const AXaml: string; AStart: Integer): TRange;
var
  M: TMatch;
  Depth: Integer;
begin
  if (AStart < 1) or (AStart > Length(AXaml)) or (AXaml[AStart] <> '<') then
    raise EXamlEdit.Create('No element there');
  Depth := 0;
  for M in TRegEx.Matches(AXaml.Substring(AStart - 1), TagPattern, [roSingleLine]) do
  begin
    if M.Value.StartsWith('<!--') then
      Continue;
    if M.Groups[1].Value = '/' then
      Dec(Depth)
    else if M.Groups[3].Value <> '/' then
      Inc(Depth);
    if Depth = 0 then
    begin
      Result.Start := AStart;
      Result.Stop := AStart + M.Index - 1 + M.Length;
      Exit;
    end;
  end;
  raise EXamlEdit.Create('The element has no end tag');
end;

/// The child elements of the element at APanel (property elements such as
/// Grid.RowDefinitions do not count), AContentEnd returns the '<' of its end tag,
/// or 0 when the panel is self-closing.
function ChildrenOf(const AXaml: string; APanel: Integer; out AContentEnd: Integer): TArray<TRange>;
var
  Panel, Child: TRange;
  M: TMatch;
  At: Integer;
begin
  Result := nil;
  Panel := ElementAt(AXaml, APanel);
  M := TRegEx.Match(AXaml.Substring(APanel - 1), TagPattern, [roSingleLine]);
  if M.Groups[3].Value = '/' then
  begin
    AContentEnd := 0;
    Exit;
  end;
  AContentEnd := AXaml.LastIndexOf('<', Panel.Stop - 2) + 1; // 0-based search from the '>'
  At := APanel + M.Length;
  while At < AContentEnd do
  begin
    M := TRegEx.Match(AXaml.Substring(At - 1), TagPattern, [roSingleLine]);
    if not M.Success or (At + M.Index - 1 >= AContentEnd) then
      Break;
    At := At + M.Index - 1;
    if M.Value.StartsWith('<!--') then
    begin
      Inc(At, M.Length);
      Continue;
    end;
    Child := ElementAt(AXaml, At);
    if not M.Groups[2].Value.Contains('.') then
      Result := Result + [Child];
    At := Child.Stop;
  end;
end;

function LineStart(const AXaml: string; AIndex: Integer): Integer;
begin
  Result := AIndex;
  while (Result > 1) and (AXaml[Result - 1] <> #10) do
    Dec(Result);
end;

/// The white space between the start of its line and AIndex ('' when there is other text).
function IndentAt(const AXaml: string; AIndex: Integer): string;
begin
  Result := Copy(AXaml, LineStart(AXaml, AIndex), AIndex - LineStart(AXaml, AIndex));
  if Result.Trim <> '' then
    Result := '';
end;

/// Nothing but white space before AIndex on its line.
function OwnLine(const AXaml: string; AIndex: Integer): Boolean;
begin
  Result := Copy(AXaml, LineStart(AXaml, AIndex), AIndex - LineStart(AXaml, AIndex)).Trim = '';
end;

function LineBreak(const AXaml: string): string;
begin
  if AXaml.Contains(#13#10) then
    Result := #13#10
  else
    Result := #10;
end;

function SetAlign(AXaml: string; ALine, ACol: Integer; const AAlign: string): string;
const
  GridAttributes: array[0..3] of string = ('Grid.Row', 'Grid.Column', 'Grid.RowSpan', 'Grid.ColumnSpan');
var
  Elements: TArray<TXamlElement>;
  Children: TArray<Integer>;
  Modes: TArray<string>;
  Parent, Child: TXamlElement;
  Block: TMatch;
  I, J, ParentIndex, TopCount, BottomCount, LeftCount, RightCount: Integer;
  TopAt, BottomAt, LeftAt, RightAt, Row, Col, ColSpan: Integer;
  H, V, NL, Indent, Layout: string;
  HasDock: Boolean;
begin
  if not MatchStr(AAlign, ['alNone', 'alTop', 'alBottom', 'alLeft', 'alRight', 'alClient']) then
    raise EXamlEdit.Create('Unknown Align value: ' + AAlign);
  Elements := XamlElements(AXaml);
  ParentIndex := -1;
  for Child in Elements do
    if (Child.Line = ALine) and (Child.Column = ACol) then
      ParentIndex := Child.ParentIndex;
  if (ParentIndex < 0) or (Elements[ParentIndex].Tag <> 'Grid') then
    raise EXamlEdit.Create('Align requires a direct child of a Grid. Put the control in a Grid first.');
  Parent := Elements[ParentIndex];
  Block := TRegEx.Match(AXaml.Substring(Parent.TagEnd - 1),
    '^\s*<!-- RADWinUI Align: begin -->.*?<!-- RADWinUI Align: end -->', [roSingleLine]);
  if not Block.Success then
    for Child in Elements do
      if (Child.ParentIndex = ParentIndex) and MatchStr(Child.Tag, ['Grid.RowDefinitions', 'Grid.ColumnDefinitions']) then
        raise EXamlEdit.Create('This Grid already has custom rows or columns. Use a nested Grid for Align.');

  H := 'Stretch';
  V := 'Stretch';
  if AAlign = 'alTop' then V := 'Top'
  else if AAlign = 'alBottom' then V := 'Bottom'
  else if AAlign = 'alLeft' then H := 'Left'
  else if AAlign = 'alRight' then H := 'Right'
  else if AAlign = 'alNone' then
  begin
    H := 'Left';
    V := 'Top';
  end;
  Result := SetAttribute(AXaml, ALine, ACol, 'HorizontalAlignment', H);
  Result := SetAttribute(Result, ALine, ACol, 'VerticalAlignment', V);
  if H = 'Stretch' then Result := RemoveAttribute(Result, ALine, ACol, 'Width');
  if V = 'Stretch' then Result := RemoveAttribute(Result, ALine, ACol, 'Height');
  Result := RemoveAttribute(Result, ALine, ACol, 'Canvas.Left');
  Result := RemoveAttribute(Result, ALine, ACol, 'Canvas.Top');
  Result := SetAttribute(Result, ALine, ACol, 'Margin', '0');

  Elements := XamlElements(Result);
  TopCount := 0;
  BottomCount := 0;
  LeftCount := 0;
  RightCount := 0;
  HasDock := False;
  for I := 0 to High(Elements) do
    if (Elements[I].ParentIndex = ParentIndex) and not Elements[I].Tag.Contains('.') then
    begin
      Children := Children + [I];
      Modes := Modes + [AlignOf(Result, Elements[I].Line, Elements[I].Column)];
      if Modes[High(Modes)] <> 'alNone' then HasDock := True;
      if Modes[High(Modes)] = 'alTop' then Inc(TopCount);
      if Modes[High(Modes)] = 'alBottom' then Inc(BottomCount);
      if Modes[High(Modes)] = 'alLeft' then Inc(LeftCount);
      if Modes[High(Modes)] = 'alRight' then Inc(RightCount);
    end;
  // Compute positions in source order, then edit backwards so source positions stay valid.
  TopAt := TopCount;
  BottomAt := BottomCount;
  LeftAt := LeftCount;
  RightAt := RightCount;
  for I := High(Children) downto 0 do
  begin
    Child := Elements[Children[I]];
    Row := TopCount;
    Col := LeftCount;
    ColSpan := 1;
    if Modes[I] = 'alTop' then
    begin
      Dec(TopAt);
      Row := TopAt;
      Col := 0;
      ColSpan := LeftCount + RightCount + 1;
    end
    else if Modes[I] = 'alBottom' then
    begin
      Dec(BottomAt);
      Row := TopCount + BottomCount - BottomAt;
      Col := 0;
      ColSpan := LeftCount + RightCount + 1;
    end
    else if Modes[I] = 'alLeft' then
    begin
      Dec(LeftAt);
      Col := LeftAt;
    end
    else if Modes[I] = 'alRight' then
    begin
      Dec(RightAt);
      Col := LeftCount + RightCount - RightAt;
    end;
    for J := 0 to 3 do
      Result := RemoveAttribute(Result, Child.Line, Child.Column,
        GridAttributes[J]);
    if HasDock then
    begin
      Result := SetAttribute(Result, Child.Line, Child.Column, 'Grid.Row', IntToStr(Row));
      Result := SetAttribute(Result, Child.Line, Child.Column, 'Grid.Column', IntToStr(Col));
      if ColSpan > 1 then Result := SetAttribute(Result, Child.Line, Child.Column, 'Grid.ColumnSpan', IntToStr(ColSpan));
    end;
  end;
  if Block.Success then
    Result := Result.Remove(Parent.TagEnd - 1, Block.Length);
  if not HasDock then
    Exit;
  NL := LineBreak(Result);
  Indent := IndentAt(Result, Parent.Start) + '    ';
  Layout := NL + Indent + '<!-- RADWinUI Align: begin -->' + NL + Indent + '<Grid.RowDefinitions>';
  for I := 0 to TopCount + BottomCount do
  begin
    V := 'Auto';
    if I = TopCount then V := '*';
    Layout := Layout + NL + Indent + '    <RowDefinition Height="' + V + '"/>';
  end;
  Layout := Layout + NL + Indent + '</Grid.RowDefinitions>' + NL + Indent + '<Grid.ColumnDefinitions>';
  for I := 0 to LeftCount + RightCount do
  begin
    H := 'Auto';
    if I = LeftCount then H := '*';
    Layout := Layout + NL + Indent + '    <ColumnDefinition Width="' + H + '"/>';
  end;
  Layout := Layout + NL + Indent + '</Grid.ColumnDefinitions>' + NL + Indent + '<!-- RADWinUI Align: end -->';
  Result := Result.Insert(Parent.TagEnd - 1, Layout);
end;

/// AXaml without ARange, an element alone on its lines takes the lines along.
function RemoveRange(AXaml: string; ARange: TRange; out ARemovedFrom, ARemovedCount: Integer): string;
var
  First, Last: Integer;
begin
  First := ARange.Start;
  Last := ARange.Stop; // first character kept after the element
  if (Copy(AXaml, LineStart(AXaml, First), First - LineStart(AXaml, First)).Trim = '') then
  begin
    Last := ARange.Stop;
    while (Last <= Length(AXaml)) and CharInSet(AXaml[Last], [' ', #9, #13]) do
      Inc(Last);
    if (Last > Length(AXaml)) or (AXaml[Last] = #10) then
    begin
      First := LineStart(AXaml, First);
      if Last <= Length(AXaml) then
        Inc(Last);
    end
    else
      Last := ARange.Stop;
  end;
  ARemovedFrom := First;
  ARemovedCount := Last - First;
  Result := AXaml.Remove(First - 1, ARemovedCount);
end;

function InsertChildAt(AXaml: string; APanel, AIndex: Integer; const AElement: string): string;
var
  Children: TArray<TRange>;
  ContentEnd, At, TagEnd: Integer;
  Indent, NL, Tag: string;
  M: TMatch;
begin
  NL := LineBreak(AXaml);
  Children := ChildrenOf(AXaml, APanel, ContentEnd);
  if ContentEnd = 0 then
  begin
    // <StackPanel .../> becomes <StackPanel ...> child </StackPanel>
    M := TRegEx.Match(AXaml.Substring(APanel - 1), TagPattern, [roSingleLine]);
    Tag := M.Groups[2].Value;
    TagEnd := APanel + M.Length - 1; // the '>'
    At := TagEnd - 1;                 // the '/'
    while (At > APanel) and CharInSet(AXaml[At - 1], [' ', #9, #13, #10]) do
      Dec(At);
    Indent := IndentAt(AXaml, APanel);
    Exit(AXaml.Substring(0, At - 1) + '>' + NL + Indent + '    ' + AElement + NL + Indent + '</' + Tag + '>' +
      AXaml.Substring(TagEnd));
  end;
  if (AIndex >= 0) and (AIndex < Length(Children)) then
  begin
    At := Children[AIndex].Start;
    if OwnLine(AXaml, At) then
      Exit(AXaml.Insert(LineStart(AXaml, At) - 1, IndentAt(AXaml, At) + AElement + NL));
    Exit(AXaml.Insert(At - 1, AElement));
  end;
  if Children <> nil then
  begin
    At := Children[High(Children)].Stop;
    if not OwnLine(AXaml, Children[High(Children)].Start) then
      Exit(AXaml.Insert(At - 1, AElement));
    Exit(AXaml.Insert(At - 1, NL + IndentAt(AXaml, Children[High(Children)].Start) + AElement));
  end;
  // No children yet: before the end tag, one level deeper than the panel
  if OwnLine(AXaml, ContentEnd) then
    Exit(AXaml.Insert(LineStart(AXaml, ContentEnd) - 1, IndentAt(AXaml, APanel) + '    ' + AElement + NL));
  Result := AXaml.Insert(ContentEnd - 1, AElement);
end;

function DeleteElement(AXaml: string; ALine, ACol: Integer): string;
var
  From, Count: Integer;
begin
  Result := RemoveRange(AXaml, ElementAt(AXaml, IndexOf(AXaml, ALine, ACol)), From, Count);
end;

function CopyElement(const AXaml: string; ALine, ACol: Integer): string;
var
  Element: TRange;
begin
  TagAt(AXaml, ALine, ACol);
  Element := ElementAt(AXaml, IndexOf(AXaml, ALine, ACol));
  Result := Copy(AXaml, Element.Start, Element.Stop - Element.Start);
end;

function IsNameAttribute(const AName: string): Boolean;
begin
  Result := (AName = 'x:Name') or (AName = 'Name');
end;

procedure CollectNames(const AXaml: string; ANames: TStrings);
var
  Element, Attribute: TMatch;
  Quoted: string;
begin
  for Element in TRegEx.Matches(AXaml, TagPattern, [roSingleLine]) do
    if Element.Value.StartsWith('<!--') or (Element.Groups[1].Value = '/') then
      Continue
    else
      for Attribute in TRegEx.Matches(Element.Value, AttributePattern) do
        if IsNameAttribute(Attribute.Groups[2].Value) then
        begin
          Quoted := Attribute.Groups[4].Value;
          ANames.Add(Unescape(Quoted.Substring(1, Quoted.Length - 2)));
        end;
end;

function FreshName(const AName: string; ANames: TStrings): string;
var
  At, N: Integer;
  Base: string;
begin
  At := Length(AName);
  while (At > 0) and CharInSet(AName[At], ['0'..'9']) do
    Dec(At);
  Base := Copy(AName, 1, At);
  if At = Length(AName) then
    N := 1
  else
    N := StrToIntDef(Copy(AName, At + 1, MaxInt), 0) + 1;
  repeat
    Result := Base + IntToStr(N);
    Inc(N);
  until ANames.IndexOf(Result) < 0;
  ANames.Add(Result);
end;

function NewElementName(const AXaml, ATag: string): string;
var
  Names: TStringList;
begin
  Names := TStringList.Create;
  try
    Names.CaseSensitive := False;
    CollectNames(AXaml, Names);
    // SendButton1, not rw:SendButton1: the name becomes a Pascal field and handler prefix
    Result := FreshName(ATag.Substring(ATag.IndexOf(':') + 1), Names);
  finally
    Names.Free;
  end;
end;

function NamedToolboxXaml(const AXaml, ATag: string; ARow, AColumn: Integer): string;
begin
  Result := SetAttribute(ToolboxXaml(ATag, ARow, AColumn), 1, 1, 'x:Name', NewElementName(AXaml, ATag));
end;

function EnsureNamespace(const AXaml, APrefix, AUri: string): string;
var
  Root: TMatch;
begin
  Result := AXaml;
  if TRegEx.IsMatch(AXaml, '\sxmlns:' + APrefix + '\s*=') then
    Exit;
  // After the root's tag name, on its line: no line or element position moves
  Root := TRegEx.Match(AXaml, '<(?![?!])[A-Za-z_][\w:.]*');
  if Root.Success then
    Insert(' xmlns:' + APrefix + '="' + AUri + '"', Result, Root.Index + Root.Length);
end;

/// AXaml with xmlns:rw when ATag, a toolbox item, is one of RADWinUI's own controls.
function WithNamespaceFor(const AXaml, ATag: string): string;
begin
  if PaletteXamlTag(ATag).StartsWith(ControlsPrefix + ':') then
    Result := EnsureNamespace(AXaml, ControlsPrefix, ControlsNamespace)
  else
    Result := AXaml;
end;

function WithFreshNames(const AXaml, ASnippet: string): string;
var
  Names: TStringList;
  Element, Attribute: TMatch;
  Quoted, Replacement: string;
  At, Shift: Integer;
begin
  Names := TStringList.Create;
  try
    Names.Sorted := True;
    Names.CaseSensitive := False;
    Names.Duplicates := dupIgnore;
    CollectNames(AXaml, Names);
    Result := ASnippet;
    Shift := 0;
    for Element in TRegEx.Matches(ASnippet, TagPattern, [roSingleLine]) do
      if not Element.Value.StartsWith('<!--') and (Element.Groups[1].Value <> '/') then
        for Attribute in TRegEx.Matches(Element.Value, AttributePattern) do
          if IsNameAttribute(Attribute.Groups[2].Value) then
          begin
            Quoted := Attribute.Groups[4].Value;
            Replacement := Quoted[1] + FreshName(Unescape(Quoted.Substring(1, Quoted.Length - 2)), Names) + Quoted[1];
            At := Element.Index + Attribute.Groups[4].Index - 2 + Shift;
            Result := Result.Remove(At, Quoted.Length).Insert(At, Replacement);
            Inc(Shift, Replacement.Length - Quoted.Length);
          end;
  finally
    Names.Free;
  end;
end;

function PasteElement(AXaml: string; ALine, ACol: Integer; const ASnippet: string): string;
var
  At, ContentEnd, I: Integer;
  Target, Pasted: TRange;
  Snippet, Tag, Rest, Part: string;
  Parts: TArray<string>;
  Root: TMatch;
  Child: TRange;
begin
  Snippet := ASnippet.Trim;
  if (Snippet = '') or (Snippet[1] <> '<') then
    raise EXamlEdit.Create('The clipboard does not contain a XAML element');
  TagAt(Snippet, 1, 1);
  Pasted := ElementAt(Snippet, 1);
  if Pasted.Stop <> Length(Snippet) + 1 then
  begin
    // Several elements (a multi-selection was copied): one after the other, in their order
    Parts := nil;
    Rest := Snippet;
    while Rest <> '' do
    begin
      if Rest[1] <> '<' then
        raise EXamlEdit.Create('The clipboard does not contain XAML elements');
      Pasted := ElementAt(Rest, 1);
      Parts := Parts + [Copy(Rest, 1, Pasted.Stop - 1)];
      Rest := Copy(Rest, Pasted.Stop, MaxInt).TrimLeft;
    end;
    Result := AXaml;
    // Into a panel each goes last, so in order; after an element each goes right after it, so reversed
    Tag := TagAt(AXaml, ALine, ACol).Value;
    if TRegEx.IsMatch(Tag, '^<(Grid|StackPanel|Canvas)(\s|/?>)') then
      for Part in Parts do
        Result := PasteElement(Result, ALine, ACol, Part)
    else
      for I := High(Parts) downto 0 do
        Result := PasteElement(Result, ALine, ACol, Parts[I]);
    Exit;
  end;
  Snippet := WithFreshNames(AXaml, Snippet);
  At := IndexOf(AXaml, ALine, ACol);
  Tag := TagAt(AXaml, ALine, ACol).Value;
  if TRegEx.IsMatch(Tag, '^<(Grid|StackPanel|Canvas)(\s|/?>)') then
    Exit(InsertChildAt(AXaml, At, MaxInt, Snippet));
  Root := TRegEx.Match(AXaml, TagPattern, [roSingleLine]);
  while Root.Success and Root.Value.StartsWith('<!--') do
    Root := Root.NextMatch;
  if Root.Success and MatchStr(Root.Groups[2].Value, ['Window', 'Page', 'UserControl']) then
  begin
    if At = Root.Index then
      raise EXamlEdit.Create('Select a panel to paste into');
    for Child in ChildrenOf(AXaml, Root.Index, ContentEnd) do
      if Child.Start = At then
        raise EXamlEdit.Create('Select a panel to paste into');
  end;
  Target := ElementAt(AXaml, At);
  if OwnLine(AXaml, At) then
    Snippet := LineBreak(AXaml) + IndentAt(AXaml, At) + Snippet;
  Result := AXaml.Insert(Target.Stop - 1, Snippet);
end;

function InsertChild(AXaml: string; APanelLine, APanelCol, AIndex: Integer; const AElement: string): string;
begin
  Result := InsertChildAt(AXaml, IndexOf(AXaml, APanelLine, APanelCol), AIndex, AElement);
end;

function MoveElement(AXaml: string; ALine, ACol, APanelLine, APanelCol, AIndex, ARow, AColumn: Integer): string;
var
  Element: TRange;
  Panel, From, Count, I, ContentEnd: Integer;
  Snippet: string;
  Children: TArray<TRange>;
begin
  Element := ElementAt(AXaml, IndexOf(AXaml, ALine, ACol));
  Panel := IndexOf(AXaml, APanelLine, APanelCol);
  if (Panel >= Element.Start) and (Panel < Element.Stop) then
    raise EXamlEdit.Create('An element cannot move into itself');
  Snippet := Copy(AXaml, Element.Start, Element.Stop - Element.Start);
  if ARow < 0 then
    Snippet := RemoveAttribute(RemoveAttribute(Snippet, 1, 1, 'Grid.Row'), 1, 1, 'Grid.Column')
  else
  begin
    Snippet := SetAttribute(Snippet, 1, 1, 'Grid.Row', IntToStr(ARow));
    Snippet := SetAttribute(Snippet, 1, 1, 'Grid.Column', IntToStr(AColumn));
  end;
  // AIndex counts the element in its old place, when that place is this panel
  Children := ChildrenOf(AXaml, Panel, ContentEnd);
  for I := 0 to High(Children) do
    if (Children[I].Start = Element.Start) and (I < AIndex) then
      Dec(AIndex);
  Result := RemoveRange(AXaml, Element, From, Count);
  if Panel > From then
    Dec(Panel, Count);
  Result := InsertChildAt(Result, Panel, AIndex, Snippet);
end;

function ToolboxXaml(const ATag: string; ARow, AColumn: Integer): string;
var
  Tag: string;
begin
  Tag := ATag;
  if not Tag.Contains(':') then
    Tag := PaletteXamlTag(Tag);
  if Tag = 'rw:GlowTile' then
    Result := '<rw:GlowTile Width="160" Height="96" Background="#1C1C1E" CornerRadius="16" GlowBrush="Orange"'
  else if Tag = 'rw:NotchPanel' then
    Result := '<rw:NotchPanel'
  else if Tag = 'rw:HotKey' then
    Result := '<rw:HotKey Keys="Ctrl+Alt+T"'
  // The Styler with its look written out, so the Object Inspector starts from it
  else if Tag = 'rw:Styler' then
    Result := '<rw:Styler Theme="SystemDefault" Preset="Fluent"'
  else if Tag = 'rw:StyleBook' then
    Result := '<rw:StyleBook Title="My style" AccentLight="#0F6E8C" AccentDark="#38BDF8"'
  else if Tag.StartsWith('rw:') and Tag.EndsWith('TabBar') then
    // The tabs written out, so the Object Inspector shows them and the editor starts from them
    Result := '<' + Tag + ' Items="Home:Home, Search:Search, Likes:Heart, Profile:Contact"'
  // The action buttons with their label written out, so the Object Inspector shows it
  else if Tag = 'rw:HoldButton' then
    Result := '<rw:HoldButton Text="Hold to delete"'
  else if Tag = 'rw:SendButton' then
    Result := '<rw:SendButton Text="Send"'
  else if Tag = 'rw:ConfettiButton' then
    Result := '<rw:ConfettiButton Text="Celebrate"'
  else if Tag = 'rw:CopyButton' then
    Result := '<rw:CopyButton Text="join.app/x7Kq2"'
  else if Tag = 'rw:ShineButton' then
    Result := '<rw:ShineButton Text="Upgrade to Pro"'
  else if Tag = 'rw:SlideButton' then
    Result := '<rw:SlideButton Text="Slide to confirm"'
  // The text fields with their header written out
  else if Tag = 'rw:OtpCodeField' then
    Result := '<rw:OtpCodeField Header="Enter the code we sent"'
  else if Tag = 'rw:CardNumberField' then
    Result := '<rw:CardNumberField Header="Card"'
  else if Tag = 'rw:StrengthMeterField' then
    Result := '<rw:StrengthMeterField Header="New password"'
  else if Tag = 'rw:TagInputField' then
    Result := '<rw:TagInputField Header="Topics"'
  else if Tag = 'rw:GhostCompleteField' then
    Result := '<rw:GhostCompleteField Header="Email"'
  // The swipe lists and the progress steps with their rows or steps written out, so the editor starts from them
  else if (Tag = 'rw:LiquidDeleteList') or (Tag.StartsWith('rw:') and Tag.EndsWith('SwipeList')) then
    Result := '<' + Tag + ' Items="Leo Cruz|Sent the files|9:12; Ava Stone|Lunch tomorrow?|8:30; ' +
      'Mia Park|See you at 7?|9:41"'
  else if Tag = 'rw:OrderTrackingSteps' then
    Result := '<rw:OrderTrackingSteps Items="Ordered:Package, Packed:Package, Shipped:Package, Delivered:Home"'
  else if Tag.StartsWith('rw:') and Tag.EndsWith('Steps') then
    Result := '<' + Tag + ' Items="Cart:Cart, Address:Location, Payment:Card, Done:Check"'
  // The pagers with their page count
  else if Tag = 'rw:PillsPager' then
    Result := '<rw:PillsPager PageCount="9"'
  else if Tag.StartsWith('rw:') and Tag.EndsWith('Pager') then
    Result := '<' + Tag + ' PageCount="5"'
  // The data controls with their link written out, to fill in from the Object Inspector
  else if Tag = 'rw:DBNavigator' then
    Result := '<rw:DBNavigator DataSource=""'
  else if Tag = 'rw:DBGrid' then
    Result := '<rw:DBGrid DataSource="" Columns=""'
  else if Tag = 'rw:DBCtrlGrid' then
    Result := '<rw:DBCtrlGrid DataSource=""'
  else if Tag = 'rw:DBCheckBox' then
    Result := '<rw:DBCheckBox DataSource="" DataField="" Text="DBCheckBox"'
  else if (Tag = 'rw:DBLookupComboBox') or (Tag = 'rw:DBLookupListBox') then
    Result := '<' + Tag + ' DataSource="" DataField="" ListSource="" KeyField="" ListField=""'
  else if Tag.StartsWith('rw:DB') then
    Result := '<' + Tag + ' DataSource="" DataField=""'
  else if ATag = 'Button' then
    Result := '<Button Content="Button"'
  else if ATag = 'TextBlock' then
    Result := '<TextBlock Text="TextBlock"'
  else if ATag = 'TextBox' then
    Result := '<TextBox PlaceholderText="TextBox"'
  else if ATag = 'CheckBox' then
    Result := '<CheckBox Content="CheckBox"'
  else if ATag = 'ComboBox' then
    Result := '<ComboBox Width="160"'
  else if ATag = 'ListView' then
    Result := '<ListView Height="120"'
  else if ATag = 'Image' then
    Result := '<Image Width="64" Height="64"'
  else if ATag = 'StackPanel' then
    Result := '<StackPanel Spacing="8" MinHeight="40"'
  else if ATag = 'Grid' then
    Result := '<Grid MinHeight="80"'
  else if TRegEx.IsMatch(Tag, '^(?:[A-Za-z_]\w*:)?[A-Za-z_][A-Za-z0-9_.-]*$') then
    Result := '<' + Tag
  else
    raise EXamlEdit.CreateFmt('%s is not a valid XAML element name', [ATag]);
  if ARow > 0 then
    Result := Result + ' Grid.Row="' + IntToStr(ARow) + '"';
  if AColumn > 0 then
    Result := Result + ' Grid.Column="' + IntToStr(AColumn) + '"';
  Result := Result + '/>';
end;

/// ASnippet (one element, its start tag at 1:1) positioned as PlaceElement describes.
function Positioned(ASnippet: string; const AKind: string; ARow, AColumn, ALeft, ATop: Integer): string;
begin
  Result := ASnippet;
  if AKind = 'Canvas' then
  begin
    Result := SetAttribute(Result, 1, 1, 'Canvas.Left', IntToStr(ALeft));
    Result := SetAttribute(Result, 1, 1, 'Canvas.Top', IntToStr(ATop));
    Exit;
  end;
  if AKind <> 'Grid' then
    raise EXamlEdit.CreateFmt('%s is not a Grid or a Canvas', [AKind]);
  if ARow > 0 then
    Result := SetAttribute(Result, 1, 1, 'Grid.Row', IntToStr(ARow))
  else
    Result := RemoveAttribute(Result, 1, 1, 'Grid.Row');
  if AColumn > 0 then
    Result := SetAttribute(Result, 1, 1, 'Grid.Column', IntToStr(AColumn))
  else
    Result := RemoveAttribute(Result, 1, 1, 'Grid.Column');
  Result := SetAttribute(Result, 1, 1, 'HorizontalAlignment', 'Left');
  Result := SetAttribute(Result, 1, 1, 'VerticalAlignment', 'Top');
  Result := SetAttribute(Result, 1, 1, 'Margin', Format('%d,%d,0,0', [Max(ALeft, 0), Max(ATop, 0)]));
end;

function PlaceElement(AXaml: string; ALine, ACol, APanelLine, APanelCol: Integer; const AKind: string;
  ARow, AColumn, ALeft, ATop: Integer): string;
var
  Element: TRange;
  Panel, ContentEnd, From, Count: Integer;
  Snippet: string;
  Children: TArray<TRange>;
  Child: TRange;
  InPanel: Boolean;
begin
  Element := ElementAt(AXaml, IndexOf(AXaml, ALine, ACol));
  Panel := IndexOf(AXaml, APanelLine, APanelCol);
  if (Panel >= Element.Start) and (Panel < Element.Stop) then
    raise EXamlEdit.Create('An element cannot move into itself');
  Snippet := Positioned(Copy(AXaml, Element.Start, Element.Stop - Element.Start), AKind, ARow, AColumn, ALeft, ATop);
  InPanel := False;
  Children := ChildrenOf(AXaml, Panel, ContentEnd);
  for Child in Children do
    InPanel := InPanel or (Child.Start = Element.Start);
  if InPanel then
    // Same panel: only the start tag's attributes change, in place
    Exit(AXaml.Substring(0, Element.Start - 1) + Snippet + AXaml.Substring(Element.Stop - 1));
  Result := RemoveRange(AXaml, Element, From, Count);
  if Panel > From then
    Dec(Panel, Count);
  Result := InsertChildAt(Result, Panel, MaxInt, Snippet);
end;

/// The index in AElements of the element whose start tag is at ALine:ACol.
function ElementIndexAt(const AElements: TArray<TXamlElement>; ALine, ACol: Integer): Integer;
begin
  for Result := 0 to High(AElements) do
    if (AElements[Result].Line = ALine) and (AElements[Result].Column = ACol) then
      Exit;
  raise EXamlEdit.CreateFmt('No element at line %d, column %d', [ALine, ACol]);
end;

function CanReorderElement(const AXaml: string; ALine, ACol: Integer; AToFront: Boolean): Boolean;
var
  Elements: TArray<TXamlElement>;
  Children: TArray<TRange>;
  Child: TRange;
  I, ContentEnd, Target: Integer;
begin
  Elements := XamlElements(AXaml);
  I := ElementIndexAt(Elements, ALine, ACol);
  if Elements[I].DesignOnly or (Elements[I].ParentIndex < 0) or
    MatchStr(Elements[Elements[I].ParentIndex].Tag, ['Window', 'Page', 'UserControl']) then
    Exit(False);
  Children := ChildrenOf(AXaml, Elements[Elements[I].ParentIndex].Start, ContentEnd);
  if Length(Children) < 2 then
    Exit(False);
  if AToFront then
    Target := Children[High(Children)].Start
  else
    Target := Children[0].Start;
  Result := False;
  for Child in Children do
    if Child.Start = Elements[I].Start then
      Exit(Target <> Elements[I].Start);
end;

function ReorderElement(AXaml: string; ALine, ACol: Integer; AToFront: Boolean): string;
var
  Elements: TArray<TXamlElement>;
  Element: TRange;
  I, From, Count: Integer;
  Snippet: string;
begin
  if not CanReorderElement(AXaml, ALine, ACol, AToFront) then
    Exit(AXaml);
  Elements := XamlElements(AXaml);
  I := ElementIndexAt(Elements, ALine, ACol);
  Element := ElementAt(AXaml, Elements[I].Start);
  Snippet := Copy(AXaml, Element.Start, Element.Stop - Element.Start);
  // The parent starts before the element: removing the element does not move it
  Result := RemoveRange(AXaml, Element, From, Count);
  if AToFront then
    Result := InsertChildAt(Result, Elements[Elements[I].ParentIndex].Start, MaxInt, Snippet)
  else
    Result := InsertChildAt(Result, Elements[Elements[I].ParentIndex].Start, 0, Snippet);
end;

/// Whether Align writes the rows and columns of AGrid (its RADWinUI Align block).
function AlignLaysOut(const AXaml: string; const AGrid: TXamlElement): Boolean;
begin
  Result := (AGrid.Tag = 'Grid') and
    TRegEx.IsMatch(AXaml.Substring(AGrid.TagEnd - 1), '^\s*<!-- RADWinUI Align: begin -->');
end;

function CanNudgeElement(const AXaml: string; ALine, ACol: Integer): Boolean;
var
  Elements: TArray<TXamlElement>;
  I, Parent: Integer;
begin
  Elements := XamlElements(AXaml);
  I := ElementIndexAt(Elements, ALine, ACol);
  Parent := Elements[I].ParentIndex;
  Result := not Elements[I].DesignOnly and (Parent >= 0) and
    ((Elements[Parent].Tag = 'Canvas') or ((Elements[Parent].Tag = 'Grid') and not AlignLaysOut(AXaml, Elements[Parent])));
end;

function NudgeElement(AXaml: string; ALine, ACol, ALeft, ATop: Integer): string;
var
  Elements: TArray<TXamlElement>;
begin
  if not CanNudgeElement(AXaml, ALine, ACol) then
    raise EXamlEdit.Create('Its parent lays this element out, it cannot be moved freely');
  Elements := XamlElements(AXaml);
  if Elements[Elements[ElementIndexAt(Elements, ALine, ACol)].ParentIndex].Tag = 'Canvas' then
  begin
    Result := SetAttribute(AXaml, ALine, ACol, 'Canvas.Left', IntToStr(ALeft));
    Exit(SetAttribute(Result, ALine, ACol, 'Canvas.Top', IntToStr(ATop)));
  end;
  Result := SetAttribute(AXaml, ALine, ACol, 'HorizontalAlignment', 'Left');
  Result := SetAttribute(Result, ALine, ACol, 'VerticalAlignment', 'Top');
  Result := SetAttribute(Result, ALine, ACol, 'Margin', Format('%d,%d,0,0', [ALeft, ATop]));
end;

function AddGridTrack(AXaml: string; ALine, ACol: Integer; AColumn: Boolean): string;
const
  Definitions: array[Boolean] of string = ('Grid.RowDefinitions', 'Grid.ColumnDefinitions');
  Tracks: array[Boolean] of string = ('<RowDefinition Height="*"/>', '<ColumnDefinition Width="*"/>');
var
  Elements: TArray<TXamlElement>;
  I, J, ContentEnd: Integer;
  NL, Indent: string;
begin
  Elements := XamlElements(AXaml);
  I := ElementIndexAt(Elements, ALine, ACol);
  if Elements[I].Tag <> 'Grid' then
    raise EXamlEdit.Create('Rows and columns belong to a Grid');
  if AlignLaysOut(AXaml, Elements[I]) then
    raise EXamlEdit.Create('Align lays out the rows and columns of this Grid. Use a nested Grid for your own.');
  for J := 0 to High(Elements) do
    if (Elements[J].ParentIndex = I) and (Elements[J].Tag = Definitions[AColumn]) then
    begin
      Result := InsertChildAt(AXaml, Elements[J].Start, MaxInt, Tracks[AColumn]);
      // Empty definitions still make one implicit track: it gets written out too
      if ChildrenOf(AXaml, Elements[J].Start, ContentEnd) = nil then
        Result := InsertChildAt(Result, Elements[J].Start, MaxInt, Tracks[AColumn]);
      Exit;
    end;
  NL := LineBreak(AXaml);
  Indent := IndentAt(AXaml, Elements[I].Start) + '    ';
  Result := InsertChildAt(AXaml, Elements[I].Start, 0, '<' + Definitions[AColumn] + '>' +
    NL + Indent + '    ' + Tracks[AColumn] + NL + Indent + '    ' + Tracks[AColumn] +
    NL + Indent + '</' + Definitions[AColumn] + '>');
end;

type
  TItemsKind = record
    Control, Items, Item, Attribute, Text: string;
  end;

const
  ItemsKinds: array[0..8] of TItemsKind = (
    (Control: 'TabView'; Items: 'TabItems'; Item: 'TabViewItem'; Attribute: 'Header'; Text: 'Tab'),
    (Control: 'NavigationView'; Items: 'MenuItems'; Item: 'NavigationViewItem'; Attribute: 'Content'; Text: 'Item'),
    (Control: 'ListView'; Items: 'Items'; Item: 'ListViewItem'; Attribute: 'Content'; Text: 'Item'),
    (Control: 'GridView'; Items: 'Items'; Item: 'GridViewItem'; Attribute: 'Content'; Text: 'Item'),
    (Control: 'ListBox'; Items: 'Items'; Item: 'ListBoxItem'; Attribute: 'Content'; Text: 'Item'),
    (Control: 'ComboBox'; Items: 'Items'; Item: 'ComboBoxItem'; Attribute: 'Content'; Text: 'Item'),
    (Control: 'MenuBar'; Items: 'Items'; Item: 'MenuBarItem'; Attribute: 'Title'; Text: 'Menu'),
    (Control: 'RadioButtons'; Items: 'Items'; Item: 'RadioButton'; Attribute: 'Content'; Text: 'Option'),
    (Control: 'Pivot'; Items: 'Items'; Item: 'PivotItem'; Attribute: 'Header'; Text: 'Item'));

function ItemsKindOf(const ATag: string; out AKind: TItemsKind): Boolean;
var
  Kind: TItemsKind;
begin
  for Kind in ItemsKinds do
    if Kind.Control = ATag then
    begin
      AKind := Kind;
      Exit(True);
    end;
  Result := False;
end;

function ItemTagOf(const ATag: string): string;
var
  Kind: TItemsKind;
begin
  if ItemsKindOf(ATag, Kind) then
    Result := Kind.Item
  else
    Result := '';
end;

function AddItem(AXaml: string; ALine, ACol: Integer): string;
var
  Elements: TArray<TXamlElement>;
  Kind: TItemsKind;
  I, J, Items, Count: Integer;
  Source, Value, NL, Indent, Item, Holder: string;
begin
  Elements := XamlElements(AXaml);
  I := ElementIndexAt(Elements, ALine, ACol);
  if not ItemsKindOf(Elements[I].Tag, Kind) then
    raise EXamlEdit.CreateFmt('%s has no items to add to', [Elements[I].Tag]);
  for Source in TArray<string>.Create('ItemsSource', Kind.Items + 'Source') do
    if GetAttribute(AXaml, ALine, ACol, Source, Value) then
      raise EXamlEdit.CreateFmt('The items of this %s come from its %s', [Kind.Control, Source]);
  // Items are children of the control or of its items property element
  Holder := Kind.Control + '.' + Kind.Items;
  Items := -1;
  Count := 0;
  for J := 0 to High(Elements) do
    if Elements[J].DesignOnly then
      Continue
    else if (Elements[J].ParentIndex = I) and (Elements[J].Tag = Holder) then
      Items := J
    else if (Elements[J].Tag = Kind.Item) and ((Elements[J].ParentIndex = I) or
      ((Elements[J].ParentIndex >= 0) and (Elements[Elements[J].ParentIndex].ParentIndex = I) and
      (Elements[Elements[J].ParentIndex].Tag = Holder))) then
      Inc(Count);
  Item := '<' + Kind.Item + ' ' + Kind.Attribute + '="' + Kind.Text + ' ' + IntToStr(Count + 1) + '"/>';
  if Items >= 0 then
    Exit(InsertChildAt(AXaml, Elements[Items].Start, MaxInt, Item));
  // Items and TabItems are content properties, a NavigationView's content is its page
  if Kind.Control <> 'NavigationView' then
    Exit(InsertChildAt(AXaml, Elements[I].Start, MaxInt, Item));
  NL := LineBreak(AXaml);
  Indent := IndentAt(AXaml, Elements[I].Start) + '    ';
  Result := InsertChildAt(AXaml, Elements[I].Start, 0, '<' + Holder + '>' + NL + Indent + '    ' + Item +
    NL + Indent + '</' + Holder + '>');
end;

/// The Styler and the StyleBook theme the whole app: one of each is enough
procedure CheckSingleInstance(const AXaml, ATag: string);
var
  Tag: string;
  Element: TXamlElement;
begin
  Tag := ATag;
  if not Tag.Contains(':') then
    Tag := PaletteXamlTag(Tag);
  if (Tag <> 'rw:Styler') and (Tag <> 'rw:StyleBook') then
    Exit;
  for Element in XamlElements(AXaml) do
    if Element.Tag = Tag then
      raise EXamlEdit.CreateFmt('There is a %s here already: one themes the whole app', [Tag.Substring(3)]);
end;

function ApplyDesignerEvent(AXaml: string; const AEvent: string): string;
var
  P, Fields: TArray<string>;
  Moves: TArray<TXamlNudge>;
  Move: TXamlNudge;
  Part: string;
begin
  // NUDGEMULTI or MOVEMULTI <line> <column> <left> <top>;...: several elements moved in their panels
  if AEvent.StartsWith('NUDGEMULTI ') or AEvent.StartsWith('MOVEMULTI ') then
  begin
    Moves := nil;
    for Part in AEvent.Substring(AEvent.IndexOf(' ') + 1).Split([';']) do
    begin
      Fields := Part.Split([' ']);
      if Length(Fields) <> 4 then
        raise EXamlEdit.Create('Not a designer event: ' + AEvent);
      Move.Line := Fields[0].ToInteger;
      Move.Column := Fields[1].ToInteger;
      Move.Left := Fields[2].ToInteger;
      Move.Top := Fields[3].ToInteger;
      Moves := Moves + [Move];
    end;
    Exit(NudgeElements(AXaml, Moves));
  end;
  P := AEvent.Split([' ']);
  if (Length(P) = 10) and (P[0] = 'PLACE') then
    Exit(PlaceElement(AXaml, P[1].ToInteger, P[2].ToInteger, P[3].ToInteger, P[4].ToInteger, P[5],
      P[6].ToInteger, P[7].ToInteger, P[8].ToInteger, P[9].ToInteger));
  if ((Length(P) = 9) and (P[0] = 'INSERTAT')) or ((Length(P) = 7) and (P[0] = 'INSERT')) then
    CheckSingleInstance(AXaml, P[1]);
  if (Length(P) = 9) and (P[0] = 'INSERTAT') then
    Exit(WithNamespaceFor(InsertChild(AXaml, P[2].ToInteger, P[3].ToInteger, MaxInt,
      Positioned(NamedToolboxXaml(AXaml, P[1], 0, 0), P[4], P[5].ToInteger, P[6].ToInteger, P[7].ToInteger, P[8].ToInteger)),
      P[1]));
  if (Length(P) = 7) and (P[0] = 'INSERT') then
    Result := WithNamespaceFor(InsertChild(AXaml, P[2].ToInteger, P[3].ToInteger, P[4].ToInteger,
      NamedToolboxXaml(AXaml, P[1], P[5].ToInteger, P[6].ToInteger)), P[1])
  else if (Length(P) = 8) and (P[0] = 'MOVE') then
    Result := MoveElement(AXaml, P[1].ToInteger, P[2].ToInteger, P[3].ToInteger, P[4].ToInteger, P[5].ToInteger,
      P[6].ToInteger, P[7].ToInteger)
  else if (Length(P) = 3) and (P[0] = 'DELETE') then
    Result := DeleteElement(AXaml, P[1].ToInteger, P[2].ToInteger)
  else
    raise EXamlEdit.Create('Not a designer event: ' + AEvent);
end;

{ TXamlPosition }

class function TXamlPosition.Create(ALine, AColumn: Integer): TXamlPosition;
begin
  Result.Line := ALine;
  Result.Column := AColumn;
end;

/// APositions from the last in the text to the first: an edit there leaves the earlier ones in place.
function Descending(const APositions: TArray<TXamlPosition>): TArray<TXamlPosition>;
var
  I, J: Integer;
  Swap: TXamlPosition;
begin
  Result := Copy(APositions);
  for I := 1 to High(Result) do
    for J := I downto 1 do
      if (Result[J].Line > Result[J - 1].Line) or
        ((Result[J].Line = Result[J - 1].Line) and (Result[J].Column > Result[J - 1].Column)) then
      begin
        Swap := Result[J];
        Result[J] := Result[J - 1];
        Result[J - 1] := Swap;
      end
      else
        Break;
end;

/// Without the positions of elements inside another one of APositions.
function Outermost(const AXaml: string; const APositions: TArray<TXamlPosition>): TArray<TXamlPosition>;
var
  I, J: Integer;
  Ranges: TArray<TRange>;
  Inside: Boolean;
begin
  SetLength(Ranges, Length(APositions));
  for I := 0 to High(APositions) do
    Ranges[I] := ElementAt(AXaml, IndexOf(AXaml, APositions[I].Line, APositions[I].Column));
  Result := nil;
  for I := 0 to High(APositions) do
  begin
    Inside := False;
    for J := 0 to High(APositions) do
      if (I <> J) and (Ranges[J].Start <= Ranges[I].Start) and (Ranges[I].Stop <= Ranges[J].Stop) and
        ((Ranges[J].Start <> Ranges[I].Start) or (J < I)) then
        Inside := True;
    if not Inside then
      Result := Result + [APositions[I]];
  end;
end;

function DeleteElements(AXaml: string; const APositions: TArray<TXamlPosition>): string;
var
  Position: TXamlPosition;
begin
  Result := AXaml;
  for Position in Descending(Outermost(AXaml, APositions)) do
    Result := DeleteElement(Result, Position.Line, Position.Column);
end;

function CopyElements(const AXaml: string; const APositions: TArray<TXamlPosition>): string;
var
  Positions: TArray<TXamlPosition>;
  I: Integer;
begin
  Positions := Descending(Outermost(AXaml, APositions));
  Result := '';
  for I := High(Positions) downto 0 do
  begin
    if Result <> '' then
      Result := Result + LineBreak(AXaml);
    Result := Result + CopyElement(AXaml, Positions[I].Line, Positions[I].Column);
  end;
end;

function SetAttributeOn(AXaml: string; const APositions: TArray<TXamlPosition>; const AName, AValue: string): string;
var
  Position: TXamlPosition;
begin
  Result := AXaml;
  for Position in Descending(APositions) do
    if AValue = '' then
      Result := RemoveAttribute(Result, Position.Line, Position.Column, AName)
    else
      Result := SetAttribute(Result, Position.Line, Position.Column, AName, AValue);
end;

function NudgeElements(AXaml: string; const AMoves: TArray<TXamlNudge>): string;
var
  Positions: TArray<TXamlPosition>;
  Position: TXamlPosition;
  Move: TXamlNudge;
begin
  Positions := nil;
  for Move in AMoves do
    Positions := Positions + [TXamlPosition.Create(Move.Line, Move.Column)];
  Result := AXaml;
  for Position in Descending(Positions) do
    for Move in AMoves do
      if (Move.Line = Position.Line) and (Move.Column = Position.Column) and
        CanNudgeElement(Result, Move.Line, Move.Column) then
        Result := NudgeElement(Result, Move.Line, Move.Column, Move.Left, Move.Top);
end;

function TXamlNudgeBurst.Next(const ASource, AEvent: string; ANow: Cardinal): string;
begin
  if AEvent.StartsWith('NUDGEMULTI ') and (Text <> '') and (ASource = Text) and (ANow - At < 1500) then
    Result := ApplyDesignerEvent(Base, AEvent)
  else
  begin
    Result := ApplyDesignerEvent(ASource, AEvent);
    Base := ASource;
  end;
  Text := Result;
  At := ANow;
end;

function SlashShortCut(AVkScan: SmallInt): Word;
const
  scShift = $2000;
  scCtrl = $4000;
begin
  Result := 0;
  if (AVkScan = -1) or (Hi(Word(AVkScan)) and 6 <> 0) then // no key, or it needs Ctrl or Alt (AltGr)
    Exit;
  Result := Lo(Word(AVkScan)) or scCtrl;
  if Hi(Word(AVkScan)) and 1 <> 0 then
    Result := Result or scShift;
end;

const
  CommentStart = '<!--';
  CommentEnd = '-->';

function Occurrences(const AText, APart: string): Integer;
var
  At: Integer;
begin
  Result := 0;
  At := AText.IndexOf(APart);
  while At >= 0 do
  begin
    Inc(Result);
    At := AText.IndexOf(APart, At + Length(APart));
  end;
end;

/// AText without the comment markers around its non-blank part, and one space inside each.
function Uncomment(const AText: string): string;
var
  First, Last: Integer;
begin
  First := AText.IndexOf(CommentStart);
  Last := AText.LastIndexOf(CommentEnd);
  Result := Copy(AText, 1, First);
  if Copy(AText, First + Length(CommentStart) + 1, 1) = ' ' then
    Inc(First);
  if (Last > First + Length(CommentStart)) and (AText[Last] = ' ') then
    Dec(Last);
  Result := Result + Copy(AText, First + Length(CommentStart) + 1, Last - First - Length(CommentStart)) +
    Copy(AText, AText.LastIndexOf(CommentEnd) + Length(CommentEnd) + 1, MaxInt);
end;

function IsComment(const AText: string): Boolean;
var
  Trimmed: string;
begin
  Trimmed := AText.Trim;
  Result := Trimmed.StartsWith(CommentStart) and Trimmed.EndsWith(CommentEnd) and
    (Length(Trimmed) >= Length(CommentStart) + Length(CommentEnd));
end;

function ToggleXamlComment(const AXaml: string; ASelStart, ASelEnd: Integer): string;
var
  Skipped: TArray<Integer>;
begin
  Result := ToggleXamlComment(AXaml, ASelStart, ASelEnd, Skipped);
end;

function ToggleXamlComment(const AXaml: string; ASelStart, ASelEnd: Integer; out ASkipped: TArray<Integer>): string;
var
  First, Last, Head, Tail, I, FirstLine: Integer;
  Block: string;
  Lines: TArray<string>;
  AllComments: Boolean;

  function IsLineComment(const ALine: string): Boolean;
  begin
    Result := IsComment(ALine) and (Occurrences(ALine, CommentStart) = 1) and (Occurrences(ALine, CommentEnd) = 1);
  end;

begin
  ASkipped := nil;
  if ASelEnd < ASelStart then
  begin
    I := ASelStart;
    ASelStart := ASelEnd;
    ASelEnd := I;
  end;
  ASelStart := EnsureRange(ASelStart, 0, Length(AXaml));
  ASelEnd := EnsureRange(ASelEnd, 0, Length(AXaml));
  // A selection that ends at the start of a line leaves that line out
  if (ASelEnd > ASelStart) and (AXaml[ASelEnd] = #10) then
    Dec(ASelEnd);
  // Whole lines, without the line break of the last one
  if ASelStart = 0 then
    First := 0
  else
    First := AXaml.LastIndexOf(#10, ASelStart - 1) + 1;
  Last := AXaml.IndexOf(#10, ASelEnd);
  if Last < 0 then
    Last := Length(AXaml);
  if (Last > First) and (AXaml[Last] = #13) then
    Dec(Last);
  Block := Copy(AXaml, First + 1, Last - First);
  if Block.Trim = '' then
    Exit(AXaml);
  FirstLine := Occurrences(Copy(AXaml, 1, First), #10) + 1;

  Lines := Block.Split([#10]);
  if (Length(Lines) > 1) and IsComment(Block) and (Occurrences(Block, CommentStart) = 1) and
    (Occurrences(Block, CommentEnd) = 1) then
    // One comment over several lines: its markers go
    Block := Uncomment(Block)
  else
  begin
    // Line by line, like the Pascal editor: all comments are uncommented, else each line is commented
    AllComments := True;
    for I := 0 to High(Lines) do
      if (Lines[I].Trim <> '') and not IsLineComment(Lines[I]) then
        AllComments := False;
    for I := 0 to High(Lines) do
    begin
      if Lines[I].Trim = '' then
        Continue; // empty lines stay empty
      if AllComments then
        Lines[I] := Uncomment(Lines[I])
      else if IsLineComment(Lines[I]) then
        Continue // already a comment: a comment cannot hold another one
      else if Lines[I].Contains('--') then
        ASkipped := ASkipped + [FirstLine + I] // a XAML comment cannot hold "--"
      else
      begin
        Head := 1;
        while CharInSet(Lines[I][Head], [' ', #9]) do
          Inc(Head);
        Tail := Length(Lines[I]);
        while CharInSet(Lines[I][Tail], [' ', #9, #13]) do
          Dec(Tail);
        Lines[I] := Copy(Lines[I], 1, Head - 1) + CommentStart + ' ' + Copy(Lines[I], Head, Tail - Head + 1) + ' ' +
          CommentEnd + Copy(Lines[I], Tail + 1, MaxInt);
      end;
    end;
    Block := string.Join(#10, Lines);
  end;
  Result := Copy(AXaml, 1, First) + Block + Copy(AXaml, Last + 1, MaxInt);
end;

end.
