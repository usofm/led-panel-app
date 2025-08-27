unit M3.TrackBar;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, FGX.Image,
  FGX.GraphicControl, FGX.Shape, FGX.Rectangle;

type
  TValueChangedEvent = procedure (Sender: TObject; const ANormalizedValue: Single) of object;

  TFrameTrackBar = class(TfgFrame)
    rBackground: TfgRectangle;
    rThumb: TfgRectangle;
    imgIcon: TfgImage;
    lTrack: TfgLayout;
    procedure rBackgroundTouch(Sender: TObject; const ATouches: TfgTouches; const AAction: TfgTouchAction;
      var AHandled: Boolean);
  private
    FValue: Single;
    FOnValueChangedEvent: TValueChangedEvent;
    procedure DoValueChangedEvent; virtual;
    procedure SetValue(const Value: Single);
  public
    property Value: Single read FValue write SetValue;
    property OnValueChanged: TValueChangedEvent read FOnValueChangedEvent write FOnValueChangedEvent;
  end;

var
  FrameTrackBar: TFrameTrackBar;

implementation

{$R *.xfm}

uses
  System.Math;

procedure TFrameTrackBar.DoValueChangedEvent;
begin
  if Assigned(FOnValueChangedEvent) then
    FOnValueChangedEvent(Self, FValue);
end;

procedure TFrameTrackBar.rBackgroundTouch(Sender: TObject; const ATouches: TfgTouches; const AAction: TfgTouchAction;
  var AHandled: Boolean);
var
  Offset: Single;
  AvailableWidth: Single;
  CurrentPos: Single;
  ThumbWidth: Single;
begin
  ThumbWidth := lTrack.Constraints.MinWidth;

  AvailableWidth := Max(0, rBackground.Width - ThumbWidth);
  CurrentPos := ATouches[0].Location.X - ThumbWidth;

  Offset := Min(CurrentPos, AvailableWidth);
  FValue := Offset / AvailableWidth;
  lTrack.Width := Offset + ThumbWidth;
  lTrack.Realign;

  DoValueChangedEvent;
end;

procedure TFrameTrackBar.SetValue(const Value: Single);
var
  NewValue: Single;
  ThumbWidth: Single;
begin
  NewValue := EnsureRange(Value, 0, 1);
  if FValue <> NewValue then
  begin
    FValue := NewValue;
    ThumbWidth := lTrack.Constraints.MinWidth;
    lTrack.Width := Max(0, rBackground.Width - ThumbWidth) * FValue + ThumbWidth;
    lTrack.Realign;
  end;
end;

end.
