unit Widget.DemoMode;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Widget,
  FGX.StaticLabel, FGX.Switch, FGX.Image, FGX.CardPanel, FGX.LottieImage,
  Widget.CardQuickSwitch;

type
  TWidgetDemo = class(TWidgetCardQuickSwitch)
  protected
    procedure ValueChanged; override;
  public
    { Public declarations }
  end;

var
  WidgetDemo: TWidgetDemo;

implementation

{$R *.xfm}

uses FGX.Assets, Assets.Consts, LEDPanel.API;

{ TWidgetDemo }

procedure TWidgetDemo.ValueChanged;
begin
  inherited;
  if swSwitch.IsChecked then
    LED.SetMode(TLEDMode.Demo)
  else
    LED.SetMode(TLEDMode.Manual);
end;

end.
