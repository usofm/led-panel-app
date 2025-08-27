unit Control.TrackBar.Brightness;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, M3.Trackbar,
  FGX.Image, FGX.GraphicControl, FGX.Shape, FGX.Rectangle;

type
  TFrameBrigthnessTrackbar = class(TFrameTrackBar)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrameBrigthnessTrackbar: TFrameBrigthnessTrackbar;

implementation

{$R *.xfm}

end.
