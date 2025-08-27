unit Widget.QuickEffects;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Widget.CardWithTitle,
  FGX.StaticLabel, FGX.CardPanel, FGX.CheckBox, FGX.LottieImage, FGX.Button.Types, FGX.Button;

type
  TFrame1 = class(TWidgetCardWithTitle)
    fgCheckBox1: TfgCheckBox;
    fgLottieImage1: TfgLottieImage;
    fgButton1: TfgButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Frame1: TFrame1;

implementation

{$R *.xfm}

end.
