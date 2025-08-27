unit Widget.Games;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.StaticLabel, Widget, Widget.GamePreview, FGX.ScrollBox, FGX.Button.Types, FGX.Button;

type
  TWidgetGames = class(TfgFrame)
    lGames: TfgLabel;
    sbGames: TfgHorizontalScrollBox;
    WidgetTetris: TWidgetGamePreview;
    WidgetMaze: TWidgetGamePreview;
    WidgetArcanoid: TWidgetGamePreview;
    WidgetSnake: TWidgetGamePreview;
    btnViewAll: TfgButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  WidgetGames: TWidgetGames;

implementation

{$R *.xfm}

uses
  FGX.ClassStorage;

initialization
  TfgClassStorage.RegisterClass(TWidgetGames);
end.
