unit Fragment.Effect;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.Button.Types, FGX.Button, FGX.StaticLabel, FGX.VirtualPagerLayout, LEDPanel.API, Arch.Navigation, FGX.Image;

type
  TFragmentEffect = class(TfgFrame)
    vplEffectsPreview: TfgVirtualPagerLayout;
    lEffectName: TfgLabel;
    lFooter: TfgLayout;
    btnFavourites: TfgButton;
    btnSettings: TfgButton;
    btnApply: TfgButton;
    procedure vplEffectsPreviewGetPageCount(Sender: TObject; var ACount: Integer);
    procedure vplEffectsPreviewLoadPage(Sender: TObject; const AItemIndex: Integer; var APage: TfgControl);
    procedure vplEffectsPreviewUnloadPage(Sender: TObject; const AItemIndex: Integer; const APage: TfgControl);
    procedure btnSettingsTap(Sender: TObject);
    procedure vplEffectsPreviewChanged(Sender: TObject);
    procedure btnApplyTap(Sender: TObject);
  private
    FLED: TLEDCore;
    FEffectIndex: Integer;
    procedure SetEffectIndex(const Value: Integer);
  public
    constructor Create(AOwner: TComponent); override;

    [Input('effect_index')]
    property EffectIndex: Integer write SetEffectIndex;
  end;

var
  FragmentEffect: TFragmentEffect;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.ClassStorage, Dialog.Effect.Settings, FGX.Animation.Templates, FGX.Animation.Helpers;

procedure TFragmentEffect.btnApplyTap(Sender: TObject);
begin
  FLED.SetEffect(Effects[FEffectIndex].Id);
//  FLED.SetBrightness(255);
end;

procedure TFragmentEffect.btnSettingsTap(Sender: TObject);
begin
  TNavigation.Instance.NavigationController(Self).Navigate(TDialogEffectSettings, ['effect_index', FEffectIndex]);
end;

constructor TFragmentEffect.Create(AOwner: TComponent);
begin
  inherited;
  FLED := TLEDCore.Instance;
end;

procedure TFragmentEffect.vplEffectsPreviewChanged(Sender: TObject);
begin
  FEffectIndex := vplEffectsPreview.PageIndex;
  lEffectName.Text := Effects[FEffectIndex].Title;
end;

procedure TFragmentEffect.vplEffectsPreviewGetPageCount(Sender: TObject; var ACount: Integer);
begin
  ACount := Length(Effects);
end;

procedure TFragmentEffect.vplEffectsPreviewLoadPage(Sender: TObject; const AItemIndex: Integer; var APage: TfgControl);
var
  ImagePreview: TfgImage;
  Effect: TLEDEffect;
  PageContainer: TfgLayout;
begin
  Effect := Effects[AItemIndex];
  PageContainer := TfgLayout.Create(nil);
  PageContainer.Padding.SetValues(16, 0, 16, 0, 0, 0);

  ImagePreview := TfgImage.Create(nil);
  ImagePreview.ImageMode := TfgImageMode.AspectFit;
  ImagePreview.ImageName := 'Effects\' + Effect.Id.ToString;
  ImagePreview.MaskMode := TfgImageMode.AspectFit;
  ImagePreview.MaskImageName := 'Mask';
  ImagePreview.PositionMode := TfgPositionMode.Relative;
  ImagePreview.Alignment.FlexGrow := 1;
  PageContainer.AddControl(ImagePreview);
  APage := PageContainer;
end;

procedure TFragmentEffect.vplEffectsPreviewUnloadPage(Sender: TObject; const AItemIndex: Integer; const APage: TfgControl);
begin
  FreeAndNil(APage);
end;

procedure TFragmentEffect.SetEffectIndex(const Value: Integer);
begin
  FEffectIndex := Value;
  lEffectName.Text := Effects[FEffectIndex].Title;
  vplEffectsPreview.PageIndex := FEffectIndex;
end;

initialization
  TfgClassStorage.RegisterClass(TFragmentEffect);
end.
