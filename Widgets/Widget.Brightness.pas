unit Widget.Brightness;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.GraphicControl, FGX.Shape, FGX.Rectangle, FGX.CardPanel, FGX.Button.Types, FGX.Button, FGX.Image, M3.TrackBar,
  Control.TrackBar.Brightness, LEDPanel.API, Arch.LiveData, Widget;

type
  TWidgetBrightness = class(TFrameWidget, IObserver<Byte>, IObserver<Boolean>)
    btnPower: TfgButton;
    tbBrigthness: TFrameBrigthnessTrackbar;
    procedure btnPowerTap(Sender: TObject);
  private
    { IObserver<Byte> }
    procedure OnChanged(const AValue: Byte); overload;
    { IObserver<Boolean> }
    procedure OnChanged(const AValue: Boolean); overload;
    { Handlers }
    procedure BrightnessChangedHandler(Sender: TObject; const AValue: Single);
  public
    constructor Create(AOwner: TComponent); override;
  end;

var
  WidgetBrightness: TWidgetBrightness;

implementation

uses
  System.Math, FGX.Button.Appearance, Assets.Consts, FGX.Assets,
  System.SysUtils;

{$R *.xfm}

{ TWidgetBrightness }

procedure TWidgetBrightness.BrightnessChangedHandler(Sender: TObject; const AValue: Single);
begin
  LED.SetBrightness(Round(255 * AValue));
end;

procedure TWidgetBrightness.btnPowerTap(Sender: TObject);
begin
  if LED.LivePower.Value then
    LED.TurnOff
  else
    LED.TurnOn;
end;

constructor TWidgetBrightness.Create(AOwner: TComponent);
begin
  inherited;
  tbBrigthness.OnValueChanged := BrightnessChangedHandler;
  LED.LiveBrightness.Observe(Self);
  LED.LivePower.Observe(Self);
end;

procedure TWidgetBrightness.OnChanged(const AValue: Byte);
begin
  tbBrigthness.Value := AValue / 255;
end;

procedure TWidgetBrightness.OnChanged(const AValue: Boolean);
var
  Appearance: TfgButtonAppearanceContained;
  LColorName: TfgAssetName;
begin
  Appearance := TfgButtonAppearanceContained(btnPower.Appearance);
  if AValue then
  begin
    Appearance.Background.FillColorName := ThemeName + '\Primary'; //R.Color.THEME_LIGHT_PRIMARY;
    Appearance.Icon.ColorName := ThemeName + '\On Primary'; //R.Color.THEME_LIGHT_ON_PRIMARY;
  end
  else
  begin
    Appearance.Background.FillColorName := ThemeName + '\On Primary'; //R.Color.THEME_LIGHT_ON_PRIMARY;
    Appearance.Icon.ColorName := ThemeName + '\Primary'; //R.Color.THEME_LIGHT_PRIMARY;
  end;
end;

end.
