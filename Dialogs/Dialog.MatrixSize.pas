unit Dialog.MatrixSize;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, Dialog.Basic, FGX.Button.Types, FGX.Button, FGX.StaticLabel, FGX.CardPanel,
  FGX.VirtualListPicker, FGX.NumberListPicker, Arch.Navigation, LEDPanel.API, FGX.Image, FGX.GraphicControl, FGX.Shape,
  FGX.Line, System.UITypes;

type
  TDialogMatrixSize = class(TDialogBasic)
    fgLayout2: TfgLayout;
    fgLabel1: TfgLabel;
    nlpWidth: TfgNumberListPicker;
    fgLayout3: TfgLayout;
    fgLabel2: TfgLabel;
    nlpHeight: TfgNumberListPicker;
    procedure fgFormTap(Sender: TObject);
    procedure btnDisagreeTap(Sender: TObject);
    procedure btnAgreeTap(Sender: TObject);
  private
    procedure SetMatrixHeight(const Value: Integer);
    procedure SetMatrixWidth(const Value: Integer);
  public
    constructor Create(AOwner: TComponent); override;

    [Input]
    property MatrixWidth: Integer write SetMatrixWidth;
    [Input]
    property MatrixHeight: Integer write SetMatrixHeight;
  end;

var
  DialogMatrixSize: TDialogMatrixSize;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.Application, FGX.Dialogs, FGX.Log;

procedure TDialogMatrixSize.btnAgreeTap(Sender: TObject);
begin
  TLEDCore.Instance.LiveSettings.Value.Size := TSize.Create(Round(nlpWidth.Value), Round(nlpHeight.Value));
  TNavigation.Instance.Back;
end;

procedure TDialogMatrixSize.btnDisagreeTap(Sender: TObject);
begin
  TNavigation.Instance.Back;
end;
constructor TDialogMatrixSize.Create(AOwner: TComponent);
begin
  inherited;
  OnTap := btnDisagreeTap;
  btnAgree.OnTap := btnAgreeTap;
  btnDisagree.OnTap := btnDisagreeTap;
end;

procedure TDialogMatrixSize.fgFormTap(Sender: TObject);
begin
  TNavigation.Instance.Back;
end;

procedure TDialogMatrixSize.SetMatrixHeight(const Value: Integer);
begin
  nlpHeight.Value := Value;
end;

procedure TDialogMatrixSize.SetMatrixWidth(const Value: Integer);
begin
  nlpWidth.Value := Value;
end;
end.
