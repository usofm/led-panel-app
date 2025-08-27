unit Control.Toolbar.Painter;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.CardPanel, FGX.Button.Types, FGX.Button, FGX.Spacer;

type
  TFramePainterToolbar = class(TfgFrame)
    cpBorder: TfgCardPanel;
    btnPencil: TfgButton;
    fgSpacer1: TfgSpacer;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FramePainterToolbar: TFramePainterToolbar;

implementation

{$R *.xfm}

end.
