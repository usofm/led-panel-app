unit Widget.Card;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Frame.Widget,
  FGX.CardPanel, FGX.StaticLabel;

type
  TWidgetCardWithTitle = class(TFrameWidget)
    lTitle: TfgLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  WidgetCardWithTitle: TWidgetCardWithTitle;

implementation

{$R *.xfm}

end.
