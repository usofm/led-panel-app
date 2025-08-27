unit M3.Chips;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, M3.Chip,
  FGX.ScrollBox, FGX.Assets;

type
  TButtonIndex = Integer;
  TActiveButtonChangedEvent = procedure (Sender: TObject; const AButtonIndex: TButtonIndex) of object;

  TFrameChips = class(TfgFrame)
    sbChips: TfgHorizontalScrollBox;
    procedure btnItemTap(Sender: TObject);
  private
    FActiveButtonIndex: TButtonIndex;
    FOnActiveButtonChanged: TActiveButtonChangedEvent;
    procedure SetActiveButtonIndex(const Value: TButtonIndex);
    procedure DoActiveButtonChanged; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Add(const ATitle: string; const AImageName: TfgAssetName = '');
  public
    property ActiveButtonIndex: TButtonIndex read FActiveButtonIndex write SetActiveButtonIndex;
    property OnActiveButtonChanged: TActiveButtonChangedEvent read FOnActiveButtonChanged write FOnActiveButtonChanged;
  end;

var
  FrameChips: TFrameChips;

implementation

{$R *.xfm}

uses
  FGX.Asserts;

{ TFrameChips }

procedure TFrameChips.Add(const ATitle: string; const AImageName: TfgAssetName);
var
  Chip: TFrameChip;
begin
  Chip := TFrameChip.Create(nil);
  Chip.PositionMode := TfgPositionMode.Relative;
  Chip.btnChip.IconName := AImageName;
  if AImageName = '' then
    Chip.btnChip.Appearance.ContentPadding.Left := 16;
  Chip.OnTap := btnItemTap;
  Chip.Tag := sbChips.ControlsCount;
  sbChips.AddControl(Chip);
  Chip.Text := ATitle;
end;

procedure TFrameChips.btnItemTap(Sender: TObject);
begin
  TfgAssert.IsClass(Sender, TFrameChip);

  ActiveButtonIndex := TFrameChip(Sender).Tag;
end;

constructor TFrameChips.Create(AOwner: TComponent);
begin
  inherited;
  FActiveButtonIndex := -1;
end;

procedure TFrameChips.DoActiveButtonChanged;
begin
  if Assigned(FOnActiveButtonChanged) then
    FOnActiveButtonChanged(Self, FActiveButtonIndex);
end;

procedure TFrameChips.SetActiveButtonIndex(const Value: TButtonIndex);
begin
  if FActiveButtonIndex <> Value then
  begin
    FActiveButtonIndex := Value;
    DoActiveButtonChanged;
    TfgControlEnumerators.Enum(Self,
      procedure (const AChild: TfgControl; var AAction: TfgEnumControlsAction)
      begin
        if AChild is TFrameChip then
        begin
          var Button := TFrameChip(AChild);
          Button.IsActive := Button.Tag = FActiveButtonIndex;
        end;
      end);
  end;
end;

end.
