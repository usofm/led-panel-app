unit Control.ColorPanel.Painter;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  System.Generics.Collections, FGX.Rectangle, FGX.CardPanel, FGX.CollectionView, FGX.GraphicControl, FGX.Shape,
  System.UITypes, FGX.Button.Types, FGX.Button;

const
  DefaultColors: array [0..21] of TColor = ($FFFFFF, $000000, $f44336, $e91e63, $9c27b0, $673ab7, $3f51b5, $2196f3, $03a9f4, $00bcd4,
                                            $009688, $4caf50, $8bc34a, $cddc39, $ffeb3b, $ffc107, $ff9800, $ff5722,
                                            $795548, $9e9e9e, $607d8b, $60638b);

type
  TColorSelectedEvent = procedure (ASender: TObject; const AColor: TAlphaColor) of object;

  TFrameColorPanel = class(TfgFrame)
    cvColors: TfgCollectionView;
    cvColors_Styles: TfgCollectionViewStyles;
    cvColors_Style1: TfgCollectionViewStyle;
    fgCardPanel1: TfgCardPanel;
    fgRectangle1: TfgRectangle;
    function cvColorsGetItemCount(Sender: TObject): Integer;
    procedure cvColorsBindItem(Sender: TObject; const AIndex: Integer; const AStyle: string;
      const AItem: TfgItemWrapper);
    procedure cvColorsSelectionChanged(Sender: TObject; const ASelectedItems: TfgCollectionViewItemsArray);
  private
    FColorItems: TList<TfgRectangle>;
    FSelectedColor: TAlphaColor;
    FOnColorSelected: TColorSelectedEvent;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    property SelectedColor: TAlphaColor read FSelectedColor;
    property OnColorSelected: TColorSelectedEvent read FOnColorSelected write FOnColorSelected;
  end;

var
  FrameColorPanel: TFrameColorPanel;

implementation

uses
  System.SysUtils, FGX.Canvas.Types;

{$R *.xfm}

{ TFrameColorPanel }

constructor TFrameColorPanel.Create(AOwner: TComponent);
begin
  inherited;
  FSelectedColor := TAlphaColor(TAlphaColorRec.Alpha or Cardinal(DefaultColors[0]));
  cvColors.SelectionController.SelectByIndex(0);
end;

procedure TFrameColorPanel.cvColorsBindItem(Sender: TObject; const AIndex: Integer; const AStyle: string;
  const AItem: TfgItemWrapper);
var
  PreviewRectangle: TfgRectangle;
  Color: TAlphaColor;
begin
  Color := TAlphaColor(TAlphaColorRec.Alpha or Cardinal(DefaultColors[AIndex]));

  PreviewRectangle := AItem.GetControlByLookupName<TfgRectangle>('color');
  PreviewRectangle.Fill.Color := Color;
  if Color = TAlphaColorRec.White then
    PreviewRectangle.Stroke.Kind :=  TfgBrushKind.Solid
  else
    PreviewRectangle.Stroke.Kind :=  TfgBrushKind.None;
end;

function TFrameColorPanel.cvColorsGetItemCount(Sender: TObject): Integer;
begin
  Result := Length(DefaultColors);
end;

procedure TFrameColorPanel.cvColorsSelectionChanged(Sender: TObject; const ASelectedItems: TfgCollectionViewItemsArray);
begin
  if Assigned(FOnColorSelected) then
  begin
    FSelectedColor := TAlphaColor(TAlphaColorRec.Alpha or Cardinal(DefaultColors[ASelectedItems[0]]));
    FOnColorSelected(Self, FSelectedColor);
  end;
end;

destructor TFrameColorPanel.Destroy;
begin
  FreeAndNil(FColorItems);
  inherited;
end;

end.
