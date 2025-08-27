unit Fragment.Dashboard;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.StaticLabel, FGX.Image, FGX.TrackBar, FGX.Switch, LEDPanel.API, FGX.CardPanel, FGX.GraphicControl, FGX.Shape,
  FGX.Circle, FGX.Rectangle, FGX.Button.Types, FGX.Button, FGX.Canvas.Types,
  System.UITypes, Widget, Widget.Brightness, Widget.DemoMode,
  Widget.CardQuickSwitch, Widget.Clock, FGX.ScrollBox, Widget.GamePreview, Control.TrackBar.Brightness, Widget.Text,
  FGX.CollectionView, Widget.Effects, Widget.Games, Widget.Weather;

type
  TFragmentDashboard = class(TfgFrame)
    FrameBrightness: TWidgetBrightness;
    WidgetDemo1: TWidgetDemo;
    WidgetQuickClock1: TWidgetQuickClock;
    lRow1: TfgLayout;
    WidgetText1: TWidgetText;
    sbContainer: TfgVerticalScrollBox;
    WidgetEffects1: TWidgetEffects;
    WidgetGames1: TWidgetGames;
    lRow2: TfgLayout;
    WidgetWeather1: TWidgetWeather;
    procedure fgButton1Tap(Sender: TObject);
    procedure fgButton2Tap(Sender: TObject);
    procedure fgButton3Tap(Sender: TObject);
    procedure fgButton4Tap(Sender: TObject);
    procedure WidgetEffects1cvRandomEffectsTapItem(Sender: TObject; const AIndex: Integer);
  private
    procedure SetLED(const Value: TLEDCore);
  protected
    FLED: TLEDCore;
  public
    property LED: TLEDCore write SetLED;
  end;

var
  FragmentDashboard: TFragmentDashboard;

implementation

{$R *.xfm}

uses Assets.Consts, FGX.Canvas, FGX.Share, System.Math, System.SysUtils, Arch.Navigation, Fragment.Effect;

procedure TFragmentDashboard.fgButton1Tap(Sender: TObject);
var
  Preview: TfgBitmap;
  Dimension: Double;
  CellSize: TSizeF;
  Snapshot: TLEDSnapshot;
  CellRect: TRectF;
begin
  Snapshot := FLED.GetSnapshow;
  Preview := TfgBitmap.Create(256, 256);

  Dimension := 256; //Min(pnLEDPreview.Width, pnLEDPreview.Height);
  CellSize := TSizeF.Create(Dimension / FLED.Settings.Size.Width, Dimension / FLED.Settings.Size.Width);
  Preview.Canvas.BeginPaint;
  try
    Preview.Canvas.Stroke.Kind := TfgBrushKind.Solid;
    Preview.Canvas.Stroke.Color := TAlphaColorRec.Gray;
    Preview.Canvas.Fill.Kind := TfgBrushKind.Solid;

    for var X := 0 to FLED.Settings.Size.Width - 1 do
      for var Y := 0 to FLED.Settings.Size.Height - 1 do
      begin
        CellRect := TRectF.Create(TPointF.Create(X * CellSize.Width, Y * CellSize.Height),
                                   CellSize.Width, CellSize.Height);
        Preview.Canvas.Fill.Color := Snapshot[X, Y];
        Preview.Canvas.FillRect(CellRect);
      end;
  finally
    Preview.Canvas.EndPaint;
  end;
  TfgShareManagerFactory.CreateManager
                        .AddBitmap(Preview)
                        .Execute(Self);
end;

procedure TFragmentDashboard.fgButton2Tap(Sender: TObject);
begin
  FLED.SetMode(TLEDMode.Demo);
end;

procedure TFragmentDashboard.fgButton3Tap(Sender: TObject);
begin
  FLED.GoToPreviousEffect;
end;

procedure TFragmentDashboard.fgButton4Tap(Sender: TObject);
begin
  FLED.GoToNextEffect;
end;

procedure TFragmentDashboard.SetLED(const Value: TLEDCore);
begin
  FLED := Value;
end;

procedure TFragmentDashboard.WidgetEffects1cvRandomEffectsTapItem(Sender: TObject; const AIndex: Integer);
var
  EffectId: Integer;
begin
  EffectId := WidgetEffects1.GetEffect(AIndex).Id;
  TNavigation.Instance.NavigationController(Self).Navigate(Self, TFragmentEffect, ['effect_index', EffectId]);
end;

end.
