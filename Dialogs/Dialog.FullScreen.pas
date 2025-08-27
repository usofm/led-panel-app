unit Dialog.FullScreen;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, FGX.Button.Types, FGX.StaticLabel, FGX.Button, Arch.Navigation;

type
  TDialogFullScreen = class(TfgForm)
    lHeader: TfgLayout;
    btnClose: TfgButton;
    lTitle: TfgLabel;
    btnApply: TfgButton;
    lContent: TfgLayout;
    procedure btnApplyTap(Sender: TObject);
    procedure btnCloseTap(Sender: TObject);
  private
    { Private declarations }
  public
    procedure CloseModal;
    procedure Save; virtual;
  end;

var
  DialogFullScreen: TDialogFullScreen;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.Application, FGX.Dialogs, FGX.Log;

{ TDialogFullScreen }

procedure TDialogFullScreen.btnApplyTap(Sender: TObject);
begin
  CloseModal;
  Save;
end;

procedure TDialogFullScreen.btnCloseTap(Sender: TObject);
begin
  CloseModal;
end;

procedure TDialogFullScreen.CloseModal;
begin
  TNavigation.Instance.Back;
end;

procedure TDialogFullScreen.Save;
begin
end;

end.
