# FGX Native LED Panel Control App

A cross-platform mobile application built with FGX Native for controlling a smart LED backpack over WiFi. This project demonstrates modern mobile development patterns, Material Design 3 theming, and real-time hardware control using Delphi.

## 📱 Demo Video

[![Smart Backpack Demo](https://img.youtube.com/vi/aSRRMZtA4NA/0.jpg)](https://www.youtube.com/watch?v=aSRRMZtA4NA)

**Featured at Delphi CodeGear Summer Camp**  
*Presenter: Brovin Yaroslav*

## ✨ Features

### 🎮 Core Functionality
- **Real-time LED Control**: Brightness adjustment, power management
- **47+ Visual Effects**: Plasma, Matrix, Ocean, Noise patterns, and more
- **Interactive Games**: Tetris, Snake, Arcanoid, Maze with touch controls
- **Custom Drawing**: Paint tool with color picker and brush options
- **WiFi Management**: Device discovery, connection status, settings

### 🎨 Modern UI/UX
- **Material Design 3**: Complete theming system with light/dark modes
- **Smooth Animations**: Lottie animations and custom transitions
- **Responsive Layout**: Flexbox-based layouts for all screen sizes
- **Cross-Platform**: Single codebase for iOS and Android

## 🏗️ Architecture Overview

### Component Hierarchy
```
📱 FormMain (TfgForm)
├── 📋 Dashboard Fragment
│   ├── 🔆 Brightness Widget
│   ├── ⚡ Quick Effects Widget
│   ├── 🎮 Games Widget
│   └── 🌤️ Weather Widget
├── 🎨 Effects Gallery
├── 🕹️ Games Controller  
├── 🎭 Painter Tool
└── ⚙️ Settings Panel
```

### Core Technologies

#### **FGX Native Framework**
- **TfgFrame**: Reusable UI components (widgets)
- **TfgCollectionView**: Data-driven lists with custom styling
- **TfgCardPanel**: Material Design card containers
- **TfgLayout**: Flexbox-style layout management

#### **Reactive Architecture**
```pascal
// LiveData Pattern for real-time updates
TLiveData<T> = class
  procedure Observe(const AObserver: IObserver<T>);
  property Value: T read GetValue write SetValue;
end;

// Usage Example
LED.LiveBrightness.Observe(Self);  // Auto-updates UI
LED.LivePower.Observe(Self);       // When hardware changes
```

#### **Navigation System**
```pascal
// Fragment-based navigation with transitions
TNavigation.Instance.RegisterFragment(TFragmentEffects)
  .AddAction(TFragmentEffect, TTransitionEffect.ModalShow);
```

## 🎯 Key Implementation Patterns

### Widget-Based Architecture
Each UI component is built as a self-contained widget:

```pascal
TWidgetBrightness = class(TFrameWidget, IObserver<Byte>)
  // Inherits LED access and theme support
  // Implements reactive updates via IObserver
end;
```

### Advanced Theme System Architecture
This project implements an advanced FGX Native theme system based on [Material Design 3 specifications and best practices](https://forum.fgx-native.com/blogs/entry/74-%D1%80%D1%83%D0%BA%D0%BE%D0%B2%D0%BE%D0%B4%D1%81%D1%82%D0%B2%D0%BE-%D1%82%D0%B5%D0%BC%D1%8B-%D0%B2-fgx-native-%D0%B2-11900/):

#### **Theme Structure Hierarchy**
```pascal
// Hierarchical theme organization
'Theme Light'              // Base light theme
├── 'Primary'              // Brand color
├── 'On Primary'           // Text/icons on primary
├── 'Primary\Container'    // Primary backgrounds
├── 'On Primary\Container' // Text on primary containers
├── 'Surface'              // Background surfaces
├── 'Surface\Container'    // Card/widget backgrounds
├── 'On Surface'           // Primary text color
├── 'On Surface\Variant'   // Secondary text color
└── 'Outline'              // Border colors

'Theme Dark'               // Base dark theme
├── [Same structure as Light]
└── 'Inverse\*'            // Inverted colors for special cases
```

#### **Application-Level Theme Management**
```pascal
// System theme tracking and management
Application.ThemeSettings.ThemeKind := TfgThemeKind.System;  // Follow OS
Application.ThemeSettings.ThemeKind := TfgThemeKind.Light;   // Force light
Application.ThemeSettings.ThemeKind := TfgThemeKind.Dark;    // Force dark

// Dynamic accent color changing
Application.ThemeSettings.LightThemeName := 'Themes\Light\' + AccentColor;
Application.ThemeSettings.DarkThemeName := 'Themes\Dark\' + AccentColor;
```

#### **XFM Theme Properties Implementation**
```pascal
// Design-time theme binding
ColorName = 'Theme Dark\On Surface'
BackgroundColorName = 'Theme Dark\Surface\Container'
TintColorName = 'Theme Dark\Primary'
ColorDefaultName = 'Theme Dark\Text\Text'       // Fallback colors

// Runtime dynamic theming
Appearance.Background.FillColorName := ThemeName + '\Primary';
RadioButton.TintColorName := ThemeName + '\Primary';
RadioButton.ColorName := ThemeName + '\On Surface';
```

#### **Auto-Generated Theme Constants**
```pascal
// From Assets.Consts.pas - Strongly typed theme references
const
  THEME_LIGHT_PRIMARY = 'Theme Light\Primary';                    // #FF65558F
  THEME_LIGHT_ON_PRIMARY = 'Theme Light\On Primary';              // #FFFFFFFF
  THEME_LIGHT_PRIMARY_CONTAINER = 'Theme Light\Primary\Container'; // #FFE9DDFF
  THEME_DARK_PRIMARY = 'Theme Dark\Primary';                      // #FFCFBDFE
  THEME_DARK_ON_PRIMARY = 'Theme Dark\On Primary';                // #FF36275D
  THEME_DARK_PRIMARY_CONTAINER = 'Theme Dark\Primary\Container';   // #FF4D3D75
```

### Data Binding Pattern
```pascal
// CollectionView Data Binding
function cvEffectsGetItemCount: Integer;
procedure cvEffectsBindItem(const AIndex: Integer; const AItem: TfgItemWrapper);

// Implementation
PreviewImage := AItem.GetControlByLookupName<TfgImage>('preview');
PreviewImage.ImageName := 'Effects\' + Effect.Id.ToString;
```

## 📁 Project Structure

```
📂 led-panel-app/
├── 📂 Arch/                    # Architecture components
│   ├── Arch.LiveData.pas       # Reactive data binding
│   └── Arch.Navigation.pas     # App navigation system
├── 📂 Assets/                  # Resources and themes
│   ├── 📂 Controls/           # UI icons (SVG/Vector)
│   ├── 📂 Effects/            # Effect preview images
│   ├── 📂 Animations/         # Lottie animations
│   └── 📂 NavigationBar/      # Navigation icons
├── 📂 Controls/               # Reusable controls
├── 📂 Dialogs/                # Modal dialogs
├── 📂 Fragments/              # Main app screens
├── 📂 Material Design/        # M3 components
├── 📂 Widgets/                # Dashboard widgets
└── 📂 Templates/              # Platform configs
```

## 🔧 Component Mapping (VCL → FGX)

| VCL Component | FGX Component | Key Differences |
|--------------|---------------|----------------|
| `TLabel` | `TfgLabel` | `Caption` → `Text`, Theme-based colors |
| `TButton` | `TfgButton` | `Kind` property, `Appearance` styling |
| `TPanel` | `TfgCardPanel` | Material Design cards with elevation |
| `TScrollBox` | `TfgVerticalScrollBox` | Direction-specific scrolling |
| `TListView` | `TfgCollectionView` | Data binding via events |
| `TPageControl` | `TfgPagerLayout` | Swipe-enabled page navigation |

## 🎨 XFM vs DFM File Format

### Modern Properties
```pascal
// XFM (FGX Native)
object WidgetBrightness: TWidgetBrightness
  Size.Width = 325.000000000000000000        // Precise decimal sizing
  inherited cpBorder: TfgCardPanel           // Supports inheritance
    BackgroundColorName = 'Theme Dark\Surface\Container'
    CornerRadius = 16.000000000000000000
    RelativePosition.Left = 0.000000000000000000
    
// DFM (VCL) - Traditional
object Button1: TButton
  Width = 75      // Integer sizing
  Height = 25
  Caption = 'OK'
  Left = 8
  Top = 8
```

## 🚀 Getting Started

### Prerequisites
- **Delphi 12+** with FGX Native framework
- **FGX Assets Manager** for resource management
- **Android SDK** and/or **iOS SDK** for deployment

### Building the Project
1. Open `LEDPanel.dproj` in Delphi
2. Configure target platforms (iOS/Android)
3. Build and deploy to device or simulator

### Asset Management
- Assets are auto-generated in `Assets.Consts.pas`
- Use **Project → FGX Assets Manager** to update resources
- All assets use named references for theme consistency

## 📊 Features by Screen

### 🏠 Dashboard
- **Brightness Control**: Real-time LED brightness with power toggle
- **Quick Effects**: Horizontal scrolling effect gallery
- **Weather Widget**: Live weather information with animations
- **Games Preview**: Quick access to LED games

### 🎨 Effects Gallery  
- **47+ Effects**: Categorized visual effects with previews
- **Category Filters**: Abstract, Nature, Space, Weather, etc.
- **Real-time Preview**: Thumbnail images for each effect

### 🕹️ Games Controller
- **4 LED Games**: Tetris, Snake, Arcanoid, Maze
- **Touch Controls**: Directional pad for game input
- **Game Selection**: Visual game previews with descriptions

### 🎭 Painter Tool
- **Drawing Canvas**: Direct LED matrix drawing
- **Color Picker**: 22 predefined colors
- **Tool Selection**: Pencil, Eraser, Clear functions
- **Save/Load**: Pattern persistence

### ⚙️ Settings
- **Device Config**: WiFi settings, matrix size
- **Connection**: Network status and device pairing
- **Preferences**: App settings and configurations

## 🏛️ Architecture Highlights

### Reactive Data Flow
```pascal
// Hardware State → LiveData → UI Components
LED.SetBrightness(255) 
  → LED.LiveBrightness.SetValue(255)
  → Widget.OnChanged(255) 
  → UI Updates Automatically
```

### Theme Inheritance
```pascal
// Form-level theme cascades to all children
FormMain.ThemeName = 'Theme Dark'
  → All child components inherit theme
  → Runtime switching updates entire app
```

### Asset-Based Resources
```pascal
// Strongly-typed asset references
IconName = R.Images.CONTROLS_POWER
ColorName = R.Color.THEME_DARK_PRIMARY
AnimationName = R.LottieAnimations.ANIMATIONS_WEATHER
```

## 🧭 Custom NavigationBar Implementation

This project demonstrates a complete custom NavigationBar implementation using Material Design 3 principles. The navigation system is built with reusable components and provides smooth animations with theme support.

### NavigationBar Architecture

#### **Base Components**
```pascal
// Base navigation bar frame
TFrameNavigationBar = class(TfgFrame)
  rBackground: TfgRectangle;
  property ActiveButtonIndex: Integer;
  property OnActiveButtonChanged: TActiveButtonChangedEvent;
end;

// Individual navigation button
TFrameNavigationBarButton = class(TfgFrame)
  imgIcon: TfgImage;
  lLabel: TfgLabel;
  rActiveIndicator: TfgRectangle;
  property IsActive: Boolean;
end;

// App-specific navigation implementation  
TFrameBottomNavigation = class(TFrameNavigationBar)
  btnHome: TFrameNavigationBarButton;
  btnEffects: TFrameNavigationBarButton;
  btnGames: TFrameNavigationBarButton;
  btnPaint: TFrameNavigationBarButton;
  btnSettings: TFrameNavigationBarButton;
end;
```

### Step-by-Step Implementation

#### **1. Create Base NavigationBar Frame**
```pascal
// M3.NavigationBar.pas
TFrameNavigationBar = class(TfgFrame)
private
  FActiveButtonIndex: Integer;
  FOnActiveButtonChanged: TActiveButtonChangedEvent;
  procedure ReindexButtons;        // Auto-index child buttons
  procedure SetActiveButtonIndex(const Value: Integer);
public
  constructor Create(AOwner: TComponent); override;
end;
```

#### **2. Design NavigationBar Button Component**
```pascal
// M3.NavigationBar.Button.pas  
TFrameNavigationBarButton = class(TfgFrame)
  imgIcon: TfgImage;              // Button icon
  lLabel: TfgLabel;               // Button text
  rActiveIndicator: TfgRectangle; // Active state indicator
private
  procedure UpdateAppearance;     // Theme-based styling
  procedure SetIsActive(const Value: Boolean);
public
  property IsActive: Boolean;
end;
```

#### **3. XFM Layout Configuration**
```pascal
// Control.BottomNavigation.xfm
inherited FrameBottomNavigation: TFrameBottomNavigation
  AlignmentChildren.JustifyContent = SpaceAround  // Even spacing
  AlignmentChildren.AlignItems = FlexStart        // Align to top
  
  inline btnHome: TFrameNavigationBarButton
    Tag = 0                                       // Button index
    OnTap = btnItemTap                           // Inherited tap handler
    inherited imgIcon: TfgImage
      ImageName = 'NavigationBar\Home'           // Asset-based icon
    inherited lLabel: TfgLabel
      Text = 'Home'                              // Button label
```

#### **4. Automatic Button Management**
```pascal
// Auto-discovery and indexing of navigation buttons
procedure TFrameNavigationBar.ReindexButtons;
begin
  CurrentIndex := 0;
  TfgControlEnumerators.Enum(Self,
    procedure (const AChild: TfgControl; var AAction: TfgEnumControlsAction)
    begin
      if AChild is TFrameNavigationBarButton then
      begin
        var Button := TFrameNavigationBarButton(AChild);
        Button.Tag := CurrentIndex;              // Set index
        Button.OnTap := btnItemTap;             // Set event handler
        Inc(CurrentIndex);
      end;
    end);
end;
```

#### **5. Active State Management**
```pascal
// Automatic active state updates with animations
procedure TFrameNavigationBar.SetActiveButtonIndex(const Value: Integer);
begin
  if FActiveButtonIndex <> Value then
  begin
    FActiveButtonIndex := Value;
    DoActiveButtonChanged;                       // Notify parent
    TfgControlEnumerators.Enum(Self,
      procedure (const AChild: TfgControl; var AAction: TfgEnumControlsAction)
      begin
        if AChild is TFrameNavigationBarButton then
        begin
          var Button := TFrameNavigationBarButton(AChild);
          Button.IsActive := Button.Tag = FActiveButtonIndex;  // Update state
        end;
      end);
  end;
end;
```

#### **6. Theme-Based Button Styling**
```pascal
// Dynamic appearance updates based on active state
procedure TFrameNavigationBarButton.UpdateAppearance;
begin
  // Font weight changes
  if IsActive then
    lLabel.Font.Family := 'Roboto Medium'
  else
    lLabel.Font.Family := 'Roboto';

  // Theme-based color assignment
  if IsActive then
    LColorName := ThemeName + '\On Surface'
  else
    LColorName := ThemeName + '\On Surface\Variant';
  
  lLabel.ColorName := LColorName;
  imgIcon.TintColorName := LColorName;

  // Animated active indicator
  rActiveIndicator.Visible := True;
  if IsActive then
    rActiveIndicator.FadeIn                      // Smooth fade in
  else
    rActiveIndicator.FadeOut;                    // Smooth fade out
end;
```

### Integration with Main Form

#### **Form Setup**
```pascal
// Form.Main.pas - Navigation integration
type
  TFormMain = class(TfgForm)
    plPages: TfgPagerLayout;                     // Page container
    BottomNavigation: TFrameBottomNavigation;    // Custom navigation
  private
    procedure ScreenChanged(Sender: TObject; const AButtonIndex: Integer);
  end;

constructor TFormMain.Create(AOwner: TComponent);
begin
  inherited;
  BottomNavigation.OnActiveButtonChanged := ScreenChanged;  // Connect events
end;

procedure TFormMain.ScreenChanged(Sender: TObject; const AButtonIndex: Integer);
begin
  plPages.GoToPage(AButtonIndex);               // Navigate to page
end;
```

### Key Features

#### **Automatic Button Discovery**
- No manual button registration required
- Uses `TfgControlEnumerators.Enum` for child discovery
- Automatic indexing and event handler assignment

#### **Material Design 3 Compliance**
- Active indicators with fade animations
- Theme-based color system
- Proper spacing with `AlignmentChildren.JustifyContent = SpaceAround`
- Icon + label structure

#### **Asset-Based Icons**
```pascal
// Strong typing for navigation icons
ImageName = 'NavigationBar\Home'
ImageName = 'NavigationBar\Effects'  
ImageName = 'NavigationBar\Games'
ImageName = 'NavigationBar\Palette'
ImageName = 'NavigationBar\Settings'
```

#### **Responsive Design**
```pascal
// Flexbox-based layout
AlignmentChildren.JustifyContent = SpaceAround
Constraints.MaxWidth = 64.000000000000000000
Margins.Left = 4.000000000000000000
Margins.Right = 4.000000000000000000
```

### Usage Tips

1. **Adding New Buttons**: Simply add new `TFrameNavigationBarButton` components to your custom navigation bar
2. **Custom Styling**: Override `UpdateAppearance` in button subclasses for custom themes
3. **Animation Customization**: Modify `FadeIn`/`FadeOut` calls for different transition effects
4. **Layout Flexibility**: Change `AlignmentChildren` properties for different button arrangements

This implementation provides a complete, reusable navigation system that automatically manages state, theming, and animations while maintaining Material Design 3 standards.

## 🔧 Advanced FGX Native Techniques

Based on additional FGX Native forum articles and community knowledge, here are advanced techniques demonstrated in professional applications:

### **Dynamic Component Sizing with MeasureSize**

#### **Auto-Sizing Text Components**
```pascal
// From: How to Apply MeasureSize to TfgMemo Inside TFrame Inside TfgVerticalScrollBox
procedure TFrame.OnMemoChanging(Sender: TObject);
var
  xSize1: TSizeF;
begin
  // Measure text content size dynamically
  xSize1 := memValue.MeasureSize(
    TfgMeasuringSpecification.Fixed, Self.Width,    // Fixed width
    TfgMeasuringSpecification.AtMost, 0);           // Variable height
  
  // Adjust frame height to content
  Self.Height := xSize1.cy + lblDataType.Height;
  Self.Realign;  // Update layout
end;
```

#### **MeasureSize Specifications**
```pascal
// Available measuring specifications
TfgMeasuringSpecification.Fixed     // Exact size constraint
TfgMeasuringSpecification.AtMost    // Maximum size limit
TfgMeasuringSpecification.Unspecified  // No constraint

// Usage patterns for responsive layouts
ContentSize := Control.MeasureSize(
  TfgMeasuringSpecification.Fixed, AvailableWidth,     // Constrain width
  TfgMeasuringSpecification.Unspecified, 0);          // Allow height to grow
```

### **CollectionView Dynamic Content Sizing**

#### **Auto-Resizing Labels in Collection Views**
```pascal
// Resize labels within CollectionView cells dynamically
procedure TCollectionViewCell.UpdateCellSize;
var
  LabelSize: TSizeF;
  MaxWidth: Single;
begin
  MaxWidth := Self.Width - Padding.Left - Padding.Right;
  
  // Measure label content
  LabelSize := lContent.MeasureSize(
    TfgMeasuringSpecification.AtMost, MaxWidth,
    TfgMeasuringSpecification.Unspecified, 0);
  
  // Apply measured size
  lContent.Height := LabelSize.Height;
  Self.Height := LabelSize.Height + Padding.Top + Padding.Bottom;
end;
```

### **Advanced Layout Positioning**

#### **Programmatic Component Positioning**
```pascal
// Precise component positioning within layouts
Control.PositionMode := TfgPositionMode.Relative;

// CSS-like positioning
Control.RelativePosition.SetLeftDefined(16)
                       .SetRightDefined(16)      // Stretch with margins
                       .SetTopDefined(8)
                       .SetBottomUndefined;      // Allow height to grow

// Absolute positioning
Control.PositionMode := TfgPositionMode.Absolute;
Control.Position.X := 100;
Control.Position.Y := 50;
```

#### **FlexBox-Style Alignment**
```pascal
// Container layout configuration
Container.AlignmentChildren.Direction := TfgLayoutDirection.Column;
Container.AlignmentChildren.JustifyContent := TfgJustifyContent.SpaceBetween;
Container.AlignmentChildren.AlignItems := TfgAlignItems.Center;

// Individual item alignment
Item.Alignment.AlignSelf := TfgAlignSelf.FlexEnd;
Item.Alignment.FlexGrow := 2.0;  // Takes twice the available space
```

### **Complex Animation Patterns**

#### **Chained Animation Sequences**
```pascal
// Sequential animation with callbacks
procedure TWidget.ShowWithAnimation;
begin
  // Phase 1: Fade in
  Self.Opacity := 0;
  Self.FadeIn;
  
  // Phase 2: Slide content (triggered after fade completes)
  TfgAnimationHelper.DelayedAction(200, procedure
    begin
      ContentPanel.SlideInFromBottom;
    end);
end;
```

#### **Theme-Responsive Animations**
```pascal
// Animations that adapt to current theme
procedure TWidget.ThemeChanged(const AThemeName: TfgThemeName);
var
  AnimationDuration: Integer;
begin
  // Faster animations in dark mode for better perceived performance
  if AThemeName.Contains('Dark') then
    AnimationDuration := 150
  else
    AnimationDuration := 200;
    
  // Apply theme-specific animation timing
  SetAnimationDuration(AnimationDuration);
  inherited ThemeChanged(AThemeName);
end;
```

### **Performance Optimization Patterns**

#### **Efficient Asset Loading**
```pascal
// Conditional asset loading for performance
procedure TWidget.LoadAssets;
begin
  // Load high-resolution assets only when needed
  if Screen.Scale > 2.0 then
    ImageName := 'Assets\HighRes\' + BaseImageName
  else
    ImageName := 'Assets\Standard\' + BaseImageName;
    
  // Preload critical animations
  if IsAnimationCritical then
    LottieImage.PreloadAnimation := True;
end;
```

#### **Memory Management**
```pascal
// Proper resource cleanup
procedure TCustomWidget.BeforeDestruction;
begin
  // Clean up animation resources
  if Assigned(LottieImage) then
  begin
    LottieImage.Stop;
    LottieImage.UnloadAnimation;
  end;
  
  // Release theme observers
  ThemeManager.UnregisterObserver(Self);
  
  inherited BeforeDestruction;
end;
```

### **Cross-Platform Considerations**

#### **Platform-Specific Adaptations**
```pascal
// Adapt UI for platform conventions
procedure TWidget.ApplyPlatformStyles;
begin
  {$IFDEF IOS}
  // iOS-specific styling
  CornerRadius := 8.0;
  UseSystemBlur := True;
  {$ENDIF}
  
  {$IFDEF ANDROID}
  // Material Design adaptations
  CornerRadius := 4.0;
  UseRippleEffect := True;
  {$ENDIF}
end;
```

### **Advanced Data Binding**

#### **Complex CollectionView Data Sources**
```pascal
// Multi-section collection view with different cell types
function TAdvancedCollectionView.GetItemCount(const ASection: Integer): Integer;
begin
  case ASection of
    0: Result := HeaderItems.Count;
    1: Result := MainContent.Count;
    2: Result := FooterActions.Count;
  end;
end;

procedure TAdvancedCollectionView.BindItem(const ASection, AIndex: Integer; 
  const AItem: TfgItemWrapper);
var
  CellType: string;
begin
  // Determine cell type based on section
  CellType := GetCellTypeForSection(ASection);
  
  // Configure cell based on type
  case CellType of
    'Header': ConfigureHeaderCell(AItem, AIndex);
    'Content': ConfigureContentCell(AItem, AIndex);
    'Action': ConfigureActionCell(AItem, AIndex);
  end;
end;
```

These advanced techniques demonstrate the sophisticated capabilities available in FGX Native for creating professional-grade mobile applications with complex layouts, animations, and responsive behavior.

---

# 📘 Complete FGX Native Component Properties Reference

This comprehensive reference documents all FGX Native components, their properties, and how to access them programmatically based on analysis of XFM files from both LED Panel and Habit Builder projects.

## 🏗️ **Universal Component Properties**

All FGX Native components inherit these base properties:

```pascal
// Universal Properties (apply to all TfgControl descendants)
Component.Position.X := 100.0;                    // X coordinate
Component.Position.Y := 50.0;                     // Y coordinate
Component.Size.Width := 200.0;                    // Component width
Component.Size.Height := 100.0;                   // Component height
Component.Visible := True;                         // Visibility
Component.HitTest := True;                         // Touch/click detection
Component.Tag := 1;                               // Integer tag for identification

// Margins (spacing around component)
Component.Margins.Left := 8.0;
Component.Margins.Top := 8.0;
Component.Margins.Right := 8.0;
Component.Margins.Bottom := 8.0;

// Relative Positioning (for responsive layouts)
Component.RelativePosition.Left := 16.0;
Component.RelativePosition.Top := 24.0;
Component.RelativePosition.Right := 16.0;
Component.RelativePosition.Bottom := 24.0;
Component.RelativePosition.DefinedValues := [Left, Top, Right, Bottom];

// Size Constraints
Component.Constraints.MinWidth := 100.0;
Component.Constraints.MaxWidth := 300.0;
Component.Constraints.MinHeight := 50.0;
Component.Constraints.MaxHeight := 150.0;

// Alignment and Layout (for components inside TfgLayout)
Component.Alignment.FlexGrow := 1.0;              // CSS flex-grow equivalent
Component.Alignment.AlignSelf := Center;          // Self alignment within parent
```

## 🎨 **Layout Components**

### **TfgLayout** - Flexbox Layout Container
```pascal
// Layout Direction and Alignment
Layout.AlignmentChildren.Direction := Column;      // Column, Row
Layout.AlignmentChildren.JustifyContent := Center; // SpaceAround, SpaceBetween, Center, Start, End
Layout.AlignmentChildren.AlignItems := Center;     // Center, Stretch, Start, End

// Padding (internal spacing)
Layout.Padding.Left := 16.0;
Layout.Padding.Top := 16.0;
Layout.Padding.Right := 16.0;
Layout.Padding.Bottom := 16.0;

// XFM Example:
object lNavigation: TfgLayout
  AlignmentChildren.JustifyContent = Center
  Padding.Left = 16.000000000000000000
  Padding.Top = 8.000000000000000000
  // ... other properties
end
```

### **TfgCardPanel** - Material Design Card
```pascal
// Card Appearance
CardPanel.CornerRadius := 12.0;                   // Rounded corners
CardPanel.Elevation := 4.0;                       // Shadow depth (0-24)
CardPanel.BackgroundColorName := 'Theme\Surface'; // Background color from theme

// XFM Example:
object cpCard: TfgCardPanel
  CornerRadius = 12.000000000000000000
  Elevation = 4.000000000000000000
  // ... layout properties
end
```

### **TfgScrollBox / TfgHorizontalScrollBox** - Scrollable Containers
```pascal
// Scrolling Properties
ScrollBox.ShowScrollBars := True;                 // Show/hide scroll indicators
ScrollBox.BounceAnimation := True;                // iOS-style bounce effect
ScrollBox.ContentBounds := TRectF.Create(0, 0, 1000, 2000); // Scrollable area

// XFM Example:
object sbGames: TfgHorizontalScrollBox
  Size.Width = 448.000000000000000000
  Size.Height = 146.000000000000000000
  // Contains inline widgets for horizontal scrolling
end
```

## 🎯 **Interactive Components**

### **TfgButton** - Material Design Button
```pascal
// Button Types and Appearance
Button.Kind := Contained;                          // Contained, Outlined, Text
Button.Text := 'Click Me';
Button.CharCase := Normal;                         // Normal, Upper, Lower, FirstCapitalLetter

// Font and Text Properties
Button.Appearance.Text.Font.Family := 'Roboto';
Button.Appearance.Text.Font.Size := 16.0;
Button.Appearance.Text.Font.Style := [fsBold];
Button.Appearance.Text.FontColorName := 'Theme\On Primary';

// Colors and Styling
Button.TintColorName := 'Theme\Primary\Color';    // Button background color
Button.Appearance.Border.CornerRadius := 8.0;     // Rounded corners

// Content Padding
Button.Appearance.ContentPadding.Left := 16.0;
Button.Appearance.ContentPadding.Top := 8.0;

// Event Handling
Button.OnTap := ButtonTapHandler;

// XFM Example:
object btnGetStarted: TfgButton
  Kind = Contained
  Text = 'Get Started'
  TintColorName = 'Theme\Primary\Color'
  Appearance.Border.CornerRadius = 8.000000000000000000
  OnTap = CloseForm
end
```

### **TfgSwitch** - Toggle Switch
```pascal
// Switch State and Appearance
Switch.IsChecked := True;                          // On/Off state
Switch.TintColorName := 'Theme\Primary\Color';    // Active color
Switch.TrackColorName := 'Theme\Surface';         // Track color

// Events
Switch.OnChanged := SwitchChangedHandler;

// XFM Example:
object swToggle: TfgSwitch
  IsChecked = True
  TintColorName = 'Theme\Primary\Color'
  OnChanged = SwitchChanged
end
```

## 🎨 **Display Components**

### **TfgLabel** - Text Display
```pascal
// Text Content and Formatting
Label.Text := 'Hello World';
Label.CharCase := Upper;                           // Upper, Lower, Normal, FirstCapitalLetter
Label.HorzAlign := Center;                         // Left, Center, Right
Label.VertAlign := Center;                         // Top, Center, Bottom

// Font Properties
Label.Font.Family := 'Roboto';
Label.Font.Size := 18.0;
Label.Font.Style := [fsBold, fsItalic];
Label.Font.Default := [Size, Style];              // Which properties use defaults

// Color and Theming
Label.ColorName := 'Theme\Text\Primary';          // Text color from theme
Label.ColorDefaultName := 'Theme\Text\Text';      // Default color fallback

// Text Behavior
Label.LineBreak := WordWrap;                       // None, WordWrap
Label.Trimming := Character;                       // None, Character, Word

// XFM Example:
object lTitle: TfgLabel
  Text = 'Welcome'
  Font.Family = 'Roboto'
  Font.Size = 24.000000000000000000
  Font.Style = [fsBold]
  HorzAlign = Center
  ColorName = 'Theme\Text\Primary'
end
```

### **TfgImage** - Image Display
```pascal
// Image Source and Display
Image.ImageName := 'Icons\Home';                  // Asset name
Image.ImageMode := AspectFit;                      // AspectFit, AspectFill, Stretch
Image.TintColorName := 'Theme\On Surface';        // Image tinting

// XFM Example:
object imgIcon: TfgImage
  ImageName = 'Icons\Settings'
  ImageMode = AspectFit
  TintColorName = 'Theme\Primary\Color'
end
```

### **TfgLottieImage** - Vector Animations
```pascal
// Animation Properties
LottieImage.AnimationName := 'Animations\Loading';
LottieImage.IsPlaying := True;                     // Play/pause animation
LottieImage.IsLooped := True;                      // Loop animation
LottieImage.Speed := 1.0;                         // Animation speed multiplier

// XFM Example:
object animWeather: TfgLottieImage
  AnimationName = 'Animations\Weather'
  ImageMode = AspectFill
  IsPlaying = True
  IsLooped = True
end
```

## 🔧 **Input Components**

### **TfgEdit** - Text Input Field
```pascal
// Text Content and Input
Edit.Text := 'Initial Text';
Edit.Placeholder := 'Enter text here...';
Edit.MaxLength := 255;                            // Character limit
Edit.ReadOnly := False;                           // Editable state

// Input Type and Behavior
Edit.KeyboardType := Default;                     // Default, Numeric, Email, Phone, URL
Edit.ReturnKeyType := Done;                       // Done, Next, Search, Send
Edit.SecureTextEntry := False;                    // Password field

// Appearance
Edit.Font.Family := 'Roboto';
Edit.Font.Size := 16.0;
Edit.BorderColorName := 'Theme\Outline';
Edit.FocusedBorderColorName := 'Theme\Primary';

// Events
Edit.OnChange := EditChangeHandler;
Edit.OnReturn := EditReturnHandler;
```

### **TrackBar Components** - Sliders
```pascal
// Value and Range
TrackBar.Value := 50.0;                          // Current value
TrackBar.Min := 0.0;                             // Minimum value
TrackBar.Max := 100.0;                           // Maximum value
TrackBar.Step := 1.0;                            // Value increment

// Appearance (based on M3.Trackbar.xfm analysis)
TrackBar.ThumbColorName := 'Theme\Primary';     // Slider thumb color
TrackBar.TrackColorName := 'Theme\Surface';     // Track background
TrackBar.ActiveTrackColorName := 'Theme\Primary'; // Active track color

// XFM Structure (from analysis):
object rBackground: TfgRectangle              // Track background
  Fill.ColorName = 'Theme\On Primary\Container'
  Corners.RadiusX = 16.000000000000000000
end

object lTrack: TfgLayout                      // Active track area
  object rThumb: TfgRectangle                 // Colored active area
    Fill.ColorName = 'Theme Light\Primary'
  end
  object imgIcon: TfgImage                    // Thumb icon
    TintColorName = 'Theme Light\On Primary'
  end
end
```

## 📊 **Collection Components**

### **TfgCollectionView** - Data Lists and Grids
```pascal
// Layout Configuration
CollectionView.ColumnsCount := 2;                // Number of columns (grid)
CollectionView.Orientation := Vertical;          // Vertical, Horizontal
CollectionView.ItemSpacing := 8.0;              // Space between items

// Selection
CollectionView.SelectionMode := SingleSelect;    // None, SingleSelect, MultiSelect
CollectionView.SelectionOptions.AlwaysSelectItem := True;

// Padding
CollectionView.Padding.Left := 16.0;
CollectionView.Padding.Top := 16.0;

// Data Binding Events
CollectionView.OnGetItemCount := GetItemCountHandler;
CollectionView.OnBindItem := BindItemHandler;
CollectionView.OnSelectionChanged := SelectionChangedHandler;

// Event Handler Examples:
function GetItemCountHandler(const ASection: Integer): Integer;
begin
  Result := DataSource.Count;
end;

procedure BindItemHandler(const ASection, AIndex: Integer; const AItem: TfgItemWrapper);
var
  ItemData: TMyDataClass;
begin
  ItemData := DataSource[AIndex];
  AItem.GetControl<TfgLabel>('title').Text := ItemData.Title;
  AItem.GetControl<TfgImage>('icon').ImageName := ItemData.IconName;
end;

// XFM Example from Control.ColorPanel.Painter.xfm:
object cvColors: TfgCollectionView
  ColumnsCount = 2
  Orientation = Horizontal
  SelectionOptions.Mode = SingleSelect
  OnGetItemCount = cvColorsGetItemCount
  OnBindItem = cvColorsBindItem
  OnSelectionChanged = cvColorsSelectionChanged
end
```

### **Collection View Styles** - Cell Templates
```pascal
// Style Definition (XFM-based)
object cvColors_Styles: TfgCollectionViewStyles
  object cvColors_Style1: TfgCollectionViewStyle
    StyleName = 'Color'                          // Style identifier
    Size.Width = 36.000000000000000000
    Size.Height = 36.000000000000000000
    
    // Style content
    object colorRect: TfgRectangle
      LookupName = 'color'                       // Binding identifier
      Fill.Color = xFFFFCB02
    end
  end
end

// Accessing styled controls in code:
procedure BindColorItem(const AItem: TfgItemWrapper; const AColor: TColor);
var
  ColorRect: TfgRectangle;
begin
  ColorRect := AItem.GetControl<TfgRectangle>('color');
  ColorRect.Fill.Color := AColor;
end;
```

## 🎨 **Shape Components**

### **TfgRectangle** - Rectangular Shapes
```pascal
// Fill Properties
Rectangle.Fill.Color := TAlphaColors.Blue;       // Solid color
Rectangle.Fill.ColorName := 'Theme\Primary';     // Theme color
Rectangle.Fill.Kind := Solid;                    // Solid, Gradient, None

// Stroke (Border) Properties
Rectangle.Stroke.Color := TAlphaColors.Black;
Rectangle.Stroke.ColorName := 'Theme\Outline';
Rectangle.Stroke.Kind := Solid;                  // Solid, Dash, None
Rectangle.Stroke.Thickness := 2.0;

// Corner Radius
Rectangle.Corners.RadiusX := 8.0;               // Horizontal radius
Rectangle.Corners.RadiusY := 8.0;               // Vertical radius

// XFM Example:
object rBackground: TfgRectangle
  Fill.ColorName = 'Theme\Surface'
  Stroke.Kind = None
  Corners.RadiusX = 12.000000000000000000
  Corners.RadiusY = 12.000000000000000000
end
```

### **TfgCircle** - Circular Shapes
```pascal
// Fill and Stroke (same as Rectangle)
Circle.Fill.ColorName := 'Theme\Primary\Color';
Circle.Stroke.Color := TAlphaColors.White;

// XFM Example from page indicators:
object cPage1: TfgCircle
  Fill.ColorName = 'Theme\Text\Text'
  Stroke.Kind = None
  Size.Width = 18.000000000000000000
  Size.Height = 16.000000000000000000
end
```

### **TfgLine** - Line Elements
```pascal
// Line Properties
Line.LineType := Left;                           // Left, Top, Right, Bottom
Line.Stroke.ColorName := 'Theme\Text\Dividers';
Line.Stroke.Thickness := 1.0;

// XFM Example:
object lSeparator: TfgLine
  Stroke.ColorName = 'Theme\Text\Dividers'
  LineType = Left
  Size.Width = 1.000000000000000000
end
```

## 🧩 **Advanced Component Patterns**

### **Inline Components** - Embedded Widgets
```pascal
// XFM Pattern for inline components:
inline WidgetBrightness: TWidgetBrightness
  Tag = 1
  Size.Width = 200.000000000000000000
  Size.Height = 146.000000000000000000
  
  // Inherited properties from parent
  inherited cpBorder: TfgCardPanel
    // Override parent properties
  end
end

// Accessing inline components:
WidgetBrightness := FindComponent('WidgetBrightness') as TWidgetBrightness;
WidgetBrightness.BrightnessValue := 80;
```

### **Theme Integration** - Dynamic Theming
```pascal
// Theme Color Assignment
Component.ColorName := 'Theme\Primary\Color';
Component.ColorDefaultName := 'Theme\';          // Fallback theme path

// Runtime Theme Switching
procedure ApplyDarkTheme;
begin
  // Theme colors automatically update when theme changes
  FormMain.ThemeManager.SetTheme('Dark');
end;

// Custom Theme Colors
procedure SetCustomColor(const AColorName: string; const AColor: TAlphaColor);
begin
  ThemeManager.SetCustomColor(AColorName, AColor);
end;
```

### **Event Handling Patterns**
```pascal
// Touch/Tap Events
procedure ComponentTapHandler(Sender: TObject; const ATouch: TfgTouchInfo);
begin
  // Handle tap/click
end;

// State Change Events
procedure SwitchChangedHandler(Sender: TObject);
var
  Switch: TfgSwitch;
begin
  Switch := Sender as TfgSwitch;
  if Switch.IsChecked then
    EnableFeature
  else
    DisableFeature;
end;

// Collection View Events
function GetItemCount(const ASection: Integer): Integer;
begin
  Result := DataList.Count;
end;

procedure BindItem(const ASection, AIndex: Integer; const AItem: TfgItemWrapper);
begin
  AItem.GetControl<TfgLabel>('title').Text := DataList[AIndex].Title;
end;
```

## 💡 **Pro Tips for XFM and Component Usage**

### **Performance Optimization**
```pascal
// Use constraints for better layout performance
Component.Constraints.MinWidth := 100.0;
Component.Constraints.MaxHeight := 200.0;

// Optimize collection views with item recycling
CollectionView.UseRecycling := True;

// Cache frequently accessed components
var
  CachedLabel: TfgLabel;
begin
  if not Assigned(CachedLabel) then
    CachedLabel := FindComponent('lTitle') as TfgLabel;
end;
```

### **Responsive Design**
```pascal
// Use relative positioning for responsive layouts
Component.RelativePosition.DefinedValues := [Left, Top, Right];
Component.RelativePosition.Left := 16.0;
Component.RelativePosition.Right := 16.0;

// Flexible layouts with FlexGrow
Component.Alignment.FlexGrow := 1.0;  // Takes available space
```

### **XFM Best Practices**
- Always use theme colors (`ColorName`) instead of hardcoded colors
- Set proper `SavedSize` values for design-time layout
- Use `RelativePosition` for responsive designs
- Apply consistent margins and padding from your design system
- Leverage `inline` components for reusable UI elements
- Use `LookupName` in collection view styles for data binding

This comprehensive reference covers all major FGX Native components and their properties as extracted from real XFM files, providing both XFM syntax and Pascal code examples for practical implementation.

## 🔗 Related Links

- **[CodeGear Article](https://forum.fgx-native.com/blogs/entry/68-codegear-a-smart-backpack-controlled-from-a-mobile-application-with-fgx-native/)**
- **[Demo Video](https://www.youtube.com/watch?v=aSRRMZtA4NA)**
- **[FGX Native Framework](https://fgx-native.com/)**

## 👨‍💻 Author

**Brovin Yaroslav**  
Email: y.brovin@gmail.com

---

*This project showcases the power of FGX Native for creating professional cross-platform mobile applications with modern UI patterns, hardware integration, and real-time control capabilities.*