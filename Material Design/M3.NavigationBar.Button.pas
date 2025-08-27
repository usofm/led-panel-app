unit M3.NavigationBar.Button;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.StaticLabel, FGX.Image, FGX.GraphicControl, FGX.Shape, FGX.Rectangle;

type
  TFrameNavigationBarButton = class(TfgFrame)
    imgIcon: TfgImage;
    lLabel: TfgLabel;
    rActiveIndicator: TfgRectangle;
  private
    FIsActive: Boolean;
    procedure SetIsActive(const Value: Boolean);
    procedure UpdateAppearance;
  protected
    procedure DoTap(const ATouch: TfgTouch); override;
  public
    constructor Create(AOwner: TComponent); override;
    property IsActive: Boolean read FIsActive write SetIsActive;
  end;

var
  FrameNavigationBarButton: TFrameNavigationBarButton;

implementation

{$R *.xfm}

uses
  FGX.Animation.Templates, System.UITypes, Assets.Consts, FGX.Assets,
  System.SysUtils;

{ TFrameNavigationBarButton }

constructor TFrameNavigationBarButton.Create(AOwner: TComponent);
begin
  inherited;
  FIsActive := False;
end;

procedure TFrameNavigationBarButton.DoTap(const ATouch: TfgTouch);
begin
  inherited;
  IsActive := True;
end;

procedure TFrameNavigationBarButton.SetIsActive(const Value: Boolean);
begin
  if FIsActive <> Value then
  begin
    FIsActive := Value;
    UpdateAppearance;
  end;
end;

procedure TFrameNavigationBarButton.UpdateAppearance;
var
  LFamilyName: string;
  LColorName: TfgAssetName;
begin
  if IsActive then
    LFamilyName := 'Roboto Medium'
  else
    LFamilyName := 'Roboto';
  lLabel.Font.Family := LFamilyName;

  if IsActive then
    LColorName := ThemeName + '\On Surface' // R.Color.THEME_LIGHT_ON_SURFACE
  else
    LColorName := ThemeName + '\On Surface\Variant'; //R.Color.THEME_LIGHT_ON_SURFACE_VARIANT;
  lLabel.ColorName := LColorName;
  imgIcon.TintColorName := LColorName;

  rActiveIndicator.Visible := True;
  if IsActive then
    rActiveIndicator.FadeIn
  else
    rActiveIndicator.FadeOut;
end;

end.
