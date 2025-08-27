unit Dialog.SingleChoise;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, Dialog.Basic, FGX.Button.Types, FGX.Button, FGX.StaticLabel, FGX.Image, FGX.CardPanel,
  FGX.GraphicControl, FGX.Shape, FGX.Line, FGX.ScrollBox, FGX.Dialogs,
  System.UITypes, FGX.RadioButton;

type
  TSingleChoiseBoxResultCallback = reference to procedure(const AResult: TModalResult; const AIndex: Integer);

  TDialogSingleChoise = class(TDialogBasic)
    sbContent: TfgVerticalScrollBox;
  private
    FResultCallback: TSingleChoiseBoxResultCallback;
    FIndex: Integer;
    procedure SetValues(const Value: TArray<string>);
    procedure RadioButonChangedHandler(Sender: TObject);
    procedure SetIndex(const Value: Integer);
  protected
    procedure DoResult(const AModalResult: TModalResult); override;
  public
    class procedure Execute(const AMessage: string; const AValues: TArray<string>; const AIndex: Integer; const AResultCallback: TSingleChoiseBoxResultCallback);
  public
    property Values: TArray<string> write SetValues;
    property Index: Integer read FIndex write SetIndex;
    property OnResultCallback: TSingleChoiseBoxResultCallback read FResultCallback write FResultCallback;
  end;

var
  DialogSingleChoise: TDialogSingleChoise;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.Application, FGX.Log, FGX.Animation.Templates, FGX.Animation.Helpers, FGX.Animation.Types, FGX.Animation, FGX.Asserts;

{ TDialogSingleChoise }

procedure TDialogSingleChoise.DoResult(const AModalResult: TModalResult);
begin
  inherited;
  if Assigned(FResultCallback) then
    FResultCallback(AModalResult, Index);
end;

class procedure TDialogSingleChoise.Execute(const AMessage: string; const AValues: TArray<string>; const AIndex: Integer; const AResultCallback: TSingleChoiseBoxResultCallback);
var
  LDialog: TDialogSingleChoise;
begin
  LDialog := TDialogSingleChoise.Create(nil);
  LDialog.Title := AMessage;
  LDialog.Values := AValues;
  LDialog.Index := AIndex;
  LDialog.OnResultCallback := AResultCallback;

  TfgAnimationHelper.ShowModalForm(LDialog);
end;

procedure TDialogSingleChoise.RadioButonChangedHandler(Sender: TObject);
begin
  TfgAssert.IsClass(Sender, TfgRadioButton);

  btnAgree.Enabled := True;
  if TfgRadioButton(Sender).IsChecked then
    FIndex := TfgRadioButton(Sender).Index;
end;

procedure TDialogSingleChoise.SetIndex(const Value: Integer);
begin
  FIndex := Value;
  btnAgree.Enabled := FIndex <> -1;
  if FIndex <> -1 then
    (sbContent.Controls[Value] as TfgRadioButton).IsChecked := True;
end;

procedure TDialogSingleChoise.SetValues(const Value: TArray<string>);
var
  RadioButton: TfgRadioButton;
begin
  FIndex := -1;
  sbContent.DeleteControls;
  sbContent.BeginUpdate;
  try
    for var I := Low(Value) to High(Value) do
    begin
      RadioButton := TfgRadioButton.Create(nil);
      RadioButton.BeginUpdate;
      try
        RadioButton.PositionMode := TfgPositionMode.Relative;
        RadioButton.Text := Value[I];
        RadioButton.GroupName := 'ItemsGroup';
        RadioButton.Tag := I;
        RadioButton.UpdateTheme(ThemeName);
        RadioButton.Height := 44;
        RadioButton.TintColorName := ThemeName + '\Primary';
        RadioButton.ColorName := ThemeName + '\On Surface';
        RadioButton.OnChanged := RadioButonChangedHandler;
      finally
        RadioButton.EndUpdate;
      end;
      sbContent.AddControl(RadioButton);
    end;
  finally
    sbContent.EndUpdate;
  end;
  sbContent.RecalculateContentSize;

  fgCardPanel1.Height := fgCardPanel1.Height + sbContent.ContentSize.Height - sbContent.Height;
end;

end.
