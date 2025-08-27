{*********************************************************************
 *
 * Copyright © 2024, Brovin Yaroslav
 * All rights reserved
 *
 * Author: Brovin Y.D.
 * E-mail: y.brovin@gmail.com
 *
 *********************************************************************}

unit Arch.Navigation;

{$SCOPEDENUMS ON}

interface

uses
  System.Generics.Collections, FGX.Controls, FGX.Forms;

type
  TTransitionEffect = (SlideFromDown, SlideToDown, ModalShow, ModalHide);

  TNavAction = class
    DestinationId: string;
    Enter: TTransitionEffect;
    Exit: TTransitionEffect;
    constructor Create(const ADestinationFragmentId: string); overload;
    constructor Create(const ADestinationFragmentId: string; const AEnter, AExit: TTransitionEffect); overload;
  end;

  TFragment = class
  private
    FId: string;
    FFragmentClass: TfgControlClass;
    FActions: TDictionary<string, TNavAction>;
  public
    constructor Create(const AID: string; const AFragmentClass: TfgControlClass);
    destructor Destroy; override;
    procedure AddAction(const AId: string; const AAction: TNavAction); overload;
    procedure AddAction(const AFragmentClass: TfgControlClass); overload;
    procedure AddAction(const AFragmentClass: TfgControlClass; const AEnter, AExit: TTransitionEffect); overload;
  end;

  TNavigateEvent = procedure of object;

  TNavigationController = record
  private const
    OneActionException = 'This method can be used if there is only one action.';
  private
    FFragment: TFragment;
    procedure PassArguments(const AInstance: TObject; const AArguments: array of const);
  public
    constructor Create(const AFragment: TFragment);

    // Для фрагментов, встраиваемых в контейнер
    procedure Navigate(const AHost: TfgControl; const AActionId: string; const AArguments: array of const); overload;
    procedure Navigate(const AHost: TfgControl; const AArguments: array of const); overload;
    procedure Navigate(const AHost: TfgControl; const AActionId: string); overload;
    procedure Navigate(const AHost: TfgControl); overload;
    procedure Navigate(const AHost: TfgControl; const AFragmentClass: TfgControlClass; const AArguments: array of const); overload;
    procedure Navigate(const AHost: TfgControl; const AFragmentClass: TfgControlClass); overload;
    // Для диалогов, без контейнера, куда надо встраивать
    procedure Navigate(const AActionId: string; const AArguments: array of const); overload;
    procedure Navigate(const AArguments: array of const); overload;
    procedure Navigate(const AActionId: string); overload;
    procedure Navigate; overload;
    procedure Navigate(const AFragmentClass: TfgControlClass; const AArguments: array of const); overload;
    procedure Navigate(const AFragmentClass: TfgControlClass); overload;
  end;

  TNavigation = class
  public type
    TNavInfo = record
      DestFragment: TfgControl;
      Action: TNavAction;
    end;
  private
    class var FInstance: TNavigation;
  private
    FStack: TStack<TNavInfo>;
    FFragments: TDictionary<string, TFragment>;
    FOnNavigate: TNavigateEvent;
    class function GetInstance: TNavigation; static;
    procedure StackNotifyHandler(Sender: TObject; const Item: TNavInfo; Action: TCollectionNotification);
  protected
    procedure DoNavigate; virtual;
    function GetFragment(const AFragmentID: string): TFragment;
  public
    constructor Create;
    destructor Destroy; override;
    class destructor DestroyInstance;

    function CanBack: Boolean;
    function Back: Boolean;

    function RegisterFragment(const AFragmentID: string; const AFragmentClass: TfgControlClass): TFragment; overload;
    function RegisterFragment(const AFragmentClass: TfgControlClass): TFragment; overload;

    function NavigationController(const AControl: TfgControl): TNavigationController; overload;
    function NavigationController(const AFragmentClass: TfgControlClass): TNavigationController; overload;
    function NavigationController(const AFragmentID: string): TNavigationController; overload;

    class property Instance: TNavigation read GetInstance;
    property OnNavigate: TNavigateEvent read FOnNavigate write FOnNavigate;
  end;

  InputAttribute = class(TCustomAttribute)
  private
    FName: string;
  public
    constructor Create; overload;
    constructor Create(const S: string); overload;
    property Name: string read FName;
  end;

implementation

uses
  System.SysUtils, FGX.Animation.Templates, FGX.Animation.Helpers, FGX.Animation.Types, FGX.Animation, FGX.Asserts,
  System.Rtti;

{ TNavigation }

function TNavigation.Back: Boolean;
var
  NavInfo: TNavInfo;
  Params: TfgFadeAnimationParams;
begin
  Result := CanBack;
  if Result then
  begin
    NavInfo := FStack.Pop;
    case NavInfo.Action.Exit of
      TTransitionEffect.SlideFromDown: ;
      TTransitionEffect.SlideToDown:
      begin
        Params := TfgFadeAnimationParams.Default
                                        .AddOption(TfgAnimationOption.ReleaseControlOnFinish);
        NavInfo.DestFragment.FadeOutToTop(Params);
      end;
      TTransitionEffect.ModalShow: ;
      TTransitionEffect.ModalHide:
      begin
        TfgAnimationHelper.HideModalForm(NavInfo.DestFragment, [TfgAnimationOption.ReleaseControlOnFinish]);
      end;
    end;
  end;
end;

function TNavigation.CanBack: Boolean;
begin
  Result := FStack.Count > 0;
end;

constructor TNavigation.Create;
begin
  inherited;
  FFragments := TDictionary<string, TFragment>.Create;
  FStack := TStack<TNavInfo>.Create;
  FStack.OnNotify := StackNotifyHandler;
end;

class destructor TNavigation.DestroyInstance;
begin
  FreeAndNil(FInstance);
end;

procedure TNavigation.DoNavigate;
begin
  if Assigned(FOnNavigate) then
    FOnNavigate();
end;

function TNavigation.GetFragment(const AFragmentID: string): TFragment;
begin
  Result := FFragments[AFragmentID];
end;

destructor TNavigation.Destroy;
begin
  FreeAndNil(FStack);
  FreeAndNil(FFragments);
  inherited;
end;

class function TNavigation.GetInstance: TNavigation;
begin
  if FInstance = nil then
    FInstance := TNavigation.Create;

  Result := FInstance;
end;

function TNavigation.NavigationController(const AFragmentID: string): TNavigationController;
begin
  Result := TNavigationController.Create(GetFragment(AFragmentID));
end;

function TNavigation.NavigationController(const AFragmentClass: TfgControlClass): TNavigationController;
begin
  Result := NavigationController(AFragmentClass.ClassName);
end;

function TNavigation.NavigationController(const AControl: TfgControl): TNavigationController;
begin
  Result := NavigationController(AControl.ClassName);
end;

function TNavigation.RegisterFragment(const AFragmentClass: TfgControlClass): TFragment;
begin
  Result := RegisterFragment(AFragmentClass.ClassName, AFragmentClass);
end;

function TNavigation.RegisterFragment(const AFragmentID: string; const AFragmentClass: TfgControlClass): TFragment;
begin
  Result := TFragment.Create(AFragmentID, AFragmentClass);
  FFragments.Add(AFragmentID, Result);
end;

procedure TNavigation.StackNotifyHandler(Sender: TObject; const Item: TNavInfo; Action: TCollectionNotification);
begin
  DoNavigate;
end;

{ TDirection }

procedure TFragment.AddAction(const AId: string; const AAction: TNavAction);
begin
  FActions.Add(AId, AAction);
end;

procedure TFragment.AddAction(const AFragmentClass: TfgControlClass);
begin
  AddAction(AFragmentClass, TTransitionEffect.SlideFromDown, TTransitionEffect.SlideToDown);
end;

procedure TFragment.AddAction(const AFragmentClass: TfgControlClass; const AEnter, AExit: TTransitionEffect);
begin
  AddAction(FId + '_to_' + AFragmentClass.ClassName, TNavAction.Create(AFragmentClass.ClassName, AEnter, AExit));
end;

constructor TFragment.Create(const AID: string; const AFragmentClass: TfgControlClass);
begin
  FId := AId;
  FActions := TDictionary<string, TNavAction>.Create;
  FFragmentClass := AFragmentClass;
end;

destructor TFragment.Destroy;
begin
  FreeAndNil(FActions);
  inherited;
end;

{ TNavAction }

constructor TNavAction.Create(const ADestinationFragmentId: string);
begin
  DestinationId := ADestinationFragmentId;
  Enter := TTransitionEffect.SlideFromDown;
  Exit := TTransitionEffect.SlideToDown;
end;

constructor TNavAction.Create(const ADestinationFragmentId: string; const AEnter, AExit: TTransitionEffect);
begin
  DestinationId := ADestinationFragmentId;
  Enter := AEnter;
  Exit := AExit;
end;

{ InputAttribute }

constructor InputAttribute.Create(const S: string);
begin
  FName := S;
end;

constructor InputAttribute.Create;
begin
end;

{ TNavigationController }

constructor TNavigationController.Create(const AFragment: TFragment);
begin
  TfgAssert.IsNotNil(AFragment, 'AFragment');
  FFragment := AFragment;
end;

procedure TNavigationController.PassArguments(const AInstance: TObject; const AArguments: array of const);
var
  Context: TRttiContext;
  LClassType: TRttiType;
  Properties: TArray<TRttiProperty>;
  Inputs: TDictionary<string, TRttiProperty>;
  Key: string;
begin
  Inputs := TDictionary<string, TRttiProperty>.Create;
  try
    // Collect Input values
    Context := TRttiContext.Create;
    LClassType := Context.GetType(AInstance.ClassType);
    Properties := LClassType.GetProperties;
    for var Prop in Properties do
      if Prop.HasAttribute(InputAttribute) then
      begin
        var Attr := InputAttribute(Prop.GetAttribute(InputAttribute));
        if Attr.Name.IsEmpty then
          Inputs.Add(Prop.Name.ToLower, Prop)
        else
          Inputs.Add(Attr.Name.ToLower, Prop);
      end;

    var I := 0;
    while I <= High(AArguments) do
    begin
      // Key:
      case AArguments[I].VType of
        vtWideString: Key := PChar(AArguments[I].VWideString);
        vtUnicodeString: Key := PChar(AArguments[I].VUnicodeString);
      end;
      Inc(I);
      // Value:
      case AArguments[I].VType of
        vtInteger:
          Inputs[Key.ToLower].SetValue(AInstance, AArguments[I].VInteger);
      end;
    end;
  finally
     FreeAndNil(Inputs);
  end;
end;

procedure TNavigationController.Navigate(const AActionId: string; const AArguments: array of const);
var
  Action: TNavAction;
  TargetFragment: TFragment;
  FragmentControl: TfgControl;
  NavInfo: TNavigation.TNavInfo;
begin
  Action := FFragment.FActions[AActionId];

  TargetFragment := TNavigation.Instance.GetFragment(Action.DestinationId);
  FragmentControl := TargetFragment.FFragmentClass.Create(nil);

  { Binding }
  if Length(AArguments) > 0 then
    PassArguments(FragmentControl, AArguments);

  TfgAnimationHelper.ShowModalForm(FragmentControl);

  NavInfo.Action := Action;
  NavInfo.DestFragment := FragmentControl;
  TNavigation.Instance.FStack.Push(NavInfo);

  TNavigation.Instance.DoNavigate;
end;

procedure TNavigationController.Navigate(const AArguments: array of const);
begin
  if FFragment.FActions.Count <> 1 then
    raise Exception.Create(OneActionException);
  Navigate(FFragment.FActions.Keys.ToArray[0], AArguments);
end;

procedure TNavigationController.Navigate(const AActionId: string);
begin
  Navigate(AActionId, []);
end;

procedure TNavigationController.Navigate;
begin
  if FFragment.FActions.Count <> 1 then
    raise Exception.Create(OneActionException);
  Navigate(FFragment.FActions.Keys.ToArray[0], []);
end;

procedure TNavigationController.Navigate(const AHost: TfgControl; const AActionId: string;
  const AArguments: array of const);
var
  Action: TNavAction;
  TargetFragment: TFragment;
  FragmentControl: TfgControl;
  NavInfo: TNavigation.TNavInfo;
begin
  Action := FFragment.FActions[AActionId];

  TargetFragment := TNavigation.Instance.GetFragment(Action.DestinationId);
  FragmentControl := TargetFragment.FFragmentClass.Create(nil);
  FragmentControl.RelativePosition.SetLeftDefined(0)
                                  .SetRightDefined(0)
                                  .SetTopDefined(0)
                                  .SetBottomDefined(0);
  FragmentControl.Opacity := 0;

  { Binding }
  if Length(AArguments) > 0 then
    PassArguments(FragmentControl, AArguments);

  AHost.AddControl(FragmentControl);
  FragmentControl.UpdateTheme('Theme Light');
  FragmentControl.UpdateTheme(AHost.ThemeName);
  TfgControlEnumerators.Enum(FragmentControl, procedure (const AChild: TfgControl; var AAction: TfgEnumControlsAction)
    begin
      AChild.UpdateTheme('Theme Light');
      AChild.UpdateTheme(AHost.ThemeName);
    end);
  FragmentControl.Realign;
  FragmentControl.FadeInFromBottom;

  NavInfo.Action := Action;
  NavInfo.DestFragment := FragmentControl;
  TNavigation.Instance.FStack.Push(NavInfo);

  TNavigation.Instance.DoNavigate;
end;

procedure TNavigationController.Navigate(const AHost: TfgControl; const AArguments: array of const);
begin
  if FFragment.FActions.Count <> 1 then
    raise Exception.Create(OneActionException);
  Navigate(AHost, FFragment.FActions.Keys.ToArray[0], AArguments);
end;

procedure TNavigationController.Navigate(const AHost: TfgControl; const AActionId: string);
begin
  Navigate(AHost, AActionId, []);
end;

procedure TNavigationController.Navigate(const AHost: TfgControl);
begin
  if FFragment.FActions.Count <> 1 then
    raise Exception.Create(OneActionException);
  Navigate(AHost, FFragment.FActions.Keys.ToArray[0], []);
end;

procedure TNavigationController.Navigate(const AFragmentClass: TfgControlClass);
begin
  Navigate(AFragmentClass, []);
end;

procedure TNavigationController.Navigate(const AHost: TfgControl; const AFragmentClass: TfgControlClass);
begin
  Navigate(AHost, AFragmentClass, []);
end;

procedure TNavigationController.Navigate(const AHost: TfgControl; const AFragmentClass: TfgControlClass;
  const AArguments: array of const);
begin
  Navigate(AHost, FFragment.FId + '_to_' + AFragmentClass.ClassName, AArguments);
end;

procedure TNavigationController.Navigate(const AFragmentClass: TfgControlClass; const AArguments: array of const);
begin
  Navigate(FFragment.FId + '_to_' + AFragmentClass.ClassName, AArguments);
end;

end.
