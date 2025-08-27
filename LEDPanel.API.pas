{*********************************************************************
 *
 * Copyright © 2024, Brovin Yaroslav
 * All rights reserved
 *
 * Author: Brovin Y.D.
 * E-mail: y.brovin@gmail.com
 *
 *********************************************************************}

unit LEDPanel.API;

{$SCOPEDENUMS ON}

interface

uses
  System.Types, IdUDPClient, System.UITypes, System.Classes, FGX.Wifi, Arch.LiveData,
  System.SysUtils;

type
  TLEDCorner = (TopLeft, TopRight, BottomLeft, BottomRight);
  TLEDDirection = (Top, Bottom, Right, Left);
  TLEDWeatherServer = (Disabled, YandexWeather, OpenWeatherMap);
  TLEDWeatherUnits = (Celsius, Fahrenheit);

  TLEDCore = class;

  TLEDSettings = class
  private
    [Weak] FOwner: TLEDCore;
    FDeviceName: string;
    FSize: TSize;
    FConnectorCorner: TLEDCorner;
    FDirection: TLEDDirection;
    FAPName: string;
    FAPPassword: string;
    FWeatherService: TLEDWeatherServer;
    FWeatherUpdateInterval: Integer;
    FWeatherUnits: TLEDWeatherUnits;
    procedure SetAPName(const Value: string);
    procedure SetAPPassword(const Value: string);
    procedure SetConnectorCorner(const Value: TLEDCorner);
    procedure SetDeviceName(const Value: string);
    procedure SetDirection(const Value: TLEDDirection);
    procedure SetSize(const Value: TSize);
    procedure SetWeatherService(const Value: TLEDWeatherServer);
    procedure SetWeatherUpdateInterval(const Value: Integer);
  private
    procedure Changed;
    procedure SetWeatherUnits(const Value: TLEDWeatherUnits);
  public
    constructor Create(const ALED: TLEDCore);
    destructor Destroy; override;
    property DeviceName: string read FDeviceName write SetDeviceName;
    property Size: TSize read FSize write SetSize;
    property ConnectorCorner: TLEDCorner read FConnectorCorner write SetConnectorCorner;
    property Direction: TLEDDirection read FDirection write SetDirection;
    property APName: string read FAPName write SetAPName;
    property APPassword: string read FAPPassword write SetAPPassword;
    property WeatherService: TLEDWeatherServer read FWeatherService write SetWeatherService;
    property WeatherUpdateInterval: Integer read FWeatherUpdateInterval write SetWeatherUpdateInterval;
    property WeatherUnits: TLEDWeatherUnits read FWeatherUnits write SetWeatherUnits;
  end;

  TLEDSnapshot = array [0 .. 15, 0 .. 15] of TAlphaColor;

  TLEDStatus = (Disconnected, Connecting, Connected, DeviceWasNotFound);
  TLEDStatusChangedEvent = procedure (const AStatus: TLEDStatus) of object;

  TLEDMode = (Demo, Manual);

  TLEDKey = (Up, Down, Left, Right, OK);

  TLEDGame = (Maze, Snake, Tetris, Arcanoid);

  TLEDCore = class
  private
    class var FInstance: TLEDCore;
    class function GetInstance: TLEDCore; static;
  private
    FStatus: TLEDStatus;
    { Transport }
    FClient: TIdUDPClient;
    FWifi: TfgWifiManager;
    { Data }
    FSettings: TLiveData<TLEDSettings>;
    FLiveStatus: TLiveData<TLEDStatus>;
    FLiveBrightness: TLiveData<Byte>;
    FLivePower: TLiveData<Boolean>;
    FOnStatusChanged: TLEDStatusChangedEvent;
    function GetSettings: TLEDSettings;
    procedure SetOnConnected(const Value: TNotifyEvent);
    procedure SetOnDisconnected(const Value: TNotifyEvent);
    function GetBrightness: Byte;
    function GetIsClockOverEffect: Boolean;
    { Handlers }
    procedure WifiConnectedHandler(Sender: TObject);
    procedure WifiDisconnectedHandler(Sender: TObject);
    procedure WifiUnavailableHandler(Sender: TObject);
  protected
    function SendCommand(const ACommand: string): string; overload;
    function SendCommand(const ACommand: string; const Args: array of const): string; overload;

    procedure DoStatusChanged;
    function GetBooleanParam(const AParam: string): Boolean;
    function GetByteParam(const AParam: string): Byte;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Connect;
    function IsConnected: Boolean;
    procedure RequestSettings;

    { 1 - Turn On/Off }

    /// <summary>Turn On</summary>
    /// <remarks>$1 1;</remarks>
    procedure TurnOn;
    /// <summary>Turn Off</summary>
    /// <remarks>$1 0;</remarks>
    procedure TurnOff;
    /// <summary>Switch</summary>
    /// <remarks>$1 2;</remarks>
    procedure SwitchPower;

    { 3 - Game control }

    procedure SelectGame(const AGame: TLEDGame);
    procedure PressKey(const AKey: TLEDKey);

    { 4 - Brightness }

    /// <summary>”становить текущий уровень общей €ркости (1..255).</summary>
    procedure SetBrightness(const AValue: Byte);

    { 5 - Painting }

    /// <summary>Set active color.</summary>
    procedure SetColor(const AColor: TAlphaColor);
    /// <summary>Clear matrix with black color.</summary>
    procedure Clear;
    /// <summary>Fill matrix with active color.</summary>
    procedure FillColor; overload;
    /// <summary>Fill matrix with specified color.</summary>
    procedure FillColor(const AColor: TColor); overload;
    /// <summary>Fill point with active color.</summary>
    procedure SetPixel(const APoint: TPoint); overload;
    /// <summary>Fill point with specified color.</summary>
    procedure SetPixel(const APoint: TPoint; const AColor: TColor); overload;
    /// <summary>Take matrix snapshot.</summary>
    function GetSnapshow: TLEDSnapshot;

    { 6 - Text }

    procedure SetText(const AText: string);

    { 8 - Effects }

    procedure SetEffect(const AEffectId: Integer);
    procedure SetEffectParam1(const AEffectId: Integer; const AValue: string);
    procedure SetEffectParam2(const AEffectId: Integer; const AValue: string);

    { 12 - Weather }

    procedure SetTemperatureUnits(const AUnits: TLEDWeatherUnits);
    procedure SetWeatherServer(const AServer: TLEDWeatherServer);
    procedure SetWeatherUpdateInterval(const AIntervalMin: Integer);

    { 13 - Text Control }

    procedure ActivateText(const ALine: Integer);
    function GetText(const ALine: Integer): string;
    function SetEnabledTextMode(const AValue: Boolean): string;


    { 14 - Quick modes}

    procedure SetBlackScreen;
    procedure SetWhiteScreen;
    procedure SetColorsScreen;
    procedure SetNightClock;
    procedure SetDayClock;
    procedure SetNightLights;

    { 16 - Effects Controls }

    procedure SetMode(const AMode: TLEDMode);
    procedure GoToNextEffect;
    procedure GoToPreviousEffect;

    { 19 - Clock }

    procedure SetClockOverEffect(const AValue: Boolean);
    procedure SetDateTime(const AValue: TDateTime);
  public
    class property Instance: TLEDCore read GetInstance;

    property LivePower: TLiveData<Boolean> read FLivePower;
    property LiveStatus: TLiveData<TLEDStatus> read FLiveStatus;
    property LiveBrightness: TLiveData<Byte> read FLiveBrightness;
    property LiveSettings: TLiveData<TLEDSettings> read FSettings;

    property Settings: TLEDSettings read GetSettings;
    property Status: TLEDStatus read FStatus;
    property Brightness: Byte read GetBrightness write SetBrightness;
    property IsClockOverEffect: Boolean read GetIsClockOverEffect;

    property OnConnected: TNotifyEvent write SetOnConnected;
    property OnDisconnected: TNotifyEvent write SetOnDisconnected;
    property OnStatusChanged: TLEDStatusChangedEvent read FOnStatusChanged write FOnStatusChanged;
  end;

type
  TLEDEffect = record
    Id: Integer;
    Title: string;
    Category: string;
  end;

const
  Effects: array[0..47] of TLEDEffect = ((Id: 0; Title: 'Clock'; Category: 'Clock'),
                                        (Id: 1; Title: 'Fill color'; Category: 'Weather'),
                                        (Id: 2; Title: 'Show'; Category: 'Weather'),
                                        (Id: 3; Title: 'Ball'; Category: 'Abstract'),
                                        (Id: 4; Title: 'Rainbow'; Category: 'Nature'),
                                        (Id: 5; Title: 'Paintball'; Category: 'Abstract'),
                                        (Id: 6; Title: 'Fire'; Category: 'Weather'),
                                        (Id: 7; Title: 'The Matrix'; Category: 'Abstract'), //
                                        (Id: 8; Title: 'Balls'; Category: 'Abstract'),
                                        (Id: 9; Title: 'Starfall'; Category: 'Nature'),
                                        (Id: 10; Title: 'Sparkles'; Category: 'Nature'),
                                        (Id: 11; Title: 'Madness Noise'; Category: 'Noise'),
                                        (Id: 12; Title: 'Cloud'; Category: 'Weather'),
                                        (Id: 13; Title: 'Lava'; Category: 'Nature'),
                                        (Id: 14; Title: 'Plasma'; Category: 'Noise'),
                                        (Id: 15; Title: 'Rainbow Noise'; Category: 'Noise'),
                                        (Id: 16; Title: 'Rainbow Strip'; Category: 'Noise'),
                                        (Id: 17; Title: 'Zebra'; Category: 'Nature'),
                                        (Id: 18; Title: 'Forest'; Category: 'Nature'),
                                        (Id: 19; Title: 'Ocean'; Category: 'Nature'),
                                        (Id: 20; Title: 'Colors'; Category: 'Noise'),
                                        (Id: 21; Title: 'Lighters'; Category: 'Nature'),
                                        (Id: 22; Title: 'Swirl'; Category: 'Nature'),
                                        (Id: 23; Title: 'Cyclon'; Category: 'Weather'),
                                        (Id: 24; Title: 'Flicker'; Category: 'Nature'),
                                        (Id: 25; Title: 'Pacifica'; Category: 'Nature'),
                                        (Id: 26; Title: 'Shadows'; Category: 'Nature'),
                                        (Id: 27; Title: 'Maze'; Category: 'Game'),
                                        (Id: 28; Title: 'Snake'; Category: 'Game'),
                                        (Id: 29; Title: 'Tetris'; Category: 'Game'),
                                        (Id: 30; Title: 'Arkanoid'; Category: 'Game'),
                                        (Id: 31; Title: 'Palette'; Category: 'Image'),
                                        (Id: 32; Title: 'Analyzer'; Category: 'Abstract'),
                                        (Id: 33; Title: 'Prizmata'; Category: 'Abstract'),
                                        (Id: 34; Title: 'Munch'; Category: 'Abstract'),
                                        (Id: 35; Title: 'Rain'; Category: 'Nature'),
                                        (Id: 36; Title: 'Fireplace'; Category: 'House'),
                                        (Id: 37; Title: 'Arrows'; Category: 'Abstract'),
                                        (Id: 38; Title: 'Images'; Category: 'Image'),
                                        (Id: 39; Title: 'Weather'; Category: 'Nature'),
                                        (Id: 40; Title: 'Life'; Category: 'Game'),
                                        (Id: 41; Title: 'Patterns'; Category: 'Abstract'),
                                        (Id: 42; Title: 'Rubik'; Category: 'Abstract'),
                                        (Id: 43; Title: 'Stars'; Category: 'Space'),
                                        (Id: 44; Title: 'Curtain'; Category: 'House'),
                                        (Id: 45; Title: 'Traffic'; Category: 'Abstract'),
                                        (Id: 46; Title: 'Slide'; Category: 'Abstract'),
                                        (Id: 47; Title: 'Dawn Alarm'; Category: 'Nature')
                                       );

type
  TLEDWeatherServerHelper = record helper for TLEDWeatherServer
    function ToString: string;
  end;

  TLEDCornerHelper = record helper for TLEDCorner
    function ToString: string;
  end;

  TLEDDirectionHelper = record helper for TLEDDirection
    function ToString: string;
  end;

implementation

uses
  FGX.Asserts, FGX.Log, SYstem.DateUtils;

{ TLEDCore }

procedure TLEDCore.ActivateText(const ALine: Integer);
begin

end;

procedure TLEDCore.Clear;
begin
  SendCommand('$5 1;');
end;

procedure TLEDCore.Connect;
begin
  if not FWifi.IsConnecting then
  begin
    FLiveStatus.SetValue(TLEDStatus.Connecting);
    DoStatusChanged;
    FWifi.Connect('PanelAP', '12341234');
  end;
end;

constructor TLEDCore.Create;
begin
  FClient := TIdUDPClient.Create;
  FClient.Host := '192.168.4.1';
  FClient.Port := 2390;
  FClient.ReceiveTimeout := 1000;

  FWifi := TfgWifiManager.Create;
  FWifi.OnConnected := WifiConnectedHandler;
  FWifi.OnDisconnected := WifiDisconnectedHandler;
  FWifi.OnUnavailable := WifiUnavailableHandler;

  FLiveStatus := TLiveData<TLEDStatus>.Create;
  FLiveBrightness := TLiveData<Byte>.Create;
  FLivePower := TLiveData<Boolean>.Create;

  FSettings := TObjectLiveData<TLEDSettings>.Create;
  FSettings.Value := TLEDSettings.Create(Self);
end;

destructor TLEDCore.Destroy;
begin
  FreeAndNil(FSettings);
  FreeAndNil(FLivePower);
  FreeAndNil(FLiveBrightness);
  FreeAndNil(FLiveStatus);
  FreeAndNil(FWifi);
  FreeAndNil(FClient);
  inherited;
end;

procedure TLEDCore.DoStatusChanged;
begin
  if Assigned(FOnStatusChanged) then
    FOnStatusChanged(FLiveStatus.Value);
end;

procedure TLEDCore.FillColor;
begin
  SendCommand('$5 2;');
end;

procedure TLEDCore.FillColor(const AColor: TColor);
begin
  SetColor(AColor);
  SendCommand('$5 2;');
end;

function TLEDCore.GetBooleanParam(const AParam: string): Boolean;
var
  Res: string;
  ParamIndex: Integer;
begin
  Res := SendCommand('$6 7|%s;', [AParam]);

  ParamIndex := Res.IndexOf(AParam + ':');
  if ParamIndex = -1 then
    Result := False
  else
  begin
    Res := Res.Substring(ParamIndex + 3, Res.Length - ParamIndex - 3 - 2);
    Result := StrToint(Res) = 1;
  end;
end;

function TLEDCore.GetBrightness: Byte;
begin
  Result := GetByteParam('BR');
end;

function TLEDCore.GetByteParam(const AParam: string): Byte;
var
  Res: string;
  ParamIndex: Integer;
begin
  Res := SendCommand('$6 7|CE|CC|CO|CK|NC|SC|C1|DC|DD|DI|NP|NT|NZ|NS|DW|OF;');
//  Res := SendCommand('$6 7|%s;', [AParam]);

  ParamIndex := Res.IndexOf(AParam + ':');
  if ParamIndex = -1 then
    Result := 0
  else
  begin
    Res := Res.Substring(ParamIndex + 3, Res.Length - ParamIndex - 3 - 2);
    Result := StrToint(Res);
  end;
end;

class function TLEDCore.GetInstance: TLEDCore;
begin
  if FInstance = nil then
    FInstance := TLEDCore.Create;
  Result := FInstance;
end;

function TLEDCore.GetIsClockOverEffect: Boolean;
begin
  Result := GetBooleanParam('UC');
end;

procedure TLEDCore.RequestSettings;
var
  Res: string;
  ParamIndex: Integer;
begin
  Res := SendCommand('$6 7|CE|CC|CO|CK|NC|SC|C1|DC|DD|DI|NP|NT|NZ|NS|DW|OF;');

  ParamIndex := Res.IndexOf('BR:');
  if ParamIndex = -1 then
//    Result := 255
  else
  begin
    Res := Res.Substring(ParamIndex + 3, Res.Length - ParamIndex - 3 - 2);
//    Result := StrToint(Res);
  end;
end;

function TLEDCore.GetSettings: TLEDSettings;
begin
  Result := FSettings.Value;
end;

function TLEDCore.GetSnapshow: TLEDSnapshot;
var
  Line: string;
  Colors: TArray<string>;
  Color: TAlphaColor;
  SepIdx: Integer;
  Size: TSize;
begin
  // $5 4 T N;
  // T - 0 - request row with number N;
  // T - 1 - request col with number N
  Size := Settings.Size;
  for var Y := 0 to Size.Width - 1 do
  begin
    Line := SendCommand('$5 4 0 %d;', [Y]);
    // $18 IR:0~000000 D4CCDE D4CCDE 000000 000000 000000 000000 000000 000000 00C800 00C800 00C800 000000 00C800 00C800 000000;
    SepIdx := Line.IndexOf('~') + 1;

    Line := Line.Substring(SepIdx, Line.Length - SepIdx - 2);
    Colors := Line.Split([' ']);
    if Length(Colors) = 0 then
      for var X := 0 to Size.Height - 1 do
        Result[X][Y] := TAlphaColorRec.Null
    else
      for var X := 0 to Length(Colors) - 1 do
      begin
        Color := StrToInt('$FF' + Colors[X]);
        Result[X][Size.Height - 1 - Y] := Color;
      end;
  end;
end;

function TLEDCore.GetText(const ALine: Integer): string;
begin

end;

procedure TLEDCore.GoToNextEffect;
begin
  SendCommand('$16 2;');
end;

procedure TLEDCore.GoToPreviousEffect;
begin
  SendCommand('$16 3;');
end;

function TLEDCore.IsConnected: Boolean;
begin
  Result := FClient.Connected;
end;

procedure TLEDCore.PressKey(const AKey: TLEDKey);
var
  KeyCode: Integer;
begin
  case AKey of
    TLEDKey.Up:
      KeyCode := 10;
    TLEDKey.Down:
      KeyCode := 12;
    TLEDKey.Left:
      KeyCode := 13;
    TLEDKey.Right:
      KeyCode := 11;
    TLEDKey.OK:
      KeyCode := 14;
  else
    KeyCode := 14;
  end;
  SendCommand('$3 %d;', [KeyCode]);
end;

procedure TLEDCore.SelectGame(const AGame: TLEDGame);
var
  GameCode: Integer;
begin
  case AGame of
    TLEDGame.Maze:
      GameCode := 1;
    TLEDGame.Snake:
      GameCode := 2;
    TLEDGame.Tetris:
      GameCode := 3;
    TLEDGame.Arcanoid:
      GameCode := 4;
  else
    GameCode := 4;
  end;
  SendCommand('$3 %d;', [GameCode]);
end;

function TLEDCore.SendCommand(const ACommand: string; const Args: array of const): string;
begin
  Result := SendCommand(Format(ACommand, Args));
end;

function TLEDCore.SendCommand(const ACommand: string): string;
begin
  try
    if FClient.Connected then
    begin
      try
        FClient.Send(ACommand);
        Result := FClient.ReceiveString(1000);
        TfgLog.Trace('App -> LED: "%s"', [ACommand]);
        TfgLog.Trace('App <- LED: "%s"', [Result]);
      except on E: Exception do
        FClient.Disconnect;
      end;
    end;
  except on E: Exception do
  end;
end;

procedure TLEDCore.SetBlackScreen;
begin
  SendCommand('$14 0;');
end;

procedure TLEDCore.SetBrightness(const AValue: Byte);
begin
  TfgAssert.InRange(AValue, 0, 255);

  SendCommand('$4 0 %d;', [AValue]);
end;

procedure TLEDCore.SetClockOverEffect(const AValue: Boolean);
begin
  if AValue then
    SendCommand('$19 1 1;')
  else
    SendCommand('$19 1 0;');
end;

procedure TLEDCore.SetColor(const AColor: TAlphaColor);
begin
  SendCommand('$5 0 %s;', [IntToHex(AColor).Substring(2)]);
end;

procedure TLEDCore.SetColorsScreen;
begin
  SendCommand('$14 2;');
end;

procedure TLEDCore.SetDateTime(const AValue: TDateTime);
var
  Value: string;
begin
  Value := FormatDateTime('yyyy mm dd hh nn', AValue);
  SendCommand('$19 8 %s;', [Value]);
end;

procedure TLEDCore.SetDayClock;
begin
  SendCommand('$14 4;');
end;

procedure TLEDCore.SetMode(const AMode: TLEDMode);
begin
  case AMode of
    TLEDMode.Demo:
      SendCommand('$16 1;');
    TLEDMode.Manual:
      SendCommand('$16 0;');
  end;
end;

procedure TLEDCore.SetNightClock;
begin
  SendCommand('$14 3;');
end;

procedure TLEDCore.SetNightLights;
begin
  SendCommand('$14 5;');
end;

procedure TLEDCore.SetEffect(const AEffectId: Integer);
begin
  SendCommand('$8 0 %d;', [AEffectId]);
end;

procedure TLEDCore.SetEffectParam1(const AEffectId: Integer; const AValue: string);
begin
  SendCommand('$8 1 %d %s;', [AEffectId, AValue]);
end;

procedure TLEDCore.SetEffectParam2(const AEffectId: Integer; const AValue: string);
begin
  SendCommand('$8 3 %d %s;', [AEffectId, AValue]);
end;

function TLEDCore.SetEnabledTextMode(const AValue: Boolean): string;
begin
  if AValue then
    SendCommand('$13 18 1;')
  else
    SendCommand('$13 18 0;');
end;

procedure TLEDCore.SetOnConnected(const Value: TNotifyEvent);
begin
  FClient.OnConnected := Value;
end;

procedure TLEDCore.SetOnDisconnected(const Value: TNotifyEvent);
begin
  FClient.OnDisconnected := Value;
end;

procedure TLEDCore.SetPixel(const APoint: TPoint; const AColor: TColor);
begin
  SetColor(AColor);
  SetPixel(APoint);
end;

procedure TLEDCore.SetTemperatureUnits(const AUnits: TLEDWeatherUnits);
begin
  SendCommand('$12 2 %d;', [Integer(AUnits)]);
end;

procedure TLEDCore.SetText(const AText: string);
begin
  SendCommand('$6 14|%s;', [AText]);
end;

procedure TLEDCore.SetWeatherServer(const AServer: TLEDWeatherServer);
begin
  SendCommand('$12 3 %d;', [Integer(AServer)]);
end;

procedure TLEDCore.SetWeatherUpdateInterval(const AIntervalMin: Integer);
begin
//  case FSettings.Value.WeatherService of
//    TLEDWeatherServer.YandexWeather:
//      SendCommand('$12 5 %d Yandex;', [AIntervalMin]);
//    TLEDWeatherServer.OpenWeatherMap:
//      SendCommand('$12 5 %d C2;', [AIntervalMin]);
//  end;
end;

procedure TLEDCore.SetWhiteScreen;
begin
 SendCommand('$14 1;');
end;

procedure TLEDCore.SetPixel(const APoint: TPoint);
begin
  SendCommand('$5 3 %d %d;', [APoint.X, APoint.Y]);
end;

procedure TLEDCore.SwitchPower;
begin
  SendCommand('$1 2;');
  FLivePower.Value := not FLivePower.Value;
end;

procedure TLEDCore.TurnOff;
begin
  SendCommand('$1 0;');
  FLivePower.Value := False;
end;

procedure TLEDCore.TurnOn;
begin
  SendCommand('$1 1;');
  FLivePower.Value := True;
end;

procedure TLEDCore.WifiConnectedHandler(Sender: TObject);
begin
  FClient.Connect;
  FLiveStatus.SetValue(TLEDStatus.Connected);
  GetSettings;
  DoStatusChanged;
end;

procedure TLEDCore.WifiDisconnectedHandler(Sender: TObject);
begin
  FClient.Disconnect;
  FLiveStatus.SetValue(TLEDStatus.Disconnected);
  DoStatusChanged;
end;

procedure TLEDCore.WifiUnavailableHandler(Sender: TObject);
begin
  FLiveStatus.SetValue(TLEDStatus.DeviceWasNotFound);
  DoStatusChanged;
end;

{ TLEDCornerHelper }

function TLEDCornerHelper.ToString: string;
begin
  case Self of
    TLEDCorner.TopLeft: Result := 'Top Left';
    TLEDCorner.TopRight: Result := 'Top Right';
    TLEDCorner.BottomLeft: Result := 'Bottom Left';
    TLEDCorner.BottomRight: Result := 'Bottom Right';
  end;
end;

{ TLEDDirectionHelper }

function TLEDDirectionHelper.ToString: string;
begin
  case Self of
    TLEDDirection.Top: Result := 'Top';
    TLEDDirection.Bottom: Result := 'Bottom';
    TLEDDirection.Right: Result := 'Right';
    TLEDDirection.Left: Result := 'Left';
  end;
end;

{ TLEDSettings }

procedure TLEDSettings.Changed;
begin
  FOwner.LiveSettings.Value := Self;
end;

constructor TLEDSettings.Create(const ALED: TLEDCore);
begin
  FOwner := ALED;
  DeviceName := 'LED Bag';
  Size := TSize.Create(16, 16);
  ConnectorCorner := TLEDCorner.BottomRight;
  Direction := TLEDDirection.Top;
  APName := 'APPanel';
  APPassword := '12341234';
  WeatherService := TLEDWeatherServer.YandexWeather;
  WeatherUpdateInterval := 15;
end;

destructor TLEDSettings.Destroy;
begin
  inherited;
end;

procedure TLEDSettings.SetAPName(const Value: string);
begin
  FAPName := Value;
  Changed;
end;

procedure TLEDSettings.SetAPPassword(const Value: string);
begin
  FAPPassword := Value;
  Changed;
end;

procedure TLEDSettings.SetConnectorCorner(const Value: TLEDCorner);
begin
  FConnectorCorner := Value;
  Changed;
end;

procedure TLEDSettings.SetDeviceName(const Value: string);
begin
  FDeviceName := Value;
  Changed;
end;

procedure TLEDSettings.SetDirection(const Value: TLEDDirection);
begin
  FDirection := Value;
  Changed;
end;

procedure TLEDSettings.SetSize(const Value: TSize);
begin
  FSize := Value;
  Changed;
end;

procedure TLEDSettings.SetWeatherService(const Value: TLEDWeatherServer);
begin
  FWeatherService := Value;
  Changed;
end;

procedure TLEDSettings.SetWeatherUnits(const Value: TLEDWeatherUnits);
begin
  FWeatherUnits := Value;
  Changed;
end;

procedure TLEDSettings.SetWeatherUpdateInterval(const Value: Integer);
begin
  FWeatherUpdateInterval := Value;
  Changed;
end;

{ TLEDWeatherServerHelper }

function TLEDWeatherServerHelper.ToString: string;
begin
  case Self of
    TLEDWeatherServer.Disabled: Result := 'Disabled';
    TLEDWeatherServer.YandexWeather: Result := 'Yandex Weather';
    TLEDWeatherServer.OpenWeatherMap: Result := 'Open Weather Map';
  end;
end;

end.

