unit Widget.Effects;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.StaticLabel, FGX.Image, FGX.CardPanel, FGX.CollectionView, System.Generics.Collections, LEDPanel.API,
  FGX.Button.Types, FGX.Button;

type
  TWidgetEffects = class(TfgFrame)
    lTitle: TfgLabel;
    cvRandomEffects: TfgCollectionView;
    cvRandomEffects_Styles: TfgCollectionViewStyles;
    cvRandomEffects_Style1: TfgCollectionViewStyle;
    cpBorder: TfgCardPanel;
    imgPreview: TfgImage;
    btnViewAll: TfgButton;
    function cvRandomEffectsGetItemCount(Sender: TObject): Integer;
    procedure cvRandomEffectsBindItem(Sender: TObject; const AIndex: Integer; const AStyle: string;
      const AItem: TfgItemWrapper);
  private
    FEffects: TList<TLEDEffect>;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    function GetEffect(const AIndex: Integer): TLEDEffect;
  end;

var
  WidgetEffects: TWidgetEffects;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.ClassStorage;

{ TFrameEffects }

constructor TWidgetEffects.Create(AOwner: TComponent);
begin
  inherited;
  FEffects := TList<TLEDEffect>.Create;
  FEffects.Add(Effects[14]);  // Plasma
  FEffects.Add(Effects[7]);   // Matrix
  FEffects.Add(Effects[19]);  // Ocean
  FEffects.Add(Effects[38]);  // Images
  FEffects.Add(Effects[42]);  // Rubik
  FEffects.Add(Effects[15]);  // Rainbow Noise
end;

procedure TWidgetEffects.cvRandomEffectsBindItem(Sender: TObject; const AIndex: Integer; const AStyle: string;
  const AItem: TfgItemWrapper);
var
  Effect: TLEDEffect;
  PreviewImage: TfgImage;
begin
  Effect := FEffects[AIndex];
  PreviewImage := AItem.GetControlByLookupName<TfgImage>('preview');
  PreviewImage.ImageName := 'Effects\' + Effect.Id.ToString;
end;

function TWidgetEffects.cvRandomEffectsGetItemCount(Sender: TObject): Integer;
begin
  Result := FEffects.Count;
end;

destructor TWidgetEffects.Destroy;
begin
  FreeAndNil(FEffects);
  inherited;
end;

function TWidgetEffects.GetEffect(const AIndex: Integer): TLEDEffect;
begin
  Result := FEffects[AIndex];
end;

initialization
  TfgClassStorage.RegisterClass(TWidgetEffects);
end.
