unit Widget.CardQuickSwitch;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Widget,
  FGX.CardPanel, FGX.StaticLabel, FGX.LottieImage, FGX.Switch, FGX.Assets;

type
  TWidgetCardQuickSwitch = class(TFrameWidget)
    swSwitch: TfgSwitch;
    fgLottieImage1: TfgLottieImage;
    lDescription: TfgLabel;
    lTitle: TfgLabel;
    procedure swSwitchChanged(Sender: TObject);
    procedure cpBorderTap(Sender: TObject);
  private
    procedure UpdateAppearance;
  protected
    procedure ValueChanged; virtual;
    procedure ThemeChanged(const AThemeName: TfgThemeName); override;
  public
    { Public declarations }
  end;

var
  WidgetCardQuickSwitch: TWidgetCardQuickSwitch;

implementation

uses
  Assets.Consts;

{$R *.xfm}

{ TWidgetCardQuickSwitch }

procedure TWidgetCardQuickSwitch.cpBorderTap(Sender: TObject);
begin
  inherited;
  swSwitch.IsChecked := not swSwitch.IsChecked;
  UpdateAppearance;
end;

procedure TWidgetCardQuickSwitch.swSwitchChanged(Sender: TObject);
begin
  UpdateAppearance;
  if swSwitch.IsChecked then
    fgLottieImage1.Play
  else
    fgLottieImage1.Stop;

  ValueChanged;
end;

procedure TWidgetCardQuickSwitch.ThemeChanged(const AThemeName: TfgThemeName);
begin
  inherited;
  UpdateAppearance;
end;

procedure TWidgetCardQuickSwitch.UpdateAppearance;
var
  BackgroundName: TfgAssetName;
  FontColor: TfgAssetName;
begin
  if swSwitch.IsChecked then
  begin
    BackgroundName := ThemeName + '\Primary\Container';
    FontColor := ThemeName + '\On Primary\Container';
  end
  else
  begin
    BackgroundName := ThemeName + '\Surface\Container';;
    FontColor := ThemeName + '\On Surface';
  end;
  cpBorder.BackgroundColorName := BackgroundName;
  lTitle.ColorName := FontColor;
  lDescription.ColorName := FontColor;
end;

procedure TWidgetCardQuickSwitch.ValueChanged;
begin
end;

end.
