unit Typewriter.Audio;

{
  A small low-latency mixer on the Windows waveOut API. Sounds overlap
  freely, as fast typing needs: every Play adds a voice, a background thread
  mixes the voices into a ring of short buffers. Without an audio device the
  mixer stays silent and Play does nothing.
}

interface

uses
  Winapi.Windows,
  Winapi.MMSystem,
  System.Classes,
  System.SyncObjs,
  Typewriter.Sounds;

type
  TTypewriterMixer = class
  strict private
  type
    TVoice = record
      Data: TSoundSamples;
      Pos: Double;
      Rate: Single;
      Gain: Single;
      Wait: Integer;
    end;
    TMixThread = class(TThread)
    strict private
      FMixer: TTypewriterMixer;
    protected
      procedure Execute; override;
    public
      constructor Create(AMixer: TTypewriterMixer);
    end;
  const
    BufferCount = 4;
    BufferFrames = 384;
    MaxVoices = 32;
  var
    FWave: HWAVEOUT;
    FEvent: THandle;
    FHeaders: array[0..BufferCount - 1] of TWaveHdr;
    FBuffers: array[0..BufferCount - 1] of array[0..BufferFrames - 1] of SmallInt;
    FVoices: array of TVoice;
    FLock: TCriticalSection;
    FThread: TMixThread;
    FSampleRate: Integer;
    FVolume: Single;
    FMuted: Boolean;
    FIdle: Integer;
    procedure FillAndQueue(AIndex: Integer);
    procedure Pump;
  public
    constructor Create(ASampleRate: Integer = 44100);
    destructor Destroy; override;
    /// <summary>
    ///   Plays ASamples at AGain, ARate other than 1 plays it faster (higher)
    ///   or slower (lower), ADelayMs starts it later.
    /// </summary>
    procedure Play(const ASamples: TSoundSamples; AGain: Single = 1; ARate: Single = 1; ADelayMs: Integer = 0);
    /// <summary>Stops every sound that is playing.</summary>
    procedure Silence;
    function Active: Boolean;
    property Volume: Single read FVolume write FVolume;
    property Muted: Boolean read FMuted write FMuted;
    property SampleRate: Integer read FSampleRate;
  end;

implementation

{ TTypewriterMixer.TMixThread }

constructor TTypewriterMixer.TMixThread.Create(AMixer: TTypewriterMixer);
begin
  FMixer := AMixer;
  inherited Create(False);
end;

procedure TTypewriterMixer.TMixThread.Execute;
begin
  Priority := tpTimeCritical;
  while not Terminated do
  begin
    WaitForSingleObject(FMixer.FEvent, 50);
    if not Terminated then
      FMixer.Pump;
  end;
end;

{ TTypewriterMixer }

constructor TTypewriterMixer.Create(ASampleRate: Integer);
var
  Format: TWaveFormatEx;
  I: Integer;
begin
  inherited Create;
  FSampleRate := ASampleRate;
  FVolume := 0.8;
  FLock := TCriticalSection.Create;
  FEvent := CreateEvent(nil, False, False, nil);
  FillChar(Format, SizeOf(Format), 0);
  Format.wFormatTag := WAVE_FORMAT_PCM;
  Format.nChannels := 1;
  Format.nSamplesPerSec := ASampleRate;
  Format.wBitsPerSample := 16;
  Format.nBlockAlign := 2;
  Format.nAvgBytesPerSec := ASampleRate * 2;
  if waveOutOpen(@FWave, WAVE_MAPPER, @Format, FEvent, 0, CALLBACK_EVENT) <> MMSYSERR_NOERROR then
  begin
    FWave := 0;
    Exit;
  end;
  for I := 0 to BufferCount - 1 do
  begin
    FillChar(FHeaders[I], SizeOf(TWaveHdr), 0);
    FHeaders[I].lpData := @FBuffers[I][0];
    FHeaders[I].dwBufferLength := BufferFrames * SizeOf(SmallInt);
    waveOutPrepareHeader(FWave, @FHeaders[I], SizeOf(TWaveHdr));
    FillAndQueue(I);
  end;
  FThread := TMixThread.Create(Self);
end;

destructor TTypewriterMixer.Destroy;
var
  I: Integer;
begin
  if FThread <> nil then
  begin
    FThread.Terminate;
    SetEvent(FEvent);
    FThread.WaitFor;
    FThread.Free;
  end;
  if FWave <> 0 then
  begin
    waveOutReset(FWave);
    for I := 0 to BufferCount - 1 do
      waveOutUnprepareHeader(FWave, @FHeaders[I], SizeOf(TWaveHdr));
    waveOutClose(FWave);
  end;
  CloseHandle(FEvent);
  FLock.Free;
  inherited;
end;

function TTypewriterMixer.Active: Boolean;
begin
  Result := FWave <> 0;
end;

procedure TTypewriterMixer.Play(const ASamples: TSoundSamples; AGain, ARate: Single; ADelayMs: Integer);
var
  Voice: TVoice;
begin
  if (FWave = 0) or FMuted or (Length(ASamples) = 0) then
    Exit;
  Voice.Data := ASamples;
  Voice.Pos := 0;
  Voice.Rate := ARate;
  Voice.Gain := AGain;
  Voice.Wait := ADelayMs * FSampleRate div 1000;
  FLock.Enter;
  try
    // Very fast typing: the oldest sound makes room
    if Length(FVoices) >= MaxVoices then
      Delete(FVoices, 0, 1);
    FVoices := FVoices + [Voice];
  finally
    FLock.Leave;
  end;
  SetEvent(FEvent);
end;

procedure TTypewriterMixer.Silence;
begin
  FLock.Enter;
  try
    FVoices := nil;
  finally
    FLock.Leave;
  end;
end;

procedure TTypewriterMixer.Pump;
var
  I: Integer;
begin
  for I := 0 to BufferCount - 1 do
    if FHeaders[I].dwFlags and WHDR_DONE <> 0 then
    begin
      // After a few quiet moments the stream stops, so an open app does not
      // keep the audio device busy or the PC from sleeping. Play starts it again.
      if Length(FVoices) = 0 then
      begin
        Inc(FIdle);
        if FIdle > BufferCount * 40 then
          Continue;
      end
      else
        FIdle := 0;
      FillAndQueue(I);
    end;
end;

procedure TTypewriterMixer.FillAndQueue(AIndex: Integer);
var
  Mix: array[0..BufferFrames - 1] of Single;
  F, V, Index, Last: Integer;
  Frac, X, Gain: Single;
begin
  FillChar(Mix, SizeOf(Mix), 0);
  FLock.Enter;
  try
    for V := High(FVoices) downto 0 do
    begin
      Last := High(FVoices[V].Data);
      Gain := FVoices[V].Gain;
      for F := 0 to BufferFrames - 1 do
      begin
        if FVoices[V].Wait > 0 then
        begin
          Dec(FVoices[V].Wait);
          Continue;
        end;
        Index := Trunc(FVoices[V].Pos);
        if Index >= Last then
          Break;
        // Linear interpolation, so a voice can play a little higher or lower
        Frac := FVoices[V].Pos - Index;
        X := FVoices[V].Data[Index] + (FVoices[V].Data[Index + 1] - FVoices[V].Data[Index]) * Frac;
        Mix[F] := Mix[F] + X * Gain;
        FVoices[V].Pos := FVoices[V].Pos + FVoices[V].Rate;
      end;
      if Trunc(FVoices[V].Pos) >= Last then
        Delete(FVoices, V, 1);
    end;
  finally
    FLock.Leave;
  end;
  for F := 0 to BufferFrames - 1 do
  begin
    X := Mix[F] * FVolume;
    if X > 1 then
      X := 1
    else if X < -1 then
      X := -1;
    FBuffers[AIndex][F] := Round(X * 32000);
  end;
  waveOutWrite(FWave, @FHeaders[AIndex], SizeOf(TWaveHdr));
end;

end.
