unit Form.Main;

interface

{$SCOPEDENUMS ON}

uses
  System.Types, System.Classes, FGX.Forms, FGX.Forms.Types, FGX.Controls, FGX.Controls.Types, FGX.Layout, 
  FGX.Layout.Types, FGX.Button.Types, FGX.Button, LEDPanel.API, FGX.Frames, FGX.PageControl, Fragment.Effects,
  FGX.VirtualPagerLayout, FGX.PagerLayout, FGX.CardPanel, Fragment.Dashboard, FGX.StaticLabel, Control.BottomNavigation,
  M3.NavigationBar, Fragment.Painter, Widget, Fragment.Games, Control.TrackBar.Brightness, Control.Toolbar.Painter,
  Control.ColorPanel.Painter, Arch.LiveData, Fragment.Settings;

type
  TFormMain = class(TfgForm, IObserver<TLEDStatus>)
    plPages: TfgPagerLayout;
    FrameDashboard: TFragmentDashboard;
    cpNavBar: TfgCardPanel;
    btnDeviceStatus: TfgButton;
    fgLayout2: TfgLayout;
    FrameEffectsGallery: TFragmentEffects;
    BottomNavigation: TFrameBottomNavigation;
    FramePainter: TFragmentPainter;
    FrameGames: TFragmentGames;
    btnNavBack: TfgButton;
    FragmentSettings1: TFragmentSettings;
    procedure fgFormSafeAreaChanged(Sender: TObject; const AScreenInsets: TRectF);
    procedure btnDeviceStatusTap(Sender: TObject);
    procedure FrameDashboardWidgetTetrisTap(Sender: TObject);
    procedure btnNavBackTap(Sender: TObject);
  private
    FLED: TLEDCore;
    procedure ScreenChanged(Sender: TObject; const AButtonIndex: Integer);
    procedure NavigateHandler;
    { IObserver<TLEDStatus> }
    procedure OnChanged(const AValue: TLEDStatus); overload;
  public
    constructor Create(AOwner: TComponent); override;
  end;

var
  FormMain: TFormMain;

implementation

{$R *.xfm}

uses
  System.SysUtils, FGX.Application, FGX.Dialogs, FGX.Log, Assets.Consts, FGX.Animation, FGX.Toasts, FGX.Assets,
  Control.Trackbar.Contrast, Arch.Navigation;

procedure TFormMain.btnNavBackTap(Sender: TObject);
begin
  TNavigation.Instance.Back;
end;

constructor TFormMain.Create(AOwner: TComponent);
begin
  inherited;
  FLED := TLEDCore.Instance;
  FLED.LiveStatus.Observe(Self);
  FrameEffectsGallery.FLED := FLED;
  FrameDashboard.LED := FLED;
  FramePainter.FLED := FLED;
  BottomNavigation.OnActiveButtonChanged := ScreenChanged;
  TNavigation.Instance.OnNavigate := NavigateHandler;
end;

procedure TFormMain.btnDeviceStatusTap(Sender: TObject);
begin
  FLED.Connect;
end;

procedure TFormMain.fgFormSafeAreaChanged(Sender: TObject; const AScreenInsets: TRectF);
begin
  cpNavBar.Padding.Top := AScreenInsets.Top;
end;

procedure TFormMain.FrameDashboardWidgetTetrisTap(Sender: TObject);
var
  Game: TLEDGame;
begin
  Game := TLEDGame(TfgControl(Sender).Tag);
  plPages.GoToPage(2);
end;

procedure TFormMain.NavigateHandler;
begin
  btnNavBack.Visible := TNavigation.Instance.CanBack;
end;

procedure TFormMain.OnChanged(const AValue: TLEDStatus);
var
  StatusColorName: TfgAssetName;
  StatusMessage: string;
begin
  case AValue of
    TLEDStatus.Disconnected:
    begin
      StatusColorName := R.Color.NAVIGATIONBAR_STATUS_DISCONNECTED;
      StatusMessage := 'Соединение с устройство потеряно.';
    end;
    TLEDStatus.Connecting:
      StatusColorName := R.Color.NAVIGATIONBAR_STATUS_CONNECTING;
    TLEDStatus.Connected:
    begin
      StatusColorName := R.Color.NAVIGATIONBAR_STATUS_CONNECTED;
      StatusMessage := 'Устройство подключено.';

      FrameDashboard.WidgetQuickClock1.swSwitch.IsChecked := FLED.IsClockOverEffect;
      FrameDashboard.FrameBrightness.tbBrigthness.Value := FLED.Brightness / 255;
    end;
    TLEDStatus.DeviceWasNotFound:
    begin
      StatusColorName := R.Color.NAVIGATIONBAR_STATUS_DISCONNECTED;
      StatusMessage := 'Устройство не обнаружено в сети. Не возможно подключиться.';
    end;
  end;
  btnDeviceStatus.Appearance.Icon.ColorName := StatusColorName;
  if not StatusMessage.IsEmpty then
    TfgToastFactory.Show(StatusMessage, TfgToastDuration.Long);
end;

procedure TFormMain.ScreenChanged(Sender: TObject; const AButtonIndex: Integer);
begin
  plPages.GoToPage(AButtonIndex);
end;

end.
