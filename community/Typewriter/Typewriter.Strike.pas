unit Typewriter.Strike;

{
  The quick jump of the typebar guide when a letter hits the paper. A key
  strike is far shorter than the pulse RADWinUI.Motion offers, so this unit
  runs its own small key frame animation on the element's Composition visual.
}

interface

uses
  RADWinUI.Framework;

/// <summary>Jumps AElement up by AHeight pixels and back, in ADuration milliseconds.</summary>
procedure StrikeJump(AElement: TWinUIObject; AHeight: Single; ADuration: Integer = 110);

implementation

uses
  RADWinUI.Abi,
  RADWinUI.Interop.Core;

procedure StrikeJump(AElement: TWinUIObject; AHeight: Single; ADuration: Integer);
var
  Element: IUIElement;
  Visual: IVisual;
  Animation: IScalarKeyFrameAnimation;
  Span: TimeSpan;
begin
  Element := TWinUIObject.IntfOf(AElement, IUIElement) as IUIElement;
  ElementCompositionPreview.SetIsTranslationEnabled(Element, True);
  Visual := ElementCompositionPreview.GetElementVisual(Element);
  Animation := (Visual as ICompositionObject).Compositor.CreateScalarKeyFrameAnimation;
  Animation.InsertKeyFrame(0, 0);
  Animation.InsertKeyFrame(0.3, -AHeight);
  Animation.InsertKeyFrame(1, 0);
  Span.Duration := Int64(ADuration) * 10000;
  (Animation as IKeyFrameAnimation).Duration := Span;
  (Visual as ICompositionObject).StartAnimation(WinStr('Translation.Y'), Animation as ICompositionAnimation);
end;

end.
