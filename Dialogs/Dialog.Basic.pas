unit Dialog.Basic;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, FGX.Button.Types, FGX.Button, FGX.StaticLabel, FGX.CardPanel,
  System.UITypes, FGX.Image, Arch.Navigation, FGX.GraphicControl, FGX.Shape, FGX.Line;

type
  TfgDialogCallback = reference to procedure (const AResult: TModalResult);

  TDialogBasic = class(TfgForm)
    fgCardPanel1: TfgCardPanel;
    lTitle: TfgLabel;
    lContent: TfgLayout;
    lFooter: TfgLayout;
    btnDisagree: TfgButton;
    btnAgree: TfgButton;
    imgIcon: TfgImage;
    fgLine1: TfgLine;
    fgLine2: TfgLine;
    procedure btnAgreeTap(Sender: TObject);
    procedure btnDisagreeTap(Sender: TObject);
    procedure fgFormKey(Sender: TObject; const AKey: TfgKey;
      var AHandled: Boolean);
    procedure fgFormSafeAreaChanged(Sender: TObject; const AScreenInsets: TRectF);
  private
    FResultCallback: TfgDialogCallback;
    function GetTitle: string;
    procedure SetTitle(const Value: string);
  protected
    procedure DoResult(const AModalResult: TModalResult); virtual;
  public
    constructor Create(AOwner: TComponent); override;
    class procedure Execute(const AResultCallback: TfgDialogCallback);

    procedure ShowModal;
    procedure CloseModal(const AModalResult: TModalResult = mrCancel);
  public
    [Input]
    property Title: string read GetTitle write SetTitle;
    property ResultCallback: TfgDialogCallback read FResultCallback write FResultCallback;
  end;

var
  DialogBasic: TDialogBasic;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.Application, FGX.Dialogs, FGX.Log, FGX.Animation, FGX.Animation.Types;

{ TDialogStandard }

procedure TDialogBasic.btnAgreeTap(Sender: TObject);
begin
  CloseModal(mrOk);
end;

procedure TDialogBasic.btnDisagreeTap(Sender: TObject);
begin
  CloseModal(mrCancel);
end;

procedure TDialogBasic.CloseModal(const AModalResult: TModalResult);
begin
  DoResult(AModalResult);

  TfgAnimationHelper.HideModalForm(Self);
end;

constructor TDialogBasic.Create(AOwner: TComponent);
begin
  inherited;
  OnTap := btnDisagreeTap;
  OnSafeAreaChanged := fgFormSafeAreaChanged;
  btnAgree.OnTap := btnAgreeTap;
  btnDisagree.OnTap := btnDisagreeTap;
end;

procedure TDialogBasic.DoResult(const AModalResult: TModalResult);
begin
  if Assigned(FResultCallback) then
    FResultCallback(AModalResult);
end;

class procedure TDialogBasic.Execute(const AResultCallback: TfgDialogCallback);
var
  Form: TDialogBasic;
begin
  Form := TDialogBasic.Create(nil);
  Form.ResultCallback := AResultCallback;
  Form.ShowModal;
end;

procedure TDialogBasic.fgFormKey(Sender: TObject; const AKey: TfgKey;
  var AHandled: Boolean);
begin
  if (AKey.Action = TfgKeyAction.Up) and (AKey.Code = vkHardwareBack) then
  begin
    AHandled := True;
    CloseModal(mrCancel);
  end;
end;

procedure TDialogBasic.fgFormSafeAreaChanged(Sender: TObject; const AScreenInsets: TRectF);
begin
  Padding.Top := AScreenInsets.Top;
end;

function TDialogBasic.GetTitle: string;
begin
  Result := lTitle.Text;
end;

procedure TDialogBasic.SetTitle(const Value: string);
begin
  lTitle.Text := Value;
end;

procedure TDialogBasic.ShowModal;
begin
  TfgAnimationHelper.ShowModalForm(Self);
end;

end.
