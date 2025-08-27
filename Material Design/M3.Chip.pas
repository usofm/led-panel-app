unit M3.Chip;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.Button.Types, FGX.Button, FGX.Assets;

type
  TFrameChip = class(TfgFrame)
    btnChip: TfgButton;
    procedure btnChipTap(Sender: TObject);
  private
    FIsActive: Boolean;
    procedure UpdateAppearance;
    function GetText: string;
    procedure SetText(const Value: string);
    procedure SetIsActive(const Value: Boolean);
    procedure AdjustSize;
   protected
     procedure ThemeChanged(const AThemeName: TfgThemeName); override;
   public
    property Text: string read GetText write SetText;
    property IsActive: Boolean read FIsActive write SetIsActive;
  end;

var
  FrameChip: TFrameChip;

implementation

{$R *.xfm}

uses
  FGX.Button.Appearance, Assets.Consts, FGX.Canvas.Types, System.SysUtils;

{ TFrameChip }

procedure TFrameChip.AdjustSize;
var
  BtnSize: TSizeF;
begin
  BtnSize := btnChip.MeasureSize(TfgMeasuringSpecification.Unspecified, 0, TfgMeasuringSpecification.Fixed, btnChip.Height);
  Width := BtnSize.Width;
end;

procedure TFrameChip.btnChipTap(Sender: TObject);
var
  Ignore: TfgTouch;
begin
  DoTap(Ignore);
end;

function TFrameChip.GetText: string;
begin
  Result := btnChip.Text;
end;

procedure TFrameChip.SetIsActive(const Value: Boolean);
begin
  if FIsActive <> Value then
  begin
    FIsActive := Value;
    UpdateAppearance;
  end;
end;

procedure TFrameChip.SetText(const Value: string);
begin
  btnChip.Text := Value;
  AdjustSize;
end;

procedure TFrameChip.ThemeChanged(const AThemeName: TfgThemeName);
begin
  inherited;
  UpdateAppearance;
end;

procedure TFrameChip.UpdateAppearance;
var
  Outlined: TfgButtonAppearanceOutlined;
  Contained: TfgButtonAppearanceContained;
  ThemeSupport: IFGXThemeSupported;
begin
  if FIsActive then
  begin
    btnChip.Kind := TfgButtonKind.Contained;
    Contained := TfgButtonAppearanceContained(btnChip.Appearance);
    Contained.Border.CornerRadius := 8;
    Contained.Background.FillColorName := ThemeName + '\Secondary Container'; //R.Color.THEME_LIGHT_SECONDARY_CONTAINER;
    Contained.Icon.ColorName := ThemeName + '\On Secondary Container'; // R.Color.THEME_LIGHT_ON_SECONDARY_CONTAINER;
    Contained.Icon.Size.SetSizeF(18, 18);
    Contained.Text.FontColorName := ThemeName + '\On Secondary Container'; //R.Color.THEME_LIGHT_ON_SECONDARY_CONTAINER;
    Contained.Text.Font.Size := 14;
    Contained.Text.Font.Family := 'Roboto Medium';
    Contained.Text.Font.Default := [TfgFont.TfgFontParameter.Style];
//    Contained.ContentPadding.SetValues(16, 0, 16, 0, 0, 0);
  end
  else
  begin
    btnChip.Kind := TfgButtonKind.Outlined;
    Outlined := TfgButtonAppearanceOutlined(btnChip.Appearance);
    Outlined.Border.ColorName := ThemeName + '\Outline'; //R.Color.THEME_LIGHT_OUTLINE;
    Outlined.Border.CornerRadius := 8;
    Outlined.Icon.ColorName := ThemeName + '\Surface\Tint'; //R.Color.THEME_LIGHT_SURFACE_TINT;
    Outlined.Icon.Size.SetSizeF(18, 18);
    Outlined.Text.FontColorName := ThemeName + '\On Surface'; //R.Color.THEME_LIGHT_ON_SURFACE;
    Outlined.Text.Font.Size := 14;
    Outlined.Text.Font.Family := 'Roboto Medium';
    Outlined.Text.Font.Default := [TfgFont.TfgFontParameter.Style];
//    Outlined.ContentPadding.SetValues(16, 0, 16, 0, 0, 0);
  end;
  AdjustSize;
end;

end.
