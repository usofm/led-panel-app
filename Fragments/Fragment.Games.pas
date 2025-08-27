unit Fragment.Games;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.CollectionView, FGX.Button.Types, FGX.Button, LEDPanel.API, FGX.CardPanel, FGX.Image, FGX.StaticLabel;

type
  TFragmentGames = class(TfgFrame)
    fgCollectionView1: TfgCollectionView;
    fgCollectionView1_Styles: TfgCollectionViewStyles;
    fgCollectionView1_Style2: TfgCollectionViewStyle;
    fgLayout1: TfgLayout;
    btnUp: TfgButton;
    fgLayout2: TfgLayout;
    fgCardPanel1: TfgCardPanel;
    fgImage1: TfgImage;
    fgLabel1: TfgLabel;
    procedure btnUpTap(Sender: TObject);
    procedure btnDownTap(Sender: TObject);
    procedure btnLeftTap(Sender: TObject);
    procedure btnRightTap(Sender: TObject);
    function fgCollectionView1GetItemCount(Sender: TObject): Integer;
    procedure fgCollectionView1BindItem(Sender: TObject; const AIndex: Integer; const AStyle: string;
      const AItem: TfgItemWrapper);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FragmentGames: TFragmentGames;

implementation

{$R *.xfm}

uses
  Assets.Consts;

procedure TFragmentGames.btnDownTap(Sender: TObject);
begin
  TLEDCore.Instance.PressKey(TLEDKey.Down);
end;

procedure TFragmentGames.btnLeftTap(Sender: TObject);
begin
  TLEDCore.Instance.PressKey(TLEDKey.Left);
end;

procedure TFragmentGames.btnRightTap(Sender: TObject);
begin
  TLEDCore.Instance.PressKey(TLEDKey.Right);
end;

procedure TFragmentGames.btnUpTap(Sender: TObject);
begin
  TLEDCore.Instance.PressKey(TLEDKey.Up);
end;

procedure TFragmentGames.fgCollectionView1BindItem(Sender: TObject; const AIndex: Integer; const AStyle: string;
  const AItem: TfgItemWrapper);
var
  Image: TfgImage;
  Title: TfgLabel;
begin
  Image := AItem.GetControlByLookupName<TfgImage>('preview');
  case AIndex of
    0: Image.ImageName := R.Bitmap.EFFECTS_27;
    1: Image.ImageName := R.Bitmap.EFFECTS_28;
    2: Image.ImageName := R.Bitmap.EFFECTS_29;
    3: Image.ImageName := R.Bitmap.EFFECTS_30;
  end;

  Title := AItem.GetControlByLookupName<TfgLabel>('title');
  case AIndex of
    0: Title.Text := 'Maze';
    1: Title.Text := 'Snake';
    2: Title.Text := 'Tetris';
    3: Title.Text := 'Arcanoid';
  end;
end;

function TFragmentGames.fgCollectionView1GetItemCount(Sender: TObject): Integer;
begin
  Result := 4;
end;

end.
