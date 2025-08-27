unit Fragment.Settings;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Controls, FGX.Controls.Types, FGX.Layout, FGX.Frames, FGX.Layout.Types,
  FGX.ListMenu.Types, FGX.ListMenu, FGX.Line, FGX.Switch, FGX.GraphicControl, FGX.Shape, FGX.Rectangle, FGX.StaticLabel,
  FGX.Image, FGX.CollectionView, LEDPanel.API, Arch.LiveData;

type
  TFragmentSettings = class(TfgFrame, IObserver<TLEDSettings>)
    lmSettings: TfgListMenu;
    procedure lmSettingsTapItem(Sender: TObject; const AItem: TfgListMenuItem);
  private
    FSettings: TLiveData<TLEDSettings>;
    procedure Load(const AValue: TLEDSettings);
    { IObserver<TLEDSettings> }
    procedure IObserver<TLEDSettings>.OnChanged = Load;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

var
  FragmentSettings: TFragmentSettings;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.ClassStorage, FGX.Dialogs, System.UITypes, Arch.Navigation, Dialog.InputBox, Dialog.SingleChoise,
  Dialog.MatrixSize;

{ TFragmentSettings }

constructor TFragmentSettings.Create(AOwner: TComponent);
begin
  inherited;
  FSettings := TLEDCore.Instance.LiveSettings;
  FSettings.Observe(Self);
  Load(FSettings.Value);
end;

destructor TFragmentSettings.Destroy;
begin
  FSettings.RemoveObserver(Self);
  inherited;
end;

procedure TFragmentSettings.lmSettingsTapItem(Sender: TObject; const AItem: TfgListMenuItem);
begin
  if AItem.Name = 'DeviceName' then
    TDialogInputBox.Execute('Device name', 'Name', FSettings.Value.DeviceName,
      procedure (const AResult: TModalResult; const AValue: string)
      begin
        if AResult = mrOk then
          FSettings.Value.DeviceName := AValue;
      end);

  if AItem.Name = 'APPassword' then
    TDialogInputBox.Execute('WiFi access point', 'Password', FSettings.Value.APPassword,
      procedure (const AResult: TModalResult; const AValue: string)
      begin
        if AResult = mrOk then
          FSettings.Value.APPassword := AValue;
      end);

  if AItem.Name = 'APName' then
    TDialogInputBox.Execute('WiFi access point', 'Name', FSettings.Value.APName,
      procedure (const AResult: TModalResult; const AValue: string)
      begin
        if AResult = mrOk then
          FSettings.Value.APName := AValue;
      end);

  if AItem.Name = 'MatrixStripeDirection' then
    TDialogSingleChoise.Execute('Stripe direction', ['Top', 'Bottom', 'Right', 'Left'], Integer(FSettings.Value.Direction),
      procedure (const AResult: TModalResult; const AIndex: Integer)
      begin
        if AResult = mrOk then
          FSettings.Value.Direction := TLEDDirection(AIndex);
      end);

  if AItem.Name = 'MatrixConnectorCorner' then
    TDialogSingleChoise.Execute('Stripe connector corner', ['Top Left', 'Top Right', 'Bottom Left', 'Bottom Right'], Integer(FSettings.Value.ConnectorCorner),
      procedure (const AResult: TModalResult; const AIndex: Integer)
      begin
        if AResult = mrOk then
          FSettings.Value.ConnectorCorner := TLEDCorner(AIndex);
      end);

  if AItem.Name = 'WeatherServer' then
    TDialogSingleChoise.Execute('Weather server', ['Disabled', 'YandexWeather', 'Open Weather Map'], Integer(FSettings.Value.WeatherService),
      procedure (const AResult: TModalResult; const AIndex: Integer)
      begin
        if AResult = mrOk then
          FSettings.Value.WeatherService := TLEDWeatherServer(AIndex);
      end);

  if (AItem.Name = 'MatrixWidth') or (AItem.Name = 'MatrixHeight') then
  TNavigation.Instance.NavigationController(Self).Navigate(TDialogMatrixSize, ['MatrixWidth', FSettings.Value.Size.Width, 'MatrixHeight', FSettings.Value.Size.Height]);
end;

procedure TFragmentSettings.Load(const AValue: TLEDSettings);
begin
  lmSettings.Items.ByName['DeviceName'].Description := AValue.DeviceName;
  lmSettings.Items.ByName['MatrixWidth'].Description := AValue.Size.Width.ToString;
  lmSettings.Items.ByName['MatrixHeight'].Description := AValue.Size.Height.ToString;
  lmSettings.Items.ByName['MatrixConnectorCorner'].Description := AValue.ConnectorCorner.ToString;
  lmSettings.Items.ByName['MatrixStripeDirection'].Description := AValue.Direction.ToString;
  lmSettings.Items.ByName['APName'].Description := AValue.APName;
  lmSettings.Items.ByName['APPassword'].Description := AValue.APPassword;
  lmSettings.Items.ByName['WeatherServer'].Description := AValue.WeatherService.ToString;
  lmSettings.Items.ByName['WeatherUpdateInterval'].Description := AValue.WeatherUpdateInterval.ToString + ' minutes';
end;

initialization
  TfgClassStorage.RegisterClass(TFragmentSettings);
end.
