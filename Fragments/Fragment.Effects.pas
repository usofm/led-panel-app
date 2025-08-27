unit Fragment.Effects;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.CollectionView, FGX.StaticLabel, FGX.Image, LEDPanel.API, FGX.Button.Types, FGX.ScrollBox, FGX.Button,
  System.Generics.Collections, FGX.CardPanel, FGX.Canvas.Types, FGX.Canvas,
  System.UITypes, M3.Chips, Arch.Navigation;

type
  TFragmentEffects = class(TfgFrame)
    cvEffects: TfgCollectionView;
    cvEffects_Styles: TfgCollectionViewStyles;
    cvEffects_Style1: TfgCollectionViewStyle;
    lHeader: TfgLayout;
    fgImage1: TfgImage;
    FrameCategories: TFrameChips;
    fgLabel1: TfgLabel;
    procedure cvEffectsBindItem(Sender: TObject; const AIndex: Integer; const AStyle: string; const AItem: TfgItemWrapper);
    function cvEffectsGetItemCount(Sender: TObject): Integer;
    procedure cvEffectsTapItem(Sender: TObject; const AIndex: Integer);
    procedure cvEffects_Style1Resized(Sender: TObject; const ASize: TSizeF);
    procedure cvEffectsGetItemId(Sender: TObject; const AIndex: Integer; var AId: Int64);
    procedure cvEffectsResized(Sender: TObject; const ASize: TSizeF);
  private
    FAllEffects: TList<TLEDEffect>;
    FGrouppedEffects: TObjectDictionary<string, TList<TLEDEffect>>;
    [Weak] FFilteredEffects: TList<TLEDEffect>;
    procedure UpdateItemAspectRatio(const AItem: TfgItemWrapper);
    procedure ApplyFilter(const ACategory: string = '');

    procedure GenerateGridMask(const ASize: TSizeF);
    { Category Buttons }
    procedure CategoryChanged(Sender: TObject; const AButtonIndex: Integer);
  public
    FLED: TLEDCore;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

var
  FragmentEffects: TFragmentEffects;

implementation

uses
  System.SysUtils, Assets.Consts, FGX.Asserts, FGX.Button.Appearance, FGX.Assets, FGX.Assets.Helpers, FGX.Screen,
  Fragment.Effect;

{$R *.xfm}

procedure TFragmentEffects.ApplyFilter(const ACategory: string);
var
  Effects: TList<TLEDEffect>;
begin
  if FGrouppedEffects.TryGetValue(ACategory, Effects) then
    FFilteredEffects := Effects
  else
    FFilteredEffects := FAllEffects;
  cvEffects.ReloadItems;
end;

procedure TFragmentEffects.CategoryChanged(Sender: TObject; const AButtonIndex: Integer);
var
  CategoryIndex: Integer;
begin
  CategoryIndex := AButtonIndex - 1; // 0 - All

  if CategoryIndex = -1 then
    ApplyFilter('')
  else
    ApplyFilter(FGrouppedEffects.Keys.ToArray[CategoryIndex]);
end;

constructor TFragmentEffects.Create(AOwner: TComponent);
var
  Effect: TLEDEffect;
  List: TList<TLEDEffect>;
begin
  inherited;
  FAllEffects := TList<TLEDEffect>.Create;
  FFilteredEffects := FAllEffects;
  FGrouppedEffects := TObjectDictionary<string, TList<TLEDEffect>>.Create([doOwnsValues]);
  for var I := Low(Effects) to High(Effects) do
  begin
    Effect := Effects[I];
    FAllEffects.Add(Effect);
    if Effect.Category.IsEmpty then
      Continue;

    if not FGrouppedEffects.TryGetValue(Effect.Category, List) then
    begin
      List := TList<TLEDEffect>.Create;
      FGrouppedEffects.Add(Effect.Category, List);
    end;
    List.Add(Effect);
  end;

  { Кнопки категорий }
  FrameCategories.OnActiveButtonChanged := CategoryChanged;
  FrameCategories.Add('Any');
  for var Category in FGrouppedEffects.Keys do
    FrameCategories.Add(Category, 'Effects\Categories\' + Category);

  { Маска для сетки превью }
  GenerateGridMask(TSize.Create(256, 256));
  FrameCategories.ActiveButtonIndex := 0;
end;

procedure TFragmentEffects.cvEffectsBindItem(Sender: TObject; const AIndex: Integer; const AStyle: string;
  const AItem: TfgItemWrapper);
var
  Effect: TLEDEffect;
  PreviewImage: TfgImage;
  PreviewTitle: TfgLabel;
begin
  Effect := FFilteredEffects[AIndex];

  PreviewImage := AItem.GetControlByLookupName<TfgImage>('preview');
  PreviewImage.ImageName := 'Effects\' + Effect.Id.ToString;

  PreviewTitle := AItem.GetControlByLookupName<TfgLabel>('title');
  PreviewTitle.Text := Effect.Title;

  UpdateItemAspectRatio(AItem);
end;

function TFragmentEffects.cvEffectsGetItemCount(Sender: TObject): Integer;
begin
  Result := FFilteredEffects.Count;
end;

procedure TFragmentEffects.cvEffectsGetItemId(Sender: TObject; const AIndex: Integer; var AId: Int64);
begin
  AId := FFilteredEffects[AIndex].Id;
end;

procedure TFragmentEffects.cvEffectsResized(Sender: TObject; const ASize: TSizeF);
begin
  GenerateGridMask(TSizeF.Create(ASize.Width / 3 - 4, ASize.Width / 3 - 4));
end;

procedure TFragmentEffects.cvEffectsTapItem(Sender: TObject; const AIndex: Integer);
var
  EffectId: Integer;
begin
  EffectId := FFilteredEffects[AIndex].Id;
  TNavigation.Instance.NavigationController(Self).Navigate(Self, TFragmentEffect, ['effect_index', EffectId]);
end;

procedure TFragmentEffects.cvEffects_Style1Resized(Sender: TObject; const ASize: TSizeF);
var
  Item: TfgItemWrapper;
begin
  if cvEffects.FindItemWrapperByObject(Sender, Item) then
    UpdateItemAspectRatio(Item);
end;

destructor TFragmentEffects.Destroy;
begin
  FreeAndNil(FGrouppedEffects);
  FreeAndNil(FAllEffects);
  inherited;
end;

procedure TFragmentEffects.GenerateGridMask(const ASize: TSizeF);
var
  LSize: TSize;
  Mask: TfgBitmap;
  CellSize: Single;
  Cell: TRectF;
begin
  LSize := ASize.Truncate;
  LSize.Width := Round(LSize.Width * TfgScreenManager.Main.Scale);
  LSize.Height := Round(LSize.Height * TfgScreenManager.Main.Scale);
  CellSize := LSize.Width / 16;
  Mask := TfgBitmap.Create(LSize);
  Mask.Canvas.BeginPaint;
  try
    Mask.Canvas.Stroke.Thickness := TfgScreenManager.Main.Scale;
    Mask.Canvas.Fill.Color := TAlphaColorRec.White;//;TAlphaColor($FF0E0E0E);
    for var X := 0 to 15 do
      for var Y := 0 to 15 do
      begin
        Cell := TRectF.Create(TPointF.Create(X * CellSize, Y * CellSize), CellSize - 1, CellSize - 1);
        Mask.Canvas.FillRect(Cell);
      end;
  finally
    Mask.Canvas.EndPaint;
  end;
  Mask.Scale := TfgScreenManager.Main.Scale;
  TfgAssetsManager.Current.AddBitmap('Mask', Mask);
end;

procedure TFragmentEffects.UpdateItemAspectRatio(const AItem: TfgItemWrapper);
var
  ContentWidth: Single;
begin
  ContentWidth := AItem.Item.Width - AItem.Item.Padding.Left - AItem.Item.Padding.Right;
  AItem.Item.Size.Height := ContentWidth + AItem.Item.Padding.Top + AItem.Item.Padding.Bottom + fgLabel1.Height + fgLabel1.Margins.Top + fgLabel1.Margins.Bottom;
end;

end.
