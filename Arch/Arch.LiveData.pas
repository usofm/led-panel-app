{*********************************************************************
 *
 * Copyright © 2024, Brovin Yaroslav
 * All rights reserved
 *
 * Author: Brovin Y.D.
 * E-mail: y.brovin@gmail.com
 *
 *********************************************************************}

unit Arch.LiveData;

{$SCOPEDENUMS ON}

interface

uses
  System.Generics.Collections, System.Classes;

type
  TLiveData<T> = class;

  IObserver<T> = interface
    procedure OnChanged(const AValue: T);
  end;

  TObserverWrapper<T> = class
  private
    FObserver: IObserver<T>;
    FLiveData: TLiveData<T>;
    FIsActive: Boolean;
    FLastVersion: Integer;
  protected
    procedure ActiveStateChanged(const NewActive: Boolean);
  public
    constructor Create(const AObserver: IObserver<T>; const ALiveData: TLiveData<T>);
    destructor Destroy; override;

    function ShouldBeActive: Boolean; virtual;

    property IsActive: Boolean read FIsActive;
    property LastVersion: Integer read FLastVersion;
    property Observer: IObserver<T> read FObserver;
  end;

  TLiveData<T> = class
  private type
    TOptional<TValue> = record
      Value: TValue;
      IsEmpty: Boolean;
      constructor Create(const AValue: TValue);
      class function Empty: TOptional<TValue>; static;
    end;
  private
    FData: TOptional<T>;
    FPendingData: TOptional<T>;
    FVersion: Integer;
    FNotifing: Boolean;
    FActiveCount: Integer;
    FObservers: TObjectDictionary<IObserver<T>, TObserverWrapper<T>>;
  protected
    procedure OnActive; virtual;
    procedure OnInactive; virtual;
    procedure ConsiderNotify(const AObserverWrapper: TObserverWrapper<T>);
    procedure Notify(const AInitiator: TObserverWrapper<T> = nil); virtual;
  public
    constructor Create;
    destructor Destroy; override;
    procedure PostValue(const AValue: T);
    procedure SetValue(const AValue: T);
    function GetValue: T;

    { Observers }
    function HasObservers: Boolean;
    procedure Observe(const AObserver: IObserver<T>);
    procedure RemoveObserver(const AObserver: IObserver<T>);
  public
    property Value: T read GetValue write SetValue;
    property Version: Integer read FVersion;
  end;

  TObjectLiveData<T: class> = class(TLiveData<T>)
  private
    FOwnObject: Boolean;
  public
    constructor Create(const AOwnObject: Boolean = True);
    destructor Destroy; override;
  end;

  TViewModel = class end;

implementation

uses
  System.SysUtils;

{ TLiveData<T> }

procedure TLiveData<T>.ConsiderNotify(const AObserverWrapper: TObserverWrapper<T>);
begin
  if not AObserverWrapper.IsActive then
    Exit;

  // Check latest state b4 dispatch. Maybe it changed state but we didn't get the event yet.
  //
  // we still first check observer.active to keep it as the entrance for events. So even if
  // the observer moved to an active state, if we've not received that event, we better not
  // notify for a more predictable notification order.
  if not AObserverWrapper.ShouldBeActive then
  begin
    AObserverWrapper.ActiveStateChanged(False);
    Exit;
  end;

  if AObserverWrapper.LastVersion >= FVersion then
    Exit;

  AObserverWrapper.FLastVersion := FVersion;
  AObserverWrapper.Observer.onChanged(Value);
end;

constructor TLiveData<T>.Create;
begin
  FObservers := TObjectDictionary<IObserver<T>, TObserverWrapper<T>>.Create([doOwnsValues]);
  FVersion := -1;
  FActiveCount := 0;
end;

destructor TLiveData<T>.Destroy;
begin
  FreeAndNil(FObservers);
  inherited;
end;

function TLiveData<T>.GetValue: T;
begin
  Result := FData.Value;
end;

function TLiveData<T>.HasObservers: Boolean;
begin
  Result := FObservers.Count > 0;
end;

procedure TLiveData<T>.Notify(const AInitiator: TObserverWrapper<T>);
begin
  if FNotifing then
    Exit;

  FNotifing := True;
  try
    if AInitiator = nil then
      for var Observer in FObservers.Values do
        ConsiderNotify(Observer)
    else
      ConsiderNotify(AInitiator);
  finally
    FNotifing := False;
  end;
end;

procedure TLiveData<T>.Observe(const AObserver: IObserver<T>);
begin
  FObservers.Add(AObserver, TObserverWrapper<T>.Create(AObserver, Self));
end;

procedure TLiveData<T>.OnActive;
begin
end;

procedure TLiveData<T>.OnInactive;
begin
end;

procedure TLiveData<T>.PostValue(const AValue: T);
begin
  TMonitor.Enter(Self);
  try
    FPendingData := TOptional<T>.Create(AValue);
  finally
    TMonitor.Exit(Self);
  end;
  TThread.ForceQueue(nil, procedure
                          begin
                            TMonitor.Enter(Self);
                            try
                              SetValue(FPendingData.Value);
                              FPendingData := TOptional<T>.Empty;
                            finally
                              TMonitor.Exit(Self);
                            end;
                          end);
end;

procedure TLiveData<T>.RemoveObserver(const AObserver: IObserver<T>);
begin
  FObservers.Remove(AObserver);
end;

procedure TLiveData<T>.SetValue(const AValue: T);
begin
  Inc(FVersion);
  FData := TOptional<T>.Create(AValue);
  Notify;
end;

{ TObserverWrapper<T> }

procedure TObserverWrapper<T>.ActiveStateChanged(const NewActive: Boolean);
var
  WasInactive: Boolean;
begin
  if NewActive = IsActive then
    Exit;

  // immediately set active state, so we'd never dispatch anything to inactive owner
  FIsActive := NewActive;
  WasInactive := FLiveData.FActiveCount = 0;
  if FIsActive then
    FLiveData.FActiveCount := FLiveData.FActiveCount + 1
  else
    FLiveData.FActiveCount := FLiveData.FActiveCount - 1;
  if WasInactive and FIsActive then
    FLiveData.OnActive;

  if (FLiveData.FActiveCount = 0) and not IsActive then
    FLiveData.OnInactive;

  if IsActive then
    FLiveData.Notify(Self);
end;

constructor TObserverWrapper<T>.Create(const AObserver: IObserver<T>; const ALiveData: TLiveData<T>);
begin
  FObserver := AObserver;
  FLastVersion := -1;
  FLiveData := ALiveData;
  FIsActive := True;
end;

destructor TObserverWrapper<T>.Destroy;
begin
  FLiveData := nil;
  FObserver := nil;
  inherited;
end;

function TObserverWrapper<T>.ShouldBeActive: Boolean;
begin
  Result := True;
end;

{ TLiveData<T>.TOptional<TValue> }

constructor TLiveData<T>.TOptional<TValue>.Create(const AValue: TValue);
begin
  Value := AValue;
  IsEmpty := False;
end;

class function TLiveData<T>.TOptional<TValue>.Empty: TOptional<TValue>;
begin
  Result.IsEmpty := True;
end;

{ TObjectLiveData<T> }

constructor TObjectLiveData<T>.Create(const AOwnObject: Boolean);
begin
  inherited Create;
  FOwnObject := AOwnObject;
end;

destructor TObjectLiveData<T>.Destroy;
begin
  if FOwnObject and (Value <> nil) then
    Value.Free;

  inherited;
end;

end.
