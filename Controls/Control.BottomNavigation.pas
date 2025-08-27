unit Control.BottomNavigation;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.CardPanel, FGX.GraphicControl, FGX.Shape, FGX.Rectangle, FGX.Button.Types, FGX.Button,
  M3.NavigationBar.Button, M3.NavigationBar;

type
  TFrameBottomNavigation = class(TFrameNavigationBar)
    btnHome: TFrameNavigationBarButton;
    btnEffects: TFrameNavigationBarButton;
    btnGames: TFrameNavigationBarButton;
    btnPaint: TFrameNavigationBarButton;
    btnSettings: TFrameNavigationBarButton;
  end;

var
  FrameBottomNavigation: TFrameBottomNavigation;

implementation

uses
  FGX.Asserts;

{$R *.xfm}

end.
