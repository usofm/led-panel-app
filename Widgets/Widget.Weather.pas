unit Widget.Weather;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Widget.CardQuickSwitch,
  FGX.StaticLabel, FGX.LottieImage, FGX.Switch, FGX.CardPanel;

type
  TWidgetWeather = class(TWidgetCardQuickSwitch)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  WidgetWeather: TWidgetWeather;

implementation

{$R *.xfm}

uses
  FGX.ClassStorage;

initialization
  TfgClassStorage.RegisterClass(TWidgetWeather);
end.
