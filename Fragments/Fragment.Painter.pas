unit Fragment.Painter;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, FGX.NavigationBar.Types, FGX.NavigationBar, FGX.Canvas, FGX.Canvas.Types, FGX.Frames,
  FGX.GraphicControl, FGX.PaintBox, System.UITypes, LEDPanel.API, FGX.Button.Types, FGX.Button, FGX.CardPanel, M3.Chip,
  Control.Toolbar.Painter, Control.ColorPanel.Painter;

const
  CellPadding = 2;

type
  TFragmentPainter = class(TfgFrame)
    pnLEDPreview: TfgPaintBox;
    FrameColorPanel1: TFrameColorPanel;
    FramePainterToolbar1: TFramePainterToolbar;
    procedure pnLEDPreviewResized(Sender: TObject; const ASize: TSizeF);
    procedure pnLEDPreviewPaint(Sender: TObject; const ACanvas: TfgCanvas);
    procedure pnLEDPreviewTouch(Sender: TObject; const ATouches: TfgTouches; const AAction: TfgTouchAction;
      var AHandled: Boolean);
    procedure fgFormShow(Sender: TObject);
    procedure fgFrameResized(Sender: TObject; const ASize: TSizeF);
    procedure FramePainterToolbar1btnClearTap(Sender: TObject);
    procedure FramePainterToolbar1btnEraserTap(Sender: TObject);
    procedure FramePainterToolbar1btnPencilTap(Sender: TObject);
    procedure FramePainterToolbar1btnDownloadTap(Sender: TObject);
    procedure FramePainterToolbar1btnOpenTap(Sender: TObject);
  private
    FBuffer: TLEDSnapshot;
    FCellSize: TSizeF;
    FSelectedColor: TAlphaColor;
    procedure DrawGrid(const ACanvas: TfgCanvas);
    function GetCell(const X, Y: Integer): TRectF;
    { Handlers }
    procedure ActiveColorChanged(ASender: TObject; const AColor: TAlphaColor);
  public
    FLED: TLEDCore;
    constructor Create(AOwner: TComponent); override;
  public
    property Cell[const X, Y: Integer]: TRectF read GetCell;
  end;

var
  FragmentPainter: TFragmentPainter;

implementation

{$R *.xfm}

uses
  System.SysUtils, System.Math, FGX.Application, FGX.Dialogs, FGX.Log, FGX.Assets, FGX.Assets.BitmapSet, FGX.Assets.Helpers,
  Assets.Consts, FGX.Share;

procedure TFragmentPainter.ActiveColorChanged(ASender: TObject; const AColor: TAlphaColor);
begin
  FSelectedColor := AColor;
  FLED.SetColor(AColor);
end;

constructor TFragmentPainter.Create(AOwner: TComponent);
begin
  inherited;
  FLED := TLEDCore.Instance;
  FillChar(FBuffer, FLED.Settings.Size.Width * FLED.Settings.Size.Height * SizeOf(TAlphaColor), TAlphaColorRec.Black);
  FrameColorPanel1.OnColorSelected := ActiveColorChanged;
  FSelectedColor := FrameColorPanel1.SelectedColor;
end;

procedure TFragmentPainter.DrawGrid(const ACanvas: TfgCanvas);
var
  CellRect: TRectF;
begin
  ACanvas.Stroke.Kind := TfgBrushKind.Solid;
  ACanvas.Stroke.Color := TAlphaColorRec.Gray;
  ACanvas.Fill.Kind := TfgBrushKind.Solid;

  for var X := 0 to FLED.Settings.Size.Width - 1 do
    for var Y := 0 to FLED.Settings.Size.Height - 1 do
    begin
      CellRect := Cell[X, Y];
      ACanvas.Fill.Color := FBuffer[X, Y];
      ACanvas.FillRect(CellRect);
      ACanvas.DrawRect(CellRect);
    end;
end;

procedure TFragmentPainter.fgFormShow(Sender: TObject);
begin
  FLED.SetColor(FSelectedColor);
  FBuffer := FLED.GetSnapshow;

  FLED.SetBrightness(255);
end;

procedure TFragmentPainter.fgFrameResized(Sender: TObject; const ASize: TSizeF);
begin
  pnLEDPreview.Size.SetSizeF(ASize.Width, ASize.Width);
end;

procedure TFragmentPainter.FramePainterToolbar1btnClearTap(Sender: TObject);
begin
  for var X := 0 to FLED.Settings.Size.Width - 1 do
    for var Y := 0 to FLED.Settings.Size.Height - 1 do
      FBuffer[X, Y] := TAlphaColorRec.Black;

  FLED.Clear;
  pnLEDPreview.Invalidate;
end;

procedure TFragmentPainter.FramePainterToolbar1btnDownloadTap(Sender: TObject);
begin
  FBuffer := FLED.GetSnapshow;
  pnLEDPreview.Invalidate;
end;

procedure TFragmentPainter.FramePainterToolbar1btnEraserTap(Sender: TObject);
begin
  FLED.SetColor(TColorRec.Black);
  FSelectedColor := TColorRec.Black;
end;

procedure TFragmentPainter.FramePainterToolbar1btnOpenTap(Sender: TObject);
var
  Bitmap: TfgBitmap;
  Data: IFGXBitmapData;
  CellRect: TRectF;
begin
  if TfgAssetsManager.Current.TryGetBitmap(R.Bitmap.PAINTER_DEMO_SHIT, Bitmap) and Bitmap.MapData(Data) then
  try
    for var X := 0 to Data.Width - 1 do
      for var Y := 0 to Data.Height - 1 do
      begin
        CellRect := Cell[X, Y];
//        FLED.SetPixel(TPoint.Create(X, Y), Data.Colors[X, Y]);
        FLED.SetPixel(TPoint.Create(X, FLED.Settings.Size.Height - Y - 1), Data.Colors[X, Y]); // ХАК. ручное инвертирование Y
        FBuffer[X, Y] := Data.Colors[X, Y];
      end;
      pnLEDPreview.Invalidate;
  finally
    Bitmap.UnmapData;
  end;
end;

procedure TFragmentPainter.FramePainterToolbar1btnPencilTap(Sender: TObject);
begin
  FLED.SetColor(FrameColorPanel1.SelectedColor);
  FSelectedColor := FrameColorPanel1.SelectedColor;
end;

function TFragmentPainter.GetCell(const X, Y: Integer): TRectF;
begin
  Result := TRectF.Create(TPointF.Create(X * FCellSize.Width + CellPadding, Y * FCellSize.Height + CellPadding),
                          FCellSize.Width - 2 * CellPadding, FCellSize.Height - 2 * CellPadding);
end;

procedure TFragmentPainter.pnLEDPreviewPaint(Sender: TObject; const ACanvas: TfgCanvas);
begin
  DrawGrid(ACanvas);
end;

procedure TFragmentPainter.pnLEDPreviewResized(Sender: TObject; const ASize: TSizeF);
var
  Dimension: Double;
begin
  Dimension := Min(pnLEDPreview.Width, pnLEDPreview.Height);
  FCellSize := TSizeF.Create(Dimension / FLED.Settings.Size.Width, Dimension / FLED.Settings.Size.Width);
  pnLEDPreview.Invalidate;
end;

procedure TFragmentPainter.pnLEDPreviewTouch(Sender: TObject; const ATouches: TfgTouches; const AAction: TfgTouchAction;
  var AHandled: Boolean);
var
  FirstTouch: TfgTouch;
  Y: Integer;
  X: Integer;
begin
  FirstTouch := ATouches[0];

  X := Floor(FirstTouch.Location.X / FCellSize.Width);
  Y := Floor(FirstTouch.Location.Y / FCellSize.Height);
  X := Min(FLED.Settings.Size.Width - 1, X);
  Y := Min(FLED.Settings.Size.Height - 1, Y);

  FBuffer[X, Y] := FSelectedColor;
//  FLED.SetPixel(TPoint.Create(X, Y));
  FLED.SetPixel(TPoint.Create(X, FLED.Settings.Size.Height - Y - 1)); // ХАК. ручное инвертирование Y

  pnLEDPreview.Invalidate;
end;

end.
