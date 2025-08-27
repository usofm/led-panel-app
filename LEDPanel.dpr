{*********************************************************************
 *
 * Copyright © 2024, Brovin Yaroslav
 * All rights reserved
 *
 * Author: Brovin Y.D.
 * E-mail: y.brovin@gmail.com
 *
 *********************************************************************}

program LEDPanel;

uses
  FGX.Application,
  FGX.Forms,
  Form.Main in 'Form.Main.pas' {FormMain: TfgForm},
  LEDPanel.API in 'LEDPanel.API.pas',
  Assets.Consts in 'Assets.Consts.pas',
  FGX.Wifi in 'FGX.Wifi.pas',
  Control.TrackBar.Brightness in 'Controls\Control.TrackBar.Brightness.pas' {FrameBrigthnessTrackbar: TfgFrame},
  Arch.LiveData in 'Arch\Arch.LiveData.pas',
  Widget in 'Widgets\Widget.pas' {FrameWidget: TfgFrame},
  Widget.Brightness in 'Widgets\Widget.Brightness.pas' {FrameBrightness: TfgFrame},
  Widget.DemoMode in 'Widgets\Widget.DemoMode.pas' {WidgetDemo: TfgFrame},
  Widget.Clock in 'Widgets\Widget.Clock.pas' {WidgetQuickClock: TfgFrame},
  Widget.CardQuickSwitch in 'Widgets\Widget.CardQuickSwitch.pas' {WidgetCardQuickSwitch: TfgFrame},
  Widget.GamePreview in 'Widgets\Widget.GamePreview.pas' {WidgetGamePreview: TfgFrame},
  Control.BottomNavigation in 'Controls\Control.BottomNavigation.pas' {FrameBottomNavigation: TfgFrame},
  M3.Chip in 'Material Design\M3.Chip.pas' {FrameChip: TfgFrame},
  M3.Chips in 'Material Design\M3.Chips.pas' {FrameChips: TfgFrame},
  M3.NavigationBar.Button in 'Material Design\M3.NavigationBar.Button.pas' {FrameNavigationBarButton: TfgFrame},
  M3.NavigationBar in 'Material Design\M3.NavigationBar.pas' {FrameNavigationBar: TfgFrame},
  M3.Trackbar in 'Material Design\M3.Trackbar.pas' {FrameTrackBar: TfgFrame},
  Control.Toolbar.Painter in 'Controls\Control.Toolbar.Painter.pas' {FramePainterToolbar: TfgFrame},
  Control.ColorPanel.Painter in 'Controls\Control.ColorPanel.Painter.pas' {FrameColorPanel: TfgFrame},
  Widget.Text in 'Widgets\Widget.Text.pas' {WidgetText: TfgFrame},
  Control.Trackbar.Contrast in 'Controls\Control.Trackbar.Contrast.pas' {FrameTrackbarContrast: TfgFrame},
  Control.Trackbar.Speed in 'Controls\Control.Trackbar.Speed.pas' {FrameTrackbarSpeed: TfgFrame},
  Arch.Navigation in 'Arch\Arch.Navigation.pas',
  Dialog.Basic in 'Dialogs\Dialog.Basic.pas' {DialogBasic: TfgForm},
  Dialog.Effect.Settings in 'Dialogs\Dialog.Effect.Settings.pas',
  Dialog.FullScreen in 'Dialogs\Dialog.FullScreen.pas' {DialogFullScreen: TfgForm},
  Dialog.InputBox in 'Dialogs\Dialog.InputBox.pas' {DialogInputBox: TfgForm},
  Dialog.MatrixSize in 'Dialogs\Dialog.MatrixSize.pas' {DialogMatrixSize: TfgForm},
  Dialog.SingleChoise in 'Dialogs\Dialog.SingleChoise.pas' {DialogSingleChoise: TfgForm},
  Fragment.Dashboard in 'Fragments\Fragment.Dashboard.pas' {FragmentDashboard},
  Fragment.Effect in 'Fragments\Fragment.Effect.pas' {FragmentEffect: TfgFrame},
  Fragment.Effects in 'Fragments\Fragment.Effects.pas' {FragmentEffects: TfgFrame},
  Fragment.Games in 'Fragments\Fragment.Games.pas' {FragmentGames: TfgFrame},
  Fragment.Painter in 'Fragments\Fragment.Painter.pas' {FragmentPainter: TfgFrame},
  Fragment.Settings in 'Fragments\Fragment.Settings.pas' {FragmentSettings: TfgFrame},
  Widget.Effects in 'Widgets\Widget.Effects.pas' {WidgetEffects: TfgFrame},
  Widget.Games in 'Widgets\Widget.Games.pas' {WidgetGames: TfgFrame},
  Widget.Weather in 'Widgets\Widget.Weather.pas' {WidgetWeather: TfgFrame};

{$R *.res}

begin
  TNavigation.Instance.RegisterFragment(TFragmentEffects)
    .AddAction(TFragmentEffect);

  TNavigation.Instance.RegisterFragment(TFragmentEffect)
    .AddAction(TDialogEffectSettings, TTransitionEffect.ModalShow, TTransitionEffect.ModalHide);

  TNavigation.Instance.RegisterFragment(TDialogEffectSettings);

  TNavigation.Instance.RegisterFragment(TFragmentSettings)
    .AddAction(TDialogMatrixSize, TTransitionEffect.ModalShow, TTransitionEffect.ModalHide);

  TNavigation.Instance.RegisterFragment(TDialogMatrixSize);

  TNavigation.Instance.RegisterFragment(TFragmentDashboard)
    .AddAction(TFragmentEffect);

  Application.Initialize;
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
