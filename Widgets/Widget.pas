unit Widget;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.CardPanel, LEDPanel.API, FGX.Assets;

type
  TFrameWidget = class(TfgFrame)
    cpBorder: TfgCardPanel;
  private
    FLED: TLEDCore;
  public
    constructor Create(AOwner: TComponent); override;
    property LED: TLEDCore read FLED;
  end;

var
  FrameWidget: TFrameWidget;

implementation

uses
  System.SysUtils;

{$R *.xfm}

{ TFrameWidget }

constructor TFrameWidget.Create(AOwner: TComponent);
begin
  inherited;
  FLED := TLEDCore.Instance;
end;

end.
