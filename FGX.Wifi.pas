{*********************************************************************
 *
 * Copyright © 2024, Brovin Yaroslav
 * All rights reserved
 *
 * Author: Brovin Y.D.
 * E-mail: y.brovin@gmail.com
 *
 *********************************************************************}

unit FGX.Wifi;

{$SCOPEDENUMS ON}

interface

uses
  Java.Bridge, Android.Api.Network, Android.Api.FGX.Core, System.Classes;

type
  TfgAndroidNetworkListener = class;

  TfgWifiManager = class
  private
    FWifiManager: JWifiManager;
    FConnectivityManager: JConnectivityManager;
    FCallback: JConnectivityManager_NetworkCallback;
    FListener: JNetworkListener;
    FIsConnecting: Boolean;
    { Events }
    FOnConnected: TNotifyEvent;
    FOnDisconnected: TNotifyEvent;
    FOnUnavailable: TNotifyEvent;
  protected
    function TryFindConfiguration(const ASSID: string; out AConfig: JWifiConfiguration): Boolean;

    procedure DoConnected(const ANetwork: JNetwork);
    procedure DoDisconnected(const ANetwork: JNetwork);
    procedure DoUnavailable;
  public
    constructor Create;

    procedure Connect(const ASSID: string; const APassword: string);
  public
    property IsConnecting: Boolean read FIsConnecting;
    property OnConnected: TNotifyEvent read FOnConnected write FOnConnected;
    property OnDisconnected: TNotifyEvent read FOnDisconnected write FOnDisconnected;
    property OnUnavailable: TNotifyEvent read FOnUnavailable write FOnUnavailable;
  end;

  TfgAndroidNetworkListener =  class(TJavaLocal, JNetworkListener)
  protected
    FWifiManager: TfgWifiManager;
  public
    constructor Create(const AManager: TfgWifiManager);

    { JNetworkListener }
    procedure onAvailable(const network: JNetwork);
    procedure onBlockedStatusChanged(const AArg0: JNetwork; const AArg1: Boolean);
    procedure onCapabilitiesChanged(const AArg0: JNetwork; const AArg1: JNetworkCapabilities);
    procedure onLosing(const AArg0: JNetwork; const AArg1: Integer);
    procedure onLost(const network: JNetwork);
    procedure onNetworkResumed(const AArg0: JNetwork);
    procedure onNetworkSuspended(const AArg0: JNetwork);
    procedure onPreCheck(const AArg0: JNetwork);
    procedure onUnavailable;
  end;

implementation

uses
  FGX.Helpers.Android, Android.Api.ActivityAndView, Android.Api.JavaTypes, FGX.Log, System.Net.Socket;

{ TfgWifiManager }

procedure TfgWifiManager.Connect(const ASSID: string; const APassword: string);
var
  Specifier: JNetworkSpecifier;
  Request: JNetworkRequest;
begin
  FIsConnecting := True;
  Specifier := TJWifiNetworkSpecifier_Builder.Create
                                             .setSsid(TJString.Create(ASSID))
                                             .setWpa2Passphrase(TJString.Create(APassword))
                                             .build;

  Request := TJNetworkRequest_Builder.Create
                                     .addTransportType(TJNetworkCapabilities.TRANSPORT_WIFI)
                                     .setNetworkSpecifier(Specifier)
                                     .removeCapability(TJNetworkCapabilities.NET_CAPABILITY_INTERNET)
                                     .removeCapability(TJNetworkCapabilities.NET_CAPABILITY_TRUSTED)
                                     .build;

  FConnectivityManager.requestNetwork(request, FCallback);
end;

constructor TfgWifiManager.Create;
var
  ServiceObject: JObject;
begin
  ServiceObject := TfgAndroidHelper.Context.getSystemService(TJContext.WIFI_SERVICE);
  if ServiceObject <> nil then
    FWifiManager := TJWifiManager.Wrap(ServiceObject);

  ServiceObject := TfgAndroidHelper.Context.getSystemService(TJContext.CONNECTIVITY_SERVICE);
  FConnectivityManager := TJConnectivityManager.Wrap(ServiceObject);

  FListener := TfgAndroidNetworkListener.Create(Self);
  FCallback := TJNativeNetworkCallback.Create(FListener);
end;

procedure TfgWifiManager.DoConnected(const ANetwork: JNetwork);
begin
  if not FConnectivityManager.bindProcessToNetwork(ANetwork) then
    TfgLog.Warning('Cannot bind process to network');

  TThread.Synchronize(nil, procedure begin
    if Assigned(FOnConnected) then
      FOnConnected(Self);
  end);
end;

procedure TfgWifiManager.DoDisconnected(const ANetwork: JNetwork);
begin
  FIsConnecting := False;

  TThread.Synchronize(nil, procedure begin
    if Assigned(FOnDisconnected) then
      FOnDisconnected(Self);
  end);
end;

procedure TfgWifiManager.DoUnavailable;
begin
  FIsConnecting := False;

  TThread.Synchronize(nil, procedure begin
    if Assigned(FOnUnavailable) then
      FOnUnavailable(Self);
  end);
end;

function TfgWifiManager.TryFindConfiguration(const ASSID: string; out AConfig: JWifiConfiguration): Boolean;
var
  Networks: JList;
  I: Integer;
  Config: JWifiConfiguration; // List<WifiConfiguration>
begin
  Networks := FWifiManager.getConfiguredNetworks;
  for I := 0 to Networks.size - 1 do
  begin
    Config := TJWifiConfiguration.Wrap(Networks.get(I));
    TfgLog.trace(Config.SSID.ToDelphiString);
    if Config.SSID.ToDelphiString = ASSID then
    begin
      AConfig := Config;
      Exit(True);
    end;
  end;
  Exit(False);
end;

{ TfgAndroidNetworkListener }

constructor TfgAndroidNetworkListener.Create(const AManager: TfgWifiManager);
begin
  inherited Create;
  FWifiManager := AManager;
end;

procedure TfgAndroidNetworkListener.onAvailable(const network: JNetwork);
begin
  // Соединение установлено
  FWifiManager.DoConnected(network);
end;

procedure TfgAndroidNetworkListener.onBlockedStatusChanged(const AArg0: JNetwork; const AArg1: Boolean);
begin
end;

procedure TfgAndroidNetworkListener.onCapabilitiesChanged(const AArg0: JNetwork; const AArg1: JNetworkCapabilities);
begin
end;

procedure TfgAndroidNetworkListener.onLosing(const AArg0: JNetwork; const AArg1: Integer);
begin
end;

procedure TfgAndroidNetworkListener.onLost(const network: JNetwork);
begin
  // Соединение потеряно
  FWifiManager.DoDisconnected(network);
end;

procedure TfgAndroidNetworkListener.onNetworkResumed(const AArg0: JNetwork);
begin
end;

procedure TfgAndroidNetworkListener.onNetworkSuspended(const AArg0: JNetwork);
begin
end;

procedure TfgAndroidNetworkListener.onPreCheck(const AArg0: JNetwork);
begin
end;

procedure TfgAndroidNetworkListener.onUnavailable;
begin
  TThread.Synchronize(nil, procedure begin
    // Нет доступный сетей для подключения
    FWifiManager.DoUnavailable;
  end);
end;

end.
