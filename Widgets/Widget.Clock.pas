unit Widget.Clock;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Widget,
  FGX.CardPanel, Widget.CardQuickSwitch, FGX.StaticLabel, FGX.LottieImage, FGX.Switch;

type
  TWidgetQuickClock = class(TWidgetCardQuickSwitch)
  protected
    procedure ValueChanged; override;
  public
    { Public declarations }
  end;

var
  WidgetQuickClock: TWidgetQuickClock;

implementation

{$R *.xfm}

uses LEDPanel.API, System.SysUtils;

{ TWidgetQuickClock }

procedure TWidgetQuickClock.ValueChanged;
begin
  inherited;
  LED.SetDateTime(Now);
  LED.SetClockOverEffect(swSwitch.IsChecked);
end;

end.
