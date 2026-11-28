unit Typewriter.Lamp;

{
  The light of the carriage lamp, painted once into a bitmap: a beam that
  is brightest at the lamp, fades with the distance and has soft edges on
  both sides, as a real beam on paper. XAML shapes with gradients give hard
  edges and steps, a few lines of maths do not.
}

interface

uses
  RADWinUI.Framework,
  RADWinUI.Xaml;

const
  BeamWidth = 380;      // pixels of the bitmap; the Image shows it at twice that size
  BeamHeight = 290;

/// <summary>A new bitmap with the beam, its lamp at the middle of the bottom edge.</summary>
function MakeBeamBitmap(AOwner: TWinUIObject): TWinUIWriteableBitmap;

implementation

uses
  Winapi.Windows,
  System.Math,
  RADWinUI.Abi;

type
  // Windows.Storage.Streams.IBufferByteAccess: the bytes of a WinRT buffer
  IBufferByteAccess = interface(IUnknown)
    ['{905A0FEF-BC53-11DF-8C49-001E4FC686DA}']
    function Buffer(out AValue: PByte): HRESULT; stdcall;
  end;

function SmoothStep(AFrom, ATo, AX: Double): Double;
var
  T: Double;
begin
  T := EnsureRange((AX - AFrom) / (ATo - AFrom), 0, 1);
  Result := T * T * (3 - 2 * T);
end;

function MakeBeamBitmap(AOwner: TWinUIObject): TWinUIWriteableBitmap;
const
  // Warm white near the lamp, a little deeper further away
  NearR = 255; NearG = 244; NearB = 214;
  FarR = 255; FarG = 232; FarB = 190;
var
  Bitmap: IWriteableBitmap;
  Bytes, P: PByte;
  X, Y: Integer;
  DX, DY, Angle, Dist, Light, Alpha, Mix: Double;
begin
  Bitmap := WriteableBitmap.New(BeamWidth, BeamHeight);
  Result := TWinUIObject.Wrap(AOwner, Bitmap, TWinUIWriteableBitmap) as TWinUIWriteableBitmap;
  if Failed((Bitmap.PixelBuffer as IBufferByteAccess).Buffer(Bytes)) then
    Exit;
  P := Bytes;
  for Y := 0 to BeamHeight - 1 do
    for X := 0 to BeamWidth - 1 do
    begin
      DX := X + 0.5 - BeamWidth / 2;
      DY := BeamHeight - (Y + 0.5);
      Angle := ArcTan2(Abs(DX), DY);
      Dist := Sqrt(DX * DX + DY * DY) / BeamHeight;
      // A broad beam with a brighter core, both with soft sides
      Light := 0.7 * Exp(-Power(Angle / 0.55, 4)) + 0.3 * Exp(-Sqr(Angle / 0.26));
      Light := Light * Exp(-Dist * 1.1) * (1 - SmoothStep(0.6, 1.0, Dist));
      // A fixed dither pattern against visible steps in the gradient
      Alpha := EnsureRange(Light * 1.05 + (((X * 7 + Y * 13) mod 16) / 16 - 0.5) / 255, 0, 1);
      Mix := Min(1, Dist);
      // Premultiplied BGRA, as WriteableBitmap wants it
      P^ := Round(Alpha * (NearB + (FarB - NearB) * Mix));
      Inc(P);
      P^ := Round(Alpha * (NearG + (FarG - NearG) * Mix));
      Inc(P);
      P^ := Round(Alpha * (NearR + (FarR - NearR) * Mix));
      Inc(P);
      P^ := Round(Alpha * 255);
      Inc(P);
    end;
  Result.Invalidate;
end;

end.
