unit M3.NavigationBar;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.GraphicControl, FGX.Shape, FGX.Rectangle, M3.NavigationBar.Button;

type
  TButtonIndex = Integer;
  TActiveButtonChangedEvent = procedure (Sender: TObject; const AButtonIndex: TButtonIndex) of object;

  TFrameNavigationBar = class(TfgFrame)
    rBackground: TfgRectangle;
    procedure btnItemTap(Sender: TObject);
  private
    FActiveButtonIndex: TButtonIndex;
    FOnActiveButtonChanged: TActiveButtonChangedEvent;
    procedure SetActiveButtonIndex(const Value: TButtonIndex);
    procedure DoActiveButtonChanged; virtual;
    procedure ReindexButtons;
  public
    constructor Create(AOwner: TComponent); override;
  public
    property ActiveButtonIndex: TButtonIndex read FActiveButtonIndex write SetActiveButtonIndex;
    property OnActiveButtonChanged: TActiveButtonChangedEvent read FOnActiveButtonChanged write FOnActiveButtonChanged;
  end;

var
  FrameNavigationBar: TFrameNavigationBar;

implementation

{$R *.xfm}

uses
  FGX.Asserts;

{ TFrameNavigationBar }

procedure TFrameNavigationBar.btnItemTap(Sender: TObject);
begin
  TfgAssert.IsClass(Sender, TFrameNavigationBarButton);

  ActiveButtonIndex := TFrameNavigationBarButton(Sender).Tag;
end;

constructor TFrameNavigationBar.Create(AOwner: TComponent);
begin
  inherited;
  FActiveButtonIndex := -1;
  ReindexButtons;
end;

procedure TFrameNavigationBar.DoActiveButtonChanged;
begin
  if Assigned(FOnActiveButtonChanged) then
    FOnActiveButtonChanged(Self, FActiveButtonIndex);
end;

procedure TFrameNavigationBar.ReindexButtons;
var
  CurrentIndex: Integer;
begin
  CurrentIndex := 0;
  TfgControlEnumerators.Enum(Self,
    procedure (const AChild: TfgControl; var AAction: TfgEnumControlsAction)
    begin
      if AChild is TFrameNavigationBarButton then
      begin
        var Button := TFrameNavigationBarButton(AChild);
        Button.Tag := CurrentIndex;
        Button.OnTap := btnItemTap;
        Inc(CurrentIndex);
      end;
    end);
end;

procedure TFrameNavigationBar.SetActiveButtonIndex(const Value: TButtonIndex);
begin
  if FActiveButtonIndex <> Value then
  begin
    FActiveButtonIndex := Value;
    DoActiveButtonChanged;
    TfgControlEnumerators.Enum(Self,
      procedure (const AChild: TfgControl; var AAction: TfgEnumControlsAction)
      begin
        if AChild is TFrameNavigationBarButton then
        begin
          var Button := TFrameNavigationBarButton(AChild);
          Button.IsActive := Button.Tag = FActiveButtonIndex;
        end;
      end);
  end;
end;

end.
