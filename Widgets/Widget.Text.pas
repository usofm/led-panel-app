unit Widget.Text;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types, Widget,
  FGX.CardPanel, FGX.Switch, FGX.StaticLabel, FGX.Edit, Widget.CardQuickSwitch, FGX.LottieImage;

type
  TWidgetText = class(TWidgetCardQuickSwitch)
  private
    { Private declarations }
  protected
    procedure ValueChanged; override;
  public
    { Public declarations }
  end;

var
  WidgetText: TWidgetText;

implementation

{$R *.xfm}

{ TWidgetText }

procedure TWidgetText.ValueChanged;
begin
  inherited;
  LED.SetText('Hello from FGX Native');
  LED.SetEnabledTextMode(swSwitch.IsChecked);
end;

end.
