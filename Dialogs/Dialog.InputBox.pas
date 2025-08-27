unit Dialog.InputBox;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, Dialog.Basic, FGX.Button.Types, FGX.Button, FGX.StaticLabel, FGX.Image, FGX.CardPanel, FGX.Edit,
  FGX.Dialogs, Arch.Navigation, System.UITypes, FGX.GraphicControl, FGX.Shape, FGX.Line;

type
  TDialogInputBox = class(TDialogBasic)
    lCaption: TfgLabel;
    edInput: TfgEdit;
  private
    function GetCaption: string;
    procedure SetCaption(const Value: string);
    function GetValue: string;
    procedure SetValue(const Value: string);
  protected
    FResultCallback: TfgInputBoxResultCallback;
    procedure DoResult(const AModalResult: TModalResult); override;
  public
    class procedure Execute(const AMessage, ACaption, ADefault: string; const AResultCallback: TfgInputBoxResultCallback);
  public
    [Input]
    property Caption: string read GetCaption write SetCaption;
    [Input]
    property Value: string read GetValue write SetValue;

    property OnResultCallback: TfgInputBoxResultCallback read FResultCallback write FResultCallback;
  end;

var
  DialogInputBox: TDialogInputBox;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.Application, FGX.Log, FGX.Animation.Templates, FGX.Animation.Helpers, FGX.Animation.Types, FGX.Animation;

{ TDialogInputBox }

procedure TDialogInputBox.DoResult(const AModalResult: TModalResult);
begin
  inherited;
  if Assigned(FResultCallback) then
    FResultCallback(AModalResult, Value);
end;

class procedure TDialogInputBox.Execute(const AMessage, ACaption, ADefault: string;
  const AResultCallback: TfgInputBoxResultCallback);
var
  LDialog: TDialogInputBox;
begin
  LDialog := TDialogInputBox.Create(nil);
  LDialog.Title := AMessage;
  LDialog.Caption := ACaption;
  LDialog.Value := ADefault;
  LDialog.OnResultCallback := AResultCallback;

  TfgAnimationHelper.ShowModalForm(LDialog);
end;

function TDialogInputBox.GetCaption: string;
begin
  Result := lCaption.Text;
end;

function TDialogInputBox.GetValue: string;
begin
  Result := edInput.Text;
end;

procedure TDialogInputBox.SetCaption(const Value: string);
begin
  lCaption.Text := Value;
end;

procedure TDialogInputBox.SetValue(const Value: string);
begin
  edInput.Text := Value;
end;

end.
