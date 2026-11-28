unit Typewriter.Snapshot;

{
  Saves a picture of an element as a PNG file: RenderTargetBitmap renders it,
  WIC writes the file. Typewriter.exe -pictures <folder> uses it for the
  screenshots of the README, without a window on the screen.
}

interface

uses
  System.SysUtils,
  RADWinUI.Framework,
  RADWinUI.Xaml;

type
  TSnapshotDone = reference to procedure(const AError: string);

/// <summary>Renders AElement into AFileName and calls ADone, with '' or what went wrong.</summary>
procedure SaveSnapshot(AOwner: TWinUIObject; AElement: TWinUIUIElement; const AFileName: string;
  const ADone: TSnapshotDone);

implementation

uses
  Winapi.Windows,
  Winapi.ActiveX,
  Winapi.Wincodec,
  RADWinUI.Abi;

type
  // Windows.Storage.Streams.IBufferByteAccess: the bytes of a WinRT buffer
  IBufferByteAccess = interface(IUnknown)
    ['{905A0FEF-BC53-11DF-8C49-001E4FC686DA}']
    function Buffer(out AValue: PByte): HRESULT; stdcall;
  end;

procedure Check(AResult: HRESULT);
begin
  if Failed(AResult) then
    raise EOSError.CreateFmt('Saving the picture failed (%.8x)', [AResult]);
end;

procedure SavePixelsPng(APixels: PByte; AWidth, AHeight: Integer; const AFileName: string);
var
  Factory: IWICImagingFactory;
  Bitmap: IWICBitmap;
  Stream: IWICStream;
  Encoder: IWICBitmapEncoder;
  Frame: IWICBitmapFrameEncode;
  Options: IPropertyBag2;
  Format: WICPixelFormatGUID;
begin
  Check(CoCreateInstance(CLSID_WICImagingFactory, nil, CLSCTX_INPROC_SERVER, IWICImagingFactory, Factory));
  Check(Factory.CreateBitmapFromMemory(AWidth, AHeight, GUID_WICPixelFormat32bppPBGRA, AWidth * 4,
    AWidth * AHeight * 4, APixels, Bitmap));
  Check(Factory.CreateStream(Stream));
  Check(Stream.InitializeFromFilename(PChar(AFileName), GENERIC_WRITE));
  Check(Factory.CreateEncoder(GUID_ContainerFormatPng, GUID_NULL, Encoder));
  Check(Encoder.Initialize(Stream, WICBitmapEncoderNoCache));
  Options := nil;
  Check(Encoder.CreateNewFrame(Frame, Options));
  Check(Frame.Initialize(nil));
  Check(Frame.SetSize(AWidth, AHeight));
  // The encoder picks the closest format it supports and converts in WriteSource
  Format := GUID_WICPixelFormat32bppBGRA;
  Check(Frame.SetPixelFormat(Format));
  Check(Frame.WriteSource(Bitmap, nil));
  Check(Frame.Commit);
  Check(Encoder.Commit);
end;

procedure SaveSnapshot(AOwner: TWinUIObject; AElement: TWinUIUIElement; const AFileName: string;
  const ADone: TSnapshotDone);
var
  Target: TWinUIRenderTargetBitmap;
begin
  Target := TWinUIRenderTargetBitmap.Create(AOwner);
  Target.RenderAsync(AElement).Completed := TAsyncActionCompletedHandler.Create(
    procedure(AAction: IAsyncAction; AStatus: AsyncStatus)
    var
      Width, Height: Integer;
    begin
      if AStatus <> AsyncStatus.Completed then
      begin
        ADone('The element did not render');
        Exit;
      end;
      Width := Target.PixelWidth;
      Height := Target.PixelHeight;
      Target.GetPixelsAsync.Completed := TAsyncOperationCompletedHandler_IBuffer.Create(
        procedure(AOperation: IAsyncOperation_IBuffer; AStatus: AsyncStatus)
        var
          Bytes: PByte;
        begin
          try
            if (AStatus = AsyncStatus.Completed) and
              Succeeded((AOperation.GetResults as IBufferByteAccess).Buffer(Bytes)) then
            begin
              SavePixelsPng(Bytes, Width, Height, AFileName);
              ADone('');
            end
            else
              ADone('The pixels could not be read');
          except
            on E: Exception do
              ADone(E.Message);
          end;
        end);
    end);
end;

end.
