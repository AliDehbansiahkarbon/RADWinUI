unit Typewriter.Sounds;

{
  The sounds of an old mechanical typewriter, made from scratch at run time:
  no recordings, no sound files. Every sound is a mix of filtered noise bursts
  and a few damped resonances, with the loudness curve and the spectrum of
  the real machine: a crack of a few milliseconds, mostly above 2 kHz, then a
  short rattle of the frame. They are shaped like the parts that make them:
  the typebar hitting the platen, the escapement letting the carriage step
  on, the ratchet of the line feed, the carriage sliding back and the margin
  bell. Each call varies the timing, pitch and loudness a little, so no two
  key strikes sound the same.

  The unit only uses the System unit, so it also builds outside the app,
  for example to write the sounds to WAV files.
}

interface

type
  TSoundSamples = array of Single;

  TTypewriterSynth = class
  strict private
    FRate: Integer;
    FSeed: Cardinal;
    function Rnd: Single;
    function Vary(AValue, AAmount: Single): Single;
    function Samples(AMs: Single): Integer;
    function NewBuffer(AMs: Single): TSoundSamples;
    procedure AddResonance(var ABuffer: TSoundSamples; AStartMs, AFreq, ADecayMs, AAmp: Single);
    procedure AddNoise(var ABuffer: TSoundSamples; AStartMs, ADecayMs, AAmp, ALowCut, AHighCut: Single;
      AAttackMs: Single = 0.15);
    procedure AddClick(var ABuffer: TSoundSamples; AStartMs, AAmp, ABright: Single);
    procedure AddRustle(var ABuffer: TSoundSamples; AStartMs, ALengthMs, AAmp: Single);
    procedure Finish(var ABuffer: TSoundSamples; APeak: Single);
  public
    constructor Create(ASampleRate: Integer = 44100; ASeed: Cardinal = 20261127);
    /// <summary>A key: the typebar flies up, hits the platen, the carriage steps on.</summary>
    function KeyStrike(AHeavy: Boolean): TSoundSamples;
    /// <summary>The space bar: no typebar, a dull clunk and the escapement.</summary>
    function Space: TSoundSamples;
    /// <summary>The backspace key pulling the carriage one step back.</summary>
    function Backspace: TSoundSamples;
    /// <summary>
    ///   The return lever: the line feed ratchet, the carriage sliding back over
    ///   ATravel (0 to 1, the share of the line it travels) and the slam at the end.
    /// </summary>
    function CarriageReturn(ATravel: Single): TSoundSamples;
    /// <summary>The margin bell.</summary>
    function Bell: TSoundSamples;
    /// <summary>A key that cannot type: the typebars are locked.</summary>
    function Jam: TSoundSamples;
    /// <summary>A sheet pulled out with the knob and a new one rolled in.</summary>
    function NewSheet: TSoundSamples;
    property SampleRate: Integer read FRate;
  end;

implementation

const
  TwoPi = 6.283185307179586;

type
  // A two-pole filter (RBJ cookbook), enough for shaping noise
  TBiquad = record
    B0, B1, B2, A1, A2: Single;
    X1, X2, Y1, Y2: Single;
    procedure LowPass(ARate: Integer; AFreq, AQ: Single);
    procedure HighPass(ARate: Integer; AFreq, AQ: Single);
    function Step(AX: Single): Single;
  end;

procedure TBiquad.LowPass(ARate: Integer; AFreq, AQ: Single);
var
  W, Alpha, C, A0: Single;
begin
  W := TwoPi * AFreq / ARate;
  Alpha := Sin(W) / (2 * AQ);
  C := Cos(W);
  A0 := 1 + Alpha;
  B0 := (1 - C) / 2 / A0;
  B1 := (1 - C) / A0;
  B2 := B0;
  A1 := -2 * C / A0;
  A2 := (1 - Alpha) / A0;
  X1 := 0; X2 := 0; Y1 := 0; Y2 := 0;
end;

procedure TBiquad.HighPass(ARate: Integer; AFreq, AQ: Single);
var
  W, Alpha, C, A0: Single;
begin
  W := TwoPi * AFreq / ARate;
  Alpha := Sin(W) / (2 * AQ);
  C := Cos(W);
  A0 := 1 + Alpha;
  B0 := (1 + C) / 2 / A0;
  B1 := -(1 + C) / A0;
  B2 := B0;
  A1 := -2 * C / A0;
  A2 := (1 - Alpha) / A0;
  X1 := 0; X2 := 0; Y1 := 0; Y2 := 0;
end;

function TBiquad.Step(AX: Single): Single;
begin
  Result := B0 * AX + B1 * X1 + B2 * X2 - A1 * Y1 - A2 * Y2;
  X2 := X1;
  X1 := AX;
  Y2 := Y1;
  Y1 := Result;
end;

function SoftClip(AX: Single): Single;
var
  A: Single;
begin
  A := Abs(AX);
  if A <= 0.8 then
    Exit(AX);
  // A gentle knee above 0.8 instead of a hard edge
  A := 0.8 + 0.2 * (1 - Exp(-(A - 0.8) / 0.2));
  if AX < 0 then
    Result := -A
  else
    Result := A;
end;

{ TTypewriterSynth }

constructor TTypewriterSynth.Create(ASampleRate: Integer; ASeed: Cardinal);
begin
  inherited Create;
  FRate := ASampleRate;
  FSeed := ASeed;
end;

function TTypewriterSynth.Rnd: Single;
begin
  // A small LCG of its own: the same seed always gives the same sounds
  {$Q-}{$R-}
  FSeed := FSeed * 1664525 + 1013904223;
  Result := (FSeed shr 8) / 16777216.0;
end;

function TTypewriterSynth.Vary(AValue, AAmount: Single): Single;
begin
  Result := AValue * (1 + AAmount * (Rnd * 2 - 1));
end;

function TTypewriterSynth.Samples(AMs: Single): Integer;
begin
  Result := Round(AMs * FRate / 1000);
end;

function TTypewriterSynth.NewBuffer(AMs: Single): TSoundSamples;
var
  I: Integer;
begin
  SetLength(Result, Samples(AMs));
  for I := 0 to High(Result) do
    Result[I] := 0;
end;

procedure TTypewriterSynth.AddResonance(var ABuffer: TSoundSamples; AStartMs, AFreq, ADecayMs, AAmp: Single);
var
  I, Start, Count, Attack: Integer;
  T, Env, Phase: Single;
begin
  Start := Samples(AStartMs);
  Count := Samples(ADecayMs * 7);
  Attack := Samples(0.25) + 1;
  Phase := Rnd * TwoPi;
  for I := 0 to Count - 1 do
  begin
    if Start + I > High(ABuffer) then
      Break;
    T := I / FRate;
    Env := AAmp * Exp(-T * 1000 / ADecayMs);
    if I < Attack then
      Env := Env * I / Attack;
    ABuffer[Start + I] := ABuffer[Start + I] + Env * Sin(Phase + TwoPi * AFreq * T);
  end;
end;

procedure TTypewriterSynth.AddNoise(var ABuffer: TSoundSamples; AStartMs, ADecayMs, AAmp, ALowCut, AHighCut,
  AAttackMs: Single);
var
  I, Start, Count, Attack: Integer;
  T, Env, X: Single;
  High1, High2, Low1, Low2: TBiquad;
begin
  Start := Samples(AStartMs);
  Count := Samples(ADecayMs * 7);
  Attack := Samples(AAttackMs) + 1;
  High1.HighPass(FRate, ALowCut, 0.707);
  High2.HighPass(FRate, ALowCut, 0.707);
  Low1.LowPass(FRate, AHighCut, 0.707);
  Low2.LowPass(FRate, AHighCut, 0.707);
  for I := 0 to Count - 1 do
  begin
    if Start + I > High(ABuffer) then
      Break;
    T := I / FRate;
    Env := AAmp * Exp(-T * 1000 / ADecayMs);
    if I < Attack then
      Env := Env * I / Attack;
    X := Rnd * 2 - 1;
    X := Low2.Step(Low1.Step(High2.Step(High1.Step(X))));
    ABuffer[Start + I] := ABuffer[Start + I] + Env * X * 2.2;
  end;
end;

procedure TTypewriterSynth.AddClick(var ABuffer: TSoundSamples; AStartMs, AAmp, ABright: Single);
begin
  // A small metal part snapping into place: a sharp tick and a short rattle
  AddNoise(ABuffer, AStartMs, Vary(0.7, 0.2), AAmp, 2000 * ABright, 15000, 0.03);
  AddNoise(ABuffer, AStartMs + 0.5, Vary(5, 0.2), AAmp * 0.12, 1200 * ABright, 12000, 0.5);
  AddResonance(ABuffer, AStartMs, Vary(2900 * ABright, 0.05), 4, AAmp * 0.08);
end;

procedure TTypewriterSynth.AddRustle(var ABuffer: TSoundSamples; AStartMs, ALengthMs, AAmp: Single);
var
  I, Start, Count: Integer;
  Pos, Env, X: Single;
  High1, Low1: TBiquad;
begin
  Start := Samples(AStartMs);
  Count := Samples(ALengthMs);
  High1.HighPass(FRate, 1800, 0.6);
  Low1.LowPass(FRate, 9000, 0.707);
  Env := 0;
  for I := 0 to Count - 1 do
  begin
    if Start + I > High(ABuffer) then
      Break;
    Pos := I / Count;
    // Paper on rubber: an uneven, crackling hiss
    if Rnd < 0.004 then
      Env := AAmp * (0.4 + Rnd);
    Env := Env * 0.9993 + AAmp * 0.0004;
    X := Low1.Step(High1.Step(Rnd * 2 - 1));
    ABuffer[Start + I] := ABuffer[Start + I] + Env * Sin(Pos * 3.14159265) * X * 2.4;
  end;
end;

procedure TTypewriterSynth.Finish(var ABuffer: TSoundSamples; APeak: Single);
var
  I, Fade: Integer;
  Max, Scale: Single;
  Dc: TBiquad;
begin
  // No DC offset, the requested peak, and a short fade at the end against clicks
  Dc.HighPass(FRate, 40, 0.707);
  for I := 0 to High(ABuffer) do
    ABuffer[I] := Dc.Step(ABuffer[I]);
  Max := 0;
  for I := 0 to High(ABuffer) do
    if Abs(ABuffer[I]) > Max then
      Max := Abs(ABuffer[I]);
  if Max > 0 then
    Scale := APeak / Max
  else
    Scale := 0;
  Fade := Samples(8);
  if Fade > Length(ABuffer) then
    Fade := Length(ABuffer);
  for I := 0 to High(ABuffer) do
  begin
    ABuffer[I] := ABuffer[I] * Scale;
    if I >= Length(ABuffer) - Fade then
      ABuffer[I] := ABuffer[I] * (Length(ABuffer) - I) / Fade;
    ABuffer[I] := SoftClip(ABuffer[I]);
  end;
end;

function TTypewriterSynth.KeyStrike(AHeavy: Boolean): TSoundSamples;
var
  Strike, Release: Single;
begin
  Result := NewBuffer(260);
  Strike := 2;
  // The typebar hits the platen: a very short, bright crack of metal on rubber
  // and paper, most of it above 2 kHz, gone in a few milliseconds
  AddNoise(Result, Strike, Vary(1.1, 0.2), 1.0, 1800, 16000, 0.05);
  AddNoise(Result, Strike, Vary(1.6, 0.2), 0.45, 700, 5000, 0.05);
  AddNoise(Result, Strike, Vary(1.8, 0.2), 0.9, 2000, 4500, 0.05);
  // The rest of the machine answers: a rattling tail of the frame and the
  // carriage, with a little ring of the typebar around 2.8 kHz
  AddNoise(Result, Strike + 1, Vary(28, 0.2), Vary(0.1, 0.2), 900, 14000, 1.5);
  AddNoise(Result, Strike + 1, Vary(18, 0.2), 0.05, 150, 1100, 1.5);
  // The room around the machine
  AddNoise(Result, Strike + 4, 60, 0.018, 500, 9000, 6);
  AddResonance(Result, Strike, Vary(2820, 0.03), Vary(16, 0.2), 0.035);
  AddResonance(Result, Strike, Vary(3300, 0.03), Vary(10, 0.2), 0.02);
  AddResonance(Result, Strike, Vary(880, 0.04), Vary(12, 0.2), 0.02);
  // A soft knock of the desk under the machine
  AddNoise(Result, Strike, 8, 0.08, 60, 220, 0.5);
  // The key and its typebar fall back into the rest a moment later
  Release := Vary(105, 0.15);
  AddNoise(Result, Release, Vary(3, 0.25), Vary(0.09, 0.3), 1500, 9000, 1.2);
  AddNoise(Result, Release + 1, 10, 0.02, 800, 9000, 1);
  if AHeavy then
    Finish(Result, Vary(0.8, 0.06))
  else
    Finish(Result, Vary(0.68, 0.1));
end;

function TTypewriterSynth.Space: TSoundSamples;
var
  Escape: Single;
begin
  Result := NewBuffer(200);
  // The wide bar is heavier and hits only its own stop: duller than a letter
  AddNoise(Result, 2, Vary(1.4, 0.2), 0.7, 900, 9000, 0.08);
  AddNoise(Result, 2, Vary(3, 0.2), 0.45, 250, 2200, 0.08);
  AddNoise(Result, 3, Vary(20, 0.2), 0.06, 600, 10000, 1.5);
  AddNoise(Result, 2, 7, 0.08, 60, 240, 0.5);
  // The escapement lets the carriage step on
  Escape := Vary(24, 0.15);
  AddClick(Result, Escape, Vary(0.3, 0.2), 1);
  AddNoise(Result, Vary(110, 0.15), 3, 0.07, 1200, 8000, 1.2);
  Finish(Result, Vary(0.55, 0.08));
end;

function TTypewriterSynth.Backspace: TSoundSamples;
begin
  Result := NewBuffer(180);
  AddNoise(Result, 2, 1.3, 0.6, 1200, 12000, 0.05);
  AddNoise(Result, 2, 3, 0.35, 400, 2500, 0.05);
  // The carriage pulled back against the escapement: two quick catches
  AddClick(Result, Vary(22, 0.1), 0.45, 0.9);
  AddClick(Result, Vary(31, 0.1), 0.3, 1);
  AddNoise(Result, 22, 18, 0.05, 700, 9000, 1);
  Finish(Result, Vary(0.55, 0.08));
end;

function TTypewriterSynth.CarriageReturn(ATravel: Single): TSoundSamples;
var
  SlideStart, SlideMs, T, Pos, Speed, Slam: Single;
  I, Start, Count: Integer;
  High1, Low1: TBiquad;
  Env, X: Single;
begin
  if ATravel < 0.05 then
    ATravel := 0.05;
  if ATravel > 1 then
    ATravel := 1;
  SlideMs := 90 + 330 * ATravel;
  Result := NewBuffer(140 + SlideMs + 380);
  // The hand takes the lever
  AddNoise(Result, 0, 2, 0.3, 500, 6000, 0.3);
  // The line feed: the platen turns one line on, the ratchet clicks over its teeth
  AddClick(Result, Vary(22, 0.1), 0.55, 1.0);
  AddClick(Result, Vary(42, 0.1), 0.5, 0.95);
  AddClick(Result, Vary(60, 0.1), 0.42, 1.05);
  // The carriage slides back: its rack runs over the escapement, a fast zip of ticks
  SlideStart := 80;
  T := 0;
  while T < SlideMs do
  begin
    Pos := T / SlideMs;
    // Faster in the middle of the throw, slower at its start and end
    Speed := Sin(Pos * 3.14159265);
    AddClick(Result, SlideStart + T, Vary(0.1 + 0.14 * Speed, 0.35), Vary(1.0, 0.1));
    T := T + Vary(9 - 6 * Speed, 0.25);
  end;
  // Under the ticks, the rush of the carriage on its rails
  Start := Samples(SlideStart);
  Count := Samples(SlideMs);
  High1.HighPass(FRate, 900, 0.707);
  Low1.LowPass(FRate, 9000, 0.707);
  for I := 0 to Count - 1 do
  begin
    if Start + I > High(Result) then
      Break;
    Pos := I / Count;
    Env := 0.07 * Sin(Pos * 3.14159265);
    X := Low1.Step(High1.Step(Rnd * 2 - 1));
    Result[Start + I] := Result[Start + I] + Env * X * 2;
  end;
  // The carriage hits the margin stop: the loudest crack of the machine, and
  // the whole frame rattling after it
  Slam := SlideStart + SlideMs;
  AddNoise(Result, Slam, 1.6, 1.0, 1200, 16000, 0.05);
  AddNoise(Result, Slam, 4, 0.5, 300, 3000, 0.05);
  AddNoise(Result, Slam + 1, 45, 0.09, 700, 12000, 2);
  AddNoise(Result, Slam, 14, 0.12, 60, 300, 0.8);
  AddResonance(Result, Slam, Vary(2750, 0.04), 30, 0.04);
  AddResonance(Result, Slam, Vary(1180, 0.04), 24, 0.03);
  AddClick(Result, Slam + Vary(55, 0.15), 0.18, 0.9);
  Finish(Result, 0.85);
end;

function TTypewriterSynth.Bell: TSoundSamples;
const
  Ratios: array[0..4] of Single = (1.0, 2.71, 5.15, 8.02, 1.006);
  Amps: array[0..4] of Single = (1.0, 0.42, 0.2, 0.08, 0.7);
  Decays: array[0..4] of Single = (620, 300, 140, 60, 560);
var
  Base: Single;
  I: Integer;
begin
  Result := NewBuffer(1900);
  Base := Vary(2280, 0.015);
  // The clapper on the bell, then its partials ringing out; the last one, close
  // to the first, makes the slow beat of a real bell
  AddNoise(Result, 0, 0.8, 0.5, 2500, 12000, 0.05);
  for I := 0 to High(Ratios) do
    AddResonance(Result, 0.3, Base * Ratios[I], Decays[I], Amps[I] * 0.5);
  Finish(Result, 0.42);
end;

function TTypewriterSynth.Jam: TSoundSamples;
begin
  Result := NewBuffer(120);
  // The typebars are locked: a dull knock and no crack
  AddNoise(Result, 0, 3, 0.5, 150, 1500, 0.3);
  AddNoise(Result, 0, 1, 0.2, 1200, 6000, 0.1);
  AddNoise(Result, 0, 8, 0.15, 60, 250, 0.5);
  Finish(Result, 0.45);
end;

function TTypewriterSynth.NewSheet: TSoundSamples;
var
  T: Single;
begin
  Result := NewBuffer(1700);
  // The release lever, then the sheet pulled out over the platen
  AddClick(Result, 0, 0.6, 0.8);
  AddNoise(Result, 1, 8, 0.15, 80, 600, 0.5);
  AddRustle(Result, 60, 560, 0.18);
  // The new sheet rolled in with the knob: the ratchet clicks at each step
  T := 760;
  while T < 1500 do
  begin
    AddClick(Result, T, Vary(0.3, 0.25), Vary(1.0, 0.06));
    T := T + Vary(38, 0.2);
  end;
  AddRustle(Result, 760, 760, 0.08);
  AddClick(Result, 1520, 0.4, 0.8);
  Finish(Result, 0.7);
end;

end.
