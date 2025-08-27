unit Dialog.Effect.Settings;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, FGX.NavigationBar.Types, FGX.StaticLabel, FGX.NavigationBar, FGX.Frames, M3.TrackBar,
  Control.Trackbar.Contrast, Control.Trackbar.Speed, FGX.Button.Types, FGX.Button, Arch.Navigation, Dialog.FullScreen;

type
  TDialogEffectSettings = class(TDialogFullScreen)
    fgLabel1: TfgLabel;
    fgLayout1: TfgLayout;
    FrameTrackbarContrast1: TFrameTrackbarContrast;
    fgLayout2: TfgLayout;
    fgLabel2: TfgLabel;
    FrameTrackbarSpeed1: TFrameTrackbarSpeed;
    procedure fgFormSafeAreaChanged(Sender: TObject; const AScreenInsets: TRectF);
  private
    FEffectIndex: Integer;
  public
    [Input('effect_index')]
    property EffectIndex: Integer read FEffectIndex write FEffectIndex;
  end;

var
  DialogEffectSettings: TDialogEffectSettings;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.Application, FGX.Dialogs, FGX.Log, FGX.Animation.Templates, FGX.Animation.Helpers,
  FGX.Animation, FGX.Animation.Types;

procedure TDialogEffectSettings.fgFormSafeAreaChanged(Sender: TObject; const AScreenInsets: TRectF);
begin
  Padding.Top := AScreenInsets.Top;
end;

end.
