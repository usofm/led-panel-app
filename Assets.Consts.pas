{*********************************************************************
 *
 * Данный модуль сгенерирован автоматически!
 *
 * НЕ ВНОСИТЕ изменения в этот файл, так как они будут потеряны после обновления ассетов в 
 * Project -> FGX Assets Manager.
 *
 * Используйте эти константы вместо того, чтобы вписывать названия ассетов в коде. Это поможет вам поймать
 * ситуации изменения ассетов (удаление, переименование) в дизайнере на этапе компиляции.
 *
 *********************************************************************}

unit Assets.Consts;

interface

{$SCOPEDENUMS ON}

type

  /// <summary>Константы с идентификаторами ресурсов приложения.</summary>
  TfgAssetsConstants = record
  private type
    TfgColors = record
    const
      DIALOGS_SHADOW = 'Dialogs\Shadow';                                        // #99000000
      NAVIGATIONBAR_STATUS_CONNECTED = 'NavigationBar\Status connected';        // #FF369525
      NAVIGATIONBAR_STATUS_CONNECTING = 'NavigationBar\Status connecting';      // #FFFAFE44
      NAVIGATIONBAR_STATUS_DISCONNECTED = 'NavigationBar\Status disconnected';  // #FFB00020
      PAINTER_BACKGROUND = 'Painter\Background';                                // #FF000000
      THEME_DARK_BACKGROUND = 'Theme Dark\Background';                          // #FF141218
      THEME_DARK_ERROR = 'Theme Dark\Error';                                    // #FFFFB4AB
      THEME_DARK_ERROR_CONTAINER = 'Theme Dark\Error\Container';                // #FF93000A
      THEME_DARK_INVERSE_ON_SURFACE = 'Theme Dark\Inverse\On Surface';          // #FF322F35
      THEME_DARK_INVERSE_PRIMARY = 'Theme Dark\Inverse\Primary';                // #FF65558F
      THEME_DARK_INVERSE_SURFACE = 'Theme Dark\Inverse\Surface';                // #FFE6E0E9
      THEME_DARK_ON_BACKGROUND = 'Theme Dark\On Background';                    // #FFE6E0E9
      THEME_DARK_ON_ERROR = 'Theme Dark\On Error';                              // #FF690005
      THEME_DARK_ON_ERROR_CONTAINER = 'Theme Dark\On Error\Container';          // #FFFFDAD6
      THEME_DARK_ON_PRIMARY = 'Theme Dark\On Primary';                          // #FF36275D
      THEME_DARK_ON_PRIMARY_CONTAINER = 'Theme Dark\On Primary\Container';      // #FFE9DDFF
      THEME_DARK_ON_PRIMARY_FIXED = 'Theme Dark\On Primary\Fixed';              // #FF201047
      THEME_DARK_ON_PRIMARY_FIXED_VARIANT = 'Theme Dark\On Primary\Fixed\Variant';// #FF4D3D75
      THEME_DARK_ON_SECONDARY = 'Theme Dark\On Secondary';                      // #FF332D41
      THEME_DARK_ON_SECONDARY_CONTAINER = 'Theme Dark\On Secondary\Container';  // #FFE8DEF8
      THEME_DARK_ON_SECONDARY_FIXED = 'Theme Dark\On Secondary\Fixed';          // #FF1E192B
      THEME_DARK_ON_SECONDARY_FIXED_VARIANT = 'Theme Dark\On Secondary\Fixed\Variant';// #FF4A4458
      THEME_DARK_ON_SURFACE = 'Theme Dark\On Surface';                          // #FFE6E0E9
      THEME_DARK_ON_SURFACE_VARIANT = 'Theme Dark\On Surface\Variant';          // #FFCAC4CF
      THEME_DARK_ON_TERTIARY = 'Theme Dark\On Tertiary';                        // #FF4A2532
      THEME_DARK_ON_TERTIARY_CONTAINER = 'Theme Dark\On Tertiary\Container';    // #FFFFD9E3
      THEME_DARK_ON_TERTIARY_FIXED = 'Theme Dark\On Tertiary\Fixed';            // #FF31101D
      THEME_DARK_ON_TERTIARY_FIXED_VARIANT = 'Theme Dark\On Tertiary\Fixed\Variant';// #FF633B48
      THEME_DARK_OUTLINE = 'Theme Dark\Outline';                                // #FF948F99
      THEME_DARK_OUTLINE_VARIANT = 'Theme Dark\Outline\Variant';                // #FF49454E
      THEME_DARK_PRIMARY = 'Theme Dark\Primary';                                // #FFCFBDFE
      THEME_DARK_PRIMARY_CONTAINER = 'Theme Dark\Primary\Container';            // #FF4D3D75
      THEME_DARK_PRIMARY_FIXED = 'Theme Dark\Primary\Fixed';                    // #FFE9DDFF
      THEME_DARK_PRIMARY_FIXED_DIM = 'Theme Dark\Primary\Fixed Dim';            // #FFCFBDFE
      THEME_DARK_SCRIM = 'Theme Dark\Scrim';                                    // #FF000000
      THEME_DARK_SECONDARY = 'Theme Dark\Secondary';                            // #FFCBC2DB
      THEME_DARK_SECONDARY_CONTAINER = 'Theme Dark\Secondary\Container';        // #FF4A4458
      THEME_DARK_SECONDARY_FIXED = 'Theme Dark\Secondary\Fixed';                // #FFE8DEF8
      THEME_DARK_SECONDARY_FIXED_DIM = 'Theme Dark\Secondary\Fixed\Dim';        // #FFCBC2DB
      THEME_DARK_SHADOW = 'Theme Dark\Shadow';                                  // #FF000000
      THEME_DARK_SURFACE = 'Theme Dark\Surface';                                // #FF141218
      THEME_DARK_SURFACE_BRIGHT = 'Theme Dark\Surface\Bright';                  // #FF3B383E
      THEME_DARK_SURFACE_CONTAINER = 'Theme Dark\Surface\Container';            // #FF211F24
      THEME_DARK_SURFACE_CONTAINER_HIGH = 'Theme Dark\Surface\Container\High';  // #FF2B292F
      THEME_DARK_SURFACE_CONTAINER_HIGHEST = 'Theme Dark\Surface\Container\Highest';// #FF36343A
      THEME_DARK_SURFACE_CONTAINER_LOW = 'Theme Dark\Surface\Container\Low';    // #FF1D1B20
      THEME_DARK_SURFACE_CONTAINER_LOWEST = 'Theme Dark\Surface\Container\Lowest';// #FF0F0D13
      THEME_DARK_SURFACE_DIM = 'Theme Dark\Surface\Dim';                        // #FF141218
      THEME_DARK_SURFACE_TINT = 'Theme Dark\Surface\Tint';                      // #FFCFBDFE
      THEME_DARK_SURFACE_VARIANT = 'Theme Dark\Surface\Variant';                // #FF49454E
      THEME_DARK_TERTIARY = 'Theme Dark\Tertiary';                              // #FFEFB8C8
      THEME_DARK_TERTIARY_CONTAINER = 'Theme Dark\Tertiary\Container';          // #FF633B48
      THEME_DARK_TERTIARY_FIXED = 'Theme Dark\Tertiary\Fixed';                  // #FFFFD9E3
      THEME_DARK_TERTIARY_FIXED_DIM = 'Theme Dark\Tertiary\Fixed\Dim';          // #FFEFB8C8
      THEME_LIGHT_BACKGROUND = 'Theme Light\Background';                        // #FFFDF7FF
      THEME_LIGHT_ERROR = 'Theme Light\Error';                                  // #FFBA1A1A
      THEME_LIGHT_ERROR_CONTAINER = 'Theme Light\Error\Container';              // #FFFFDAD6
      THEME_LIGHT_INVERSE_ON_SURFACE = 'Theme Light\Inverse\On Surface';        // #FFF5EFF7
      THEME_LIGHT_INVERSE_PRIMARY = 'Theme Light\Inverse\Primary';              // #FFCFBDFE
      THEME_LIGHT_INVERSE_SURFACE = 'Theme Light\Inverse\Surface';              // #FF322F35
      THEME_LIGHT_ON_BACKGROUND = 'Theme Light\On Background';                  // #FF1D1B20
      THEME_LIGHT_ON_ERROR = 'Theme Light\On Error';                            // #FFFFFFFF
      THEME_LIGHT_ON_ERROR_CONTAINER = 'Theme Light\On Error\Container';        // #FF410002
      THEME_LIGHT_ON_PRIMARY = 'Theme Light\On Primary';                        // #FFFFFFFF
      THEME_LIGHT_ON_PRIMARY_CONTAINER = 'Theme Light\On Primary\Container';    // #FF201047
      THEME_LIGHT_ON_PRIMARY_FIXED = 'Theme Light\On Primary\Fixed';            // #FF201047
      THEME_LIGHT_ON_PRIMARY_FIXED_VARIANT = 'Theme Light\On Primary\Fixed\Variant';// #FF4D3D75
      THEME_LIGHT_ON_SECONDARY = 'Theme Light\On Secondary';                    // #FFFFFFFF
      THEME_LIGHT_ON_SECONDARY_CONTAINER = 'Theme Light\On Secondary\Container';// #FF1E192B
      THEME_LIGHT_ON_SECONDARY_FIXED = 'Theme Light\On Secondary\Fixed';        // #FF1E192B
      THEME_LIGHT_ON_SECONDARY_FIXED_VARIANT = 'Theme Light\On Secondary\Fixed\Variant';// #FF4A4458
      THEME_LIGHT_ON_SURFACE = 'Theme Light\On Surface';                        // #FF1D1B20
      THEME_LIGHT_ON_SURFACE_VARIANT = 'Theme Light\On Surface\Variant';        // #FF49454E
      THEME_LIGHT_ON_TERTIARY = 'Theme Light\On Tertiary';                      // #FFFFFFFF
      THEME_LIGHT_ON_TERTIARY_CONTAINER = 'Theme Light\On Tertiary\Container';  // #FF31101D
      THEME_LIGHT_ON_TERTIARY_FIXED = 'Theme Light\On Tertiary\Fixed';          // #FF31101D
      THEME_LIGHT_ON_TERTIARY_FIXED_VARIANT = 'Theme Light\On Tertiary\Fixed\Variant';// #FF633B48
      THEME_LIGHT_OUTLINE = 'Theme Light\Outline';                              // #FF7A757F
      THEME_LIGHT_OUTLINE_VARIANT = 'Theme Light\Outline\Variant';              // #FFCAC4CF
      THEME_LIGHT_PRIMARY = 'Theme Light\Primary';                              // #FF65558F
      THEME_LIGHT_PRIMARY_CONTAINER = 'Theme Light\Primary\Container';          // #FFE9DDFF
      THEME_LIGHT_PRIMARY_FIXED = 'Theme Light\Primary\Fixed';                  // #FFE9DDFF
      THEME_LIGHT_PRIMARY_FIXED_DIM = 'Theme Light\Primary\Fixed Dim';          // #FFCFBDFE
      THEME_LIGHT_SCRIM = 'Theme Light\Scrim';                                  // #FF000000
      THEME_LIGHT_SECONDARY = 'Theme Light\Secondary';                          // #FF625B71
      THEME_LIGHT_SECONDARY_CONTAINER = 'Theme Light\Secondary\Container';      // #FFE8DEF8
      THEME_LIGHT_SECONDARY_FIXED = 'Theme Light\Secondary\Fixed';              // #FFE8DEF8
      THEME_LIGHT_SECONDARY_FIXED_DIM = 'Theme Light\Secondary\Fixed\Dim';      // #FFCBC2DB
      THEME_LIGHT_SHADOW = 'Theme Light\Shadow';                                // #FF000000
      THEME_LIGHT_SURFACE = 'Theme Light\Surface';                              // #FFFDF7FF
      THEME_LIGHT_SURFACE_BRIGHT = 'Theme Light\Surface\Bright';                // #FFFDF7FF
      THEME_LIGHT_SURFACE_CONTAINER = 'Theme Light\Surface\Container';          // #FFF2ECF4
      THEME_LIGHT_SURFACE_CONTAINER_HIGH = 'Theme Light\Surface\Container\High';// #FFECE6EE
      THEME_LIGHT_SURFACE_CONTAINER_HIGHEST = 'Theme Light\Surface\Container\Highest';// #FFE6E0E9
      THEME_LIGHT_SURFACE_CONTAINER_LOW = 'Theme Light\Surface\Container\Low';  // #FFF8F2FA
      THEME_LIGHT_SURFACE_CONTAINER_LOWEST = 'Theme Light\Surface\Container\Lowest';// #FFFFFFFF
      THEME_LIGHT_SURFACE_DIM = 'Theme Light\Surface\Dim';                      // #FFDED8E0
      THEME_LIGHT_SURFACE_TINT = 'Theme Light\Surface\Tint';                    // #FF65558F
      THEME_LIGHT_SURFACE_VARIANT = 'Theme Light\Surface\Variant';              // #FFE7E0EB
      THEME_LIGHT_TERTIARY = 'Theme Light\Tertiary';                            // #FF7E5260
      THEME_LIGHT_TERTIARY_CONTAINER = 'Theme Light\Tertiary\Container';        // #FFFFD9E3
      THEME_LIGHT_TERTIARY_FIXED = 'Theme Light\Tertiary\Fixed';                // #FFFFD9E3
      THEME_LIGHT_TERTIARY_FIXED_DIM = 'Theme Light\Tertiary\Fixed\Dim';        // #FFEFB8C8
    end;

    TfgBitmaps = record
    const
      BACKGROUNDS_01 = 'Backgrounds\01';                                        
      EFFECTS_1 = 'Effects\1';                                                  
      EFFECTS_10 = 'Effects\10';                                                
      EFFECTS_11 = 'Effects\11';                                                
      EFFECTS_12 = 'Effects\12';                                                
      EFFECTS_13 = 'Effects\13';                                                
      EFFECTS_14 = 'Effects\14';                                                
      EFFECTS_15 = 'Effects\15';                                                
      EFFECTS_16 = 'Effects\16';                                                
      EFFECTS_17 = 'Effects\17';                                                
      EFFECTS_18 = 'Effects\18';                                                
      EFFECTS_19 = 'Effects\19';                                                
      EFFECTS_2 = 'Effects\2';                                                  
      EFFECTS_20 = 'Effects\20';                                                
      EFFECTS_21 = 'Effects\21';                                                
      EFFECTS_22 = 'Effects\22';                                                
      EFFECTS_23 = 'Effects\23';                                                
      EFFECTS_24 = 'Effects\24';                                                
      EFFECTS_25 = 'Effects\25';                                                
      EFFECTS_26 = 'Effects\26';                                                
      EFFECTS_27 = 'Effects\27';                                                
      EFFECTS_28 = 'Effects\28';                                                
      EFFECTS_29 = 'Effects\29';                                                
      EFFECTS_3 = 'Effects\3';                                                  
      EFFECTS_30 = 'Effects\30';                                                
      EFFECTS_31 = 'Effects\31';                                                
      EFFECTS_32 = 'Effects\32';                                                
      EFFECTS_33 = 'Effects\33';                                                
      EFFECTS_34 = 'Effects\34';                                                
      EFFECTS_35 = 'Effects\35';                                                
      EFFECTS_36 = 'Effects\36';                                                
      EFFECTS_37 = 'Effects\37';                                                
      EFFECTS_38 = 'Effects\38';                                                
      EFFECTS_39 = 'Effects\39';                                                
      EFFECTS_4 = 'Effects\4';                                                  
      EFFECTS_40 = 'Effects\40';                                                
      EFFECTS_41 = 'Effects\41';                                                
      EFFECTS_42 = 'Effects\42';                                                
      EFFECTS_43 = 'Effects\43';                                                
      EFFECTS_44 = 'Effects\44';                                                
      EFFECTS_45 = 'Effects\45';                                                
      EFFECTS_46 = 'Effects\46';                                                
      EFFECTS_47 = 'Effects\47';                                                
      EFFECTS_5 = 'Effects\5';                                                  
      EFFECTS_6 = 'Effects\6';                                                  
      EFFECTS_7 = 'Effects\7';                                                  
      EFFECTS_8 = 'Effects\8';                                                  
      EFFECTS_9 = 'Effects\9';                                                  
      EFFECTS_IMAGE_102 = 'Effects\Image 102';                                  
      PAINTER_DEMO_SHIT = 'Painter\Demo\Shit';                                  
      PAINTER_ICONS_CLEAR = 'Painter\Icons\Clear';                              
      PAINTER_ICONS_ERASER = 'Painter\Icons\Eraser';                            
      PAINTER_ICONS_PENCIL = 'Painter\Icons\Pencil';                            
    end;

    TfgFonts = record
    const
      ROBOTO = 'Roboto';                                                        
      ROBOTO_BLACK = 'Roboto Black';                                            
      ROBOTO_BOLD = 'Roboto Bold';                                              
      ROBOTO_ITALIC = 'Roboto Italic';                                          
      ROBOTO_LIGHT = 'Roboto Light';                                            
      ROBOTO_MEDIUM = 'Roboto Medium';                                          
      ROBOTO_THIN = 'Roboto Thin';                                              
    end;

    TfgImages = record
    const
      CONTROLS_APPLY = 'Controls\Apply';                                        
      CONTROLS_BAG = 'Controls\Bag';                                            
      CONTROLS_BRIGHTNESS = 'Controls\Brightness';                              
      CONTROLS_CLOSE = 'Controls\Close';                                        
      CONTROLS_CONTRAST = 'Controls\Contrast';                                  
      CONTROLS_DISLIKE = 'Controls\Dislike';                                    
      CONTROLS_DOWN = 'Controls\Down';                                          
      CONTROLS_EDIT = 'Controls\Edit';                                          
      CONTROLS_LEFT = 'Controls\Left';                                          
      CONTROLS_LIKE = 'Controls\Like';                                          
      CONTROLS_NEXT = 'Controls\Next';                                          
      CONTROLS_POWER = 'Controls\Power';                                        
      CONTROLS_PREVIOUS = 'Controls\Previous';                                  
      CONTROLS_RIGHT = 'Controls\Right';                                        
      CONTROLS_SCREENSHOT = 'Controls\Screenshot';                              
      CONTROLS_SPEED = 'Controls\Speed';                                        
      CONTROLS_UP = 'Controls\Up';                                              
      EFFECTS_CATEGORIES_ABSTRACT = 'Effects\Categories\Abstract';              
      EFFECTS_CATEGORIES_CLOCK = 'Effects\Categories\Clock';                    
      EFFECTS_CATEGORIES_GAME = 'Effects\Categories\Game';                      
      EFFECTS_CATEGORIES_HOUSE = 'Effects\Categories\House';                    
      EFFECTS_CATEGORIES_IMAGE = 'Effects\Categories\Image';                    
      EFFECTS_CATEGORIES_NATURE = 'Effects\Categories\Nature';                  
      EFFECTS_CATEGORIES_NOISE = 'Effects\Categories\Noise';                    
      EFFECTS_CATEGORIES_SPACE = 'Effects\Categories\Space';                    
      EFFECTS_CATEGORIES_WEATHER = 'Effects\Categories\Weather';                
      NAVIGATIONBAR_DASHBOARD = 'NavigationBar\Dashboard';                      
      NAVIGATIONBAR_DEVICES = 'NavigationBar\Devices';                          
      NAVIGATIONBAR_EFFECTS = 'NavigationBar\Effects';                          
      NAVIGATIONBAR_GAMES = 'NavigationBar\Games';                              
      NAVIGATIONBAR_HOME = 'NavigationBar\Home';                                
      NAVIGATIONBAR_PALETTE = 'NavigationBar\Palette';                          
      NAVIGATIONBAR_SETTINGS = 'NavigationBar\Settings';                        
      NAVIGATIONBAR_STATUS = 'NavigationBar\Status';                            
      PAINTER_ARROW_BACK = 'Painter\arrow back';                                
      PAINTER_ICONS_DOWNLOAD = 'Painter\Icons\Download';                        
      PAINTER_ICONS_OPEN = 'Painter\Icons\Open';                                
      SETTINGS_CORNER = 'Settings\Corner';                                      
      SETTINGS_DEVICE = 'Settings\Device';                                      
      SETTINGS_DIRECTION = 'Settings\Direction';                                
      SETTINGS_HEIGHT = 'Settings\Height';                                      
      SETTINGS_PASSWORD = 'Settings\Password';                                  
      SETTINGS_TEMPERATURE = 'Settings\Temperature';                            
      SETTINGS_UPDATE_INTERVAL = 'Settings\Update Interval';                    
      SETTINGS_WEATHER_SERVER = 'Settings\Weather Server';                      
      SETTINGS_WIDTH = 'Settings\Width';                                        
      SETTINGS_WIFI = 'Settings\Wifi';                                          
    end;

    TfgLottieAnimations = record
    const
      ANIMATIONS_ARCANOID = 'Animations\Arcanoid';                              
      ANIMATIONS_CLOCK = 'Animations\Clock';                                    
      ANIMATIONS_DEMO = 'Animations\Demo';                                      
      ANIMATIONS_MAZE = 'Animations\Maze';                                      
      ANIMATIONS_SNAKE = 'Animations\Snake';                                    
      ANIMATIONS_TETRIS = 'Animations\Tetris';                                  
      ANIMATIONS_TEXT = 'Animations\Text';                                      
      ANIMATIONS_WEATHER = 'Animations\Weather';                                
    end;
  public
    /// <summary>Идентификаторы ресурсов с цветами.</summary>
    class var Color: TfgColors;

    /// <summary>Идентификаторы ресурсов с картинками.</summary>
    class var Bitmap: TfgBitmaps;

    /// <summary>Идентификаторы ресурсов с векторными картинками.</summary>
    class var Images: TfgImages;

    /// <summary>Идентификаторы ресурсов с пользовательскими файлами шрифтов.</summary>
    class var Fonts: TfgFonts;

    /// <summary>Идентификаторы ресурсов с файлами анимации Lottie.</summary>
    class var LottieAnimations: TfgLottieAnimations;
  end;

var
  R: TfgAssetsConstants;

implementation

end.
