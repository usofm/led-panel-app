unit Widget.GamePreview;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Widget,
  FGX.LottieImage, FGX.CardPanel, FGX.Image;

type
  TWidgetGamePreview = class(TFrameWidget)
    fgLottieImage1: TfgLottieImage;
    fgImage1: TfgImage;
  private
    { Private declarations }
  protected
    procedure DoTap(const ATouch: TfgTouch); override;
  public
    { Public declarations }
  end;

var
  WidgetGamePreview: TWidgetGamePreview;

implementation

uses
  LEDPanel.API;

{$R *.xfm}

procedure TWidgetGamePreview.DoTap(const ATouch: TfgTouch);
var
  Game: TLEDGame;
begin
  inherited;
  Game := TLEDGame(Tag);
  LED.SelectGame(Game);
end;

end.
