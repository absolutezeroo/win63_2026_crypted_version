package com.sulake.habbo.toolbar
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3079;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.motion.Dispose;
   import com.sulake.core.window.motion.DropBounce;
   import com.sulake.core.window.motion.EaseOut;
   import com.sulake.core.window.motion.JumpBy;
   import com.sulake.core.window.motion.Motion;
   import com.sulake.core.window.motion.Queue;
   import com.sulake.core.window.motion.Wait;
   import com.sulake.core.window.motion._SafeCls_3405;
   import com.sulake.core.window.utils._SafeCls_1989;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.roomevents.events.WiredMenuEvent;
   import com.sulake.habbo.toolbar.memenu.MeMenuNewController;
   import com.sulake.habbo.toolbar.progmenu.ProgMenuController;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class BottomBarLeft implements ILinkEventTracker
   {
      
      private static const ICON_BG_COLOR_OVER:uint = 7433577;
      
      private static const ICON_BG_COLOR_OUT:uint = 5723213;
      
      private static const ICON_MOUSE_OVER:String = "_hover";
      
      private static const ICON_MOUSE_OUT:String = "_normal";
      
      private static const COUNTER_MARGIN:int = 0;
      
      private static const ME_MENU_ICON_NAME:String = "icon_me_menu";
      
      private static const ICON_REGION_WIDTH:int = 45;
      
      private static const ICON_LABEL_HEIGHT:int = 20;
      
      private static const WINDOW_RIGHT_PADDING:int = 10;
      
      private static const COLLAPSED_MARGIN:int = 185;
      
      private static const COLLAPSE_ANIMATION_DURATION_MS:int = 140;
      
      private static const COLLAPSE_ANIMATION_FPS:int = 60;
      
      private static const DEFAULT_LOCATION:Point = new Point(0,500);
      
      private static const LANDING_VIEW_LOCATION:Point = new Point(0,500);
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4546:IEventDispatcher;
      
      private var _disposed:Boolean;
      
      private var _toolbar:HabboToolbar;
      
      private var _assets:_SafeCls_76;
      
      private var _windowManager:_SafeCls_63;
      
      private var _unseenItemCounters:_SafeCls_481;
      
      private var _SafeStr_4953:_SafeCls_1828;
      
      private var _SafeStr_8855:Boolean;
      
      private var _SafeStr_5921:BitmapData;
      
      private var _left_arrow:IRegionWindow;
      
      private var _right_arrow:IRegionWindow;
      
      private var _buttonContainer:_SafeCls_3079;
      
      private var _SafeStr_4854:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_6194:String;
      
      private var _SafeStr_4979:Timer;
      
      private var _SafeStr_6965:int = 0;
      
      private var _animationStartWidth:Number = 0;
      
      private var _animationTargetWidth:int = 0;
      
      private var _animationStartAreaWidth:Number = 0;
      
      private var _animationTargetAreaWidth:int = 0;
      
      private var _currentToolbarAreaWidth:int = 0;
      
      private var _animationSourceLayout:Object;
      
      private var _animationTargetLayout:Object;
      
      private var _SafeStr_7701:Boolean = false;
      
      private var _SafeStr_9668:Boolean = false;
      
      private var _SafeStr_6995:String;
      
      private var _SafeStr_9905:int;
      
      private var _SafeStr_9489:int;
      
      private var _SafeStr_10024:int;
      
      private var _SafeStr_9944:int;
      
      private var _SafeStr_9005:int;
      
      private var _SafeStr_5022:Boolean = false;
      
      private var _SafeStr_5486:MeMenuNewController;
      
      private var _SafeStr_5538:ProgMenuController;
      
      public function BottomBarLeft(param1:HabboToolbar, param2:_SafeCls_63, param3:_SafeCls_76, param4:IEventDispatcher)
      {
         var _loc5_:_SafeCls_1828 = null;
         super();
         _toolbar = param1;
         _windowManager = param2;
         _assets = param3;
         _SafeStr_4546 = param4;
         _SafeStr_5486 = new MeMenuNewController(_toolbar,this);
         _SafeStr_5538 = new ProgMenuController(_toolbar,this);
         _unseenItemCounters = new _SafeCls_481();
         var _loc13_:XmlAsset = param3.getAssetByName("bottom_bar_left_xml") as XmlAsset;
         _window = param2.buildFromXML(_loc13_.content as XML) as _SafeCls_1828;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _window.addEventListener("WE_PARENT_RESIZED",onParentResized);
         _window.clipping = true;
         _buttonContainer = _window.getChildByName("toolbar_items") as _SafeCls_3079;
         if(_buttonContainer != null)
         {
            _buttonContainer.clipping = true;
         }
         var _loc14_:_SafeCls_1828 = _window.getChildByName("arrow_container_left") as _SafeCls_1828;
         var _loc10_:_SafeCls_1828 = _window.getChildByName("arrow_container_right") as _SafeCls_1828;
         _left_arrow = _loc14_.getChildByName("collapse_left") as IRegionWindow;
         _right_arrow = _loc10_.getChildByName("collapse_right") as IRegionWindow;
         if(_left_arrow)
         {
            _left_arrow.addEventListener("WME_CLICK",onCollapseToolsBar);
         }
         if(_right_arrow)
         {
            _right_arrow.addEventListener("WME_CLICK",onCollapseToolsBar);
         }
         _SafeStr_4854 = _buttonContainer.getChildByName("line") as IStaticBitmapWrapperWindow;
         var _loc9_:Array = [];
         _window.groupChildrenWithTag("TOGGLE",_loc9_,-1);
         for each(var _loc7_ in _loc9_)
         {
            if(_loc7_ && _loc7_ is IRegionWindow)
            {
               _loc7_.addEventListener("WME_CLICK",onIconClick);
            }
         }
         iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"),false);
         iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY"),false);
         iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_WIRED_MENU"),false);
         var _loc12_:Boolean = param1.getBoolean("games_icon_enabled");
         if(_loc12_)
         {
            iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_GAMES"),true);
         }
         else
         {
            iconVisibility(HabboToolbarIconEnum.getIconName("HTIE_ICON_GAMES"),false);
         }
         var _loc11_:XmlAsset = param3.getAssetByName("new_items_label_xml") as XmlAsset;
         _SafeStr_4953 = param2.buildFromXML(_loc11_.content as XML,2) as _SafeCls_1828;
         if(_SafeStr_4953 == null)
         {
            throw new Error("Failed to construct toolbar label from XML!");
         }
         _loc5_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR")) as _SafeCls_1828;
         if(_loc5_)
         {
            _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR"),_loc5_);
         }
         _loc5_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU")) as _SafeCls_1828;
         if(_loc5_)
         {
            _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"),_loc5_);
         }
         _loc5_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY")) as _SafeCls_1828;
         if(_loc5_)
         {
            _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY"),_loc5_);
         }
         var _loc8_:_SafeCls_1828 = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE")) as _SafeCls_1828;
         _loc8_.addChild(_SafeStr_4953);
         _windowManager.registerHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE"),_loc8_);
         var _loc15_:ITextWindow = _SafeStr_4953.findChildByName("new_textfield") as ITextWindow;
         var _loc6_:ILocalization = param1.localization.getLocalizationRaw("toolbar.new_additions.notification");
         if(_loc6_ != null)
         {
            _loc15_.text = _loc6_.value;
         }
         _SafeStr_4953.visible = false;
         _SafeStr_4953.x = _loc8_.width - _SafeStr_4953.width - 0;
         _SafeStr_4953.y = 0;
         _SafeStr_8855 = isNewItemsNotificationEnabled();
         _SafeStr_4979 = new Timer(1000 / 60);
         _SafeStr_4979.addEventListener("timer",onAnimationTimer);
         checkSize();
         (param1 as _SafeCls_50).context.addLinkEventTracker(this);
      }
      
      private function onPanicButton(param1:WindowMouseEvent, param2:*) : void
      {
         _toolbar.toggleWindowVisibility("PANIC");
      }
      
      private function onParentResized(param1:_SafeCls_1884) : void
      {
         checkSize();
      }
      
      private function checkSize() : void
      {
         if(!_window || !_windowManager)
         {
            return;
         }
         _left_arrow.visible = !_SafeStr_5022;
         _right_arrow.visible = _SafeStr_5022;
         _window.y = _window.desktop.height - _window.height;
         _window.width = 45 * calculateNewWidth() + 10 + 150;
         if(!_SafeStr_5022)
         {
            if(_SafeStr_5486 != null)
            {
               _SafeStr_5486.reposition();
            }
            if(_SafeStr_5538 != null)
            {
               _SafeStr_5538.reposition();
            }
         }
         _currentToolbarAreaWidth = computeToolbarAreaWidth();
         _window.invalidate();
      }
      
      private function computeToolbarAreaWidth() : int
      {
         if(!_SafeStr_4854 || !_SafeStr_4854.parent)
         {
            return 0;
         }
         return _SafeStr_5022 ? 185 : _SafeStr_4854.x + _SafeStr_4854.parent.x;
      }
      
      private function captureToggleLayout() : Object
      {
         var _loc3_:Array = [];
         var _loc1_:Object = {};
         _window.groupChildrenWithTag("TOGGLE",_loc3_,-1);
         for each(var _loc2_ in _loc3_)
         {
            if(_loc2_ != null)
            {
               _loc1_[_loc2_.name] = {
                  "visible":_loc2_.visible,
                  "x":_loc2_.x
               };
            }
         }
         if(_SafeStr_4854 != null)
         {
            _loc1_[_SafeStr_4854.name] = {
               "visible":_SafeStr_4854.visible,
               "x":_SafeStr_4854.x
            };
         }
         return _loc1_;
      }
      
      private function applyAnimatedToggleLayout(param1:Number) : void
      {
         var _loc10_:Object = null;
         var _loc12_:Object = null;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc2_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc14_:Object = null;
         var _loc4_:Object = null;
         var _loc15_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:Number = NaN;
         var _loc13_:Number = NaN;
         if(_animationSourceLayout == null || _animationTargetLayout == null || _window == null)
         {
            return;
         }
         var _loc11_:Array = [];
         _window.groupChildrenWithTag("TOGGLE",_loc11_,-1);
         for each(var _loc3_ in _loc11_)
         {
            if(_loc3_ != null)
            {
               _loc10_ = _animationSourceLayout[_loc3_.name];
               _loc12_ = _animationTargetLayout[_loc3_.name];
               _loc5_ = _loc10_ != null && _loc10_.visible;
               _loc6_ = _loc12_ != null && _loc12_.visible;
               if(!_loc5_ && !_loc6_)
               {
                  _loc3_.visible = false;
                  _loc3_.blend = 1;
               }
               else
               {
                  _loc3_.visible = true;
                  _loc2_ = Number(_loc10_ != null ? _loc10_.x : (_loc12_ != null ? _loc12_.x : _loc3_.x));
                  _loc9_ = Number(_loc12_ != null ? _loc12_.x : _loc2_);
                  _loc3_.x = Math.round(_loc2_ + (_loc9_ - _loc2_) * param1);
                  if(_loc5_ && _loc6_)
                  {
                     _loc3_.blend = 1;
                  }
                  else if(_loc5_)
                  {
                     _loc3_.blend = 1 - param1;
                  }
                  else
                  {
                     _loc3_.blend = param1;
                  }
               }
            }
         }
         if(_SafeStr_4854 != null)
         {
            _loc14_ = _animationSourceLayout[_SafeStr_4854.name];
            _loc4_ = _animationTargetLayout[_SafeStr_4854.name];
            _loc15_ = _loc14_ != null && _loc14_.visible;
            _loc7_ = _loc4_ != null && _loc4_.visible;
            if(!_loc15_ && !_loc7_)
            {
               _SafeStr_4854.visible = false;
            }
            else
            {
               _SafeStr_4854.visible = true;
               _loc8_ = Number(_loc14_ != null ? _loc14_.x : (_loc4_ != null ? _loc4_.x : _SafeStr_4854.x));
               _loc13_ = Number(_loc4_ != null ? _loc4_.x : _loc8_);
               _SafeStr_4854.x = int(Math.round(_loc8_ + (_loc13_ - _loc8_) * param1));
            }
         }
      }
      
      private function clearAnimatedToggleLayout() : void
      {
         if(_buttonContainer != null)
         {
            _buttonContainer.setAutoRearrange(true);
         }
         if(_window == null)
         {
            _animationSourceLayout = null;
            _animationTargetLayout = null;
            return;
         }
         var _loc2_:Array = [];
         _window.groupChildrenWithTag("TOGGLE",_loc2_,-1);
         for each(var _loc1_ in _loc2_)
         {
            if(_loc1_ != null)
            {
               _loc1_.blend = 1;
            }
         }
         _animationSourceLayout = null;
         _animationTargetLayout = null;
      }
      
      private function startCollapseAnimation(param1:int, param2:int, param3:int, param4:int, param5:Boolean = false, param6:Boolean = false, param7:String = null, param8:Object = null, param9:Object = null) : void
      {
         if(_SafeStr_4979 == null)
         {
            if(param5 && param7 != null)
            {
               _SafeStr_5022 = param6;
               setToolbarState(param7);
            }
            applyAnimationFrame(param2,param4);
            return;
         }
         _SafeStr_4979.reset();
         _SafeStr_6965 = 0;
         _animationStartWidth = param1;
         _animationTargetWidth = param2;
         _animationStartAreaWidth = param3;
         _animationTargetAreaWidth = param4;
         _animationSourceLayout = param8;
         _animationTargetLayout = param9;
         _SafeStr_7701 = param5;
         _SafeStr_9668 = param6;
         _SafeStr_6995 = param7;
         if(_buttonContainer != null && param8 != null && param9 != null)
         {
            _buttonContainer.setAutoRearrange(false);
            applyAnimatedToggleLayout(0);
         }
         applyAnimationFrame(param1,param3);
         _SafeStr_4979.start();
      }
      
      private function applyAnimationFrame(param1:int, param2:int) : void
      {
         if(_window == null)
         {
            return;
         }
         _window.width = param1;
         _currentToolbarAreaWidth = param2;
         _window.invalidate();
         if(_toolbar != null && _toolbar.roomUI != null)
         {
            _toolbar.roomUI.triggerbottomBarResize();
         }
      }
      
      private function onAnimationTimer(param1:TimerEvent) : void
      {
         if(_window == null || _SafeStr_4979 == null)
         {
            return;
         }
         _SafeStr_6965 += int(_SafeStr_4979.delay);
         var _loc4_:Number = Math.min(1,_SafeStr_6965 / 140);
         var _loc2_:Number = 1 - Math.pow(1 - _loc4_,3);
         var _loc5_:int = Math.round(_animationStartWidth + (_animationTargetWidth - _animationStartWidth) * _loc2_);
         var _loc3_:int = Math.round(_animationStartAreaWidth + (_animationTargetAreaWidth - _animationStartAreaWidth) * _loc2_);
         applyAnimatedToggleLayout(_loc2_);
         applyAnimationFrame(_loc5_,_loc3_);
         if(_loc4_ >= 1)
         {
            _SafeStr_4979.stop();
            if(_SafeStr_7701 && _SafeStr_6995 != null)
            {
               _SafeStr_5022 = _SafeStr_9668;
               setToolbarState(_SafeStr_6995);
            }
            clearAnimatedToggleLayout();
            applyAnimationFrame(_animationTargetWidth,_animationTargetAreaWidth);
            _SafeStr_7701 = false;
            _SafeStr_6995 = null;
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5486 != null)
         {
            _SafeStr_5486.dispose();
            _SafeStr_5486 = null;
         }
         if(_SafeStr_5538 != null)
         {
            _SafeStr_5538.dispose();
            _SafeStr_5538 = null;
         }
         if(_SafeStr_5921 != null)
         {
            _SafeStr_5921.dispose();
            _SafeStr_5921 = null;
         }
         if(_unseenItemCounters != null)
         {
            _unseenItemCounters.dispose();
            _unseenItemCounters = null;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_4953 != null)
         {
            _SafeStr_4953.dispose();
            _SafeStr_4953 = null;
         }
         if(_SafeStr_4979 != null)
         {
            _SafeStr_4979.removeEventListener("timer",onAnimationTimer);
            _SafeStr_4979.stop();
            _SafeStr_4979 = null;
         }
         clearAnimatedToggleLayout();
         if(_windowManager)
         {
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR"));
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"));
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_INVENTORY"));
            _windowManager.unregisterHintWindow(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE"));
         }
         if(_toolbar)
         {
            (_toolbar as _SafeCls_50).context.removeLinkEventTracker(this);
            _toolbar = null;
         }
         _windowManager = null;
         _assets = null;
         _disposed = true;
         if(_SafeStr_4546)
         {
            _SafeStr_4546 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      private function disableCatalogIcon() : void
      {
         var _loc1_:_SafeCls_1828 = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE")) as _SafeCls_1828;
         _loc1_.blend = 0.5;
         _loc1_.disable();
      }
      
      public function onCatalogEvent(param1:CatalogEvent) : void
      {
         var _loc2_:_SafeCls_1828 = null;
         var _loc3_:String = null;
         switch(param1.type)
         {
            case "CATALOG_INITIALIZED":
               _loc2_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE")) as _SafeCls_1828;
               _loc2_.blend = 1;
               _loc2_.enable();
               _loc3_ = _toolbar.getProperty("open.catalog.page");
               if(_loc3_.length > 0 && _toolbar.catalog)
               {
                  _toolbar.catalog.openCatalogPage("hc_membership");
                  _toolbar.setProperty("open.catalog.page","");
               }
               break;
            case "CATALOG_NOT_READY":
               disableCatalogIcon();
               break;
            case "CATALOG_NEW_ITEMS_SHOW":
               if(_SafeStr_4953 != null && _SafeStr_8855)
               {
                  _SafeStr_4953.visible = true;
               }
               break;
            case "CATALOG_NEW_ITEMS_HIDE":
               if(_SafeStr_4953 != null)
               {
                  _SafeStr_4953.visible = false;
               }
         }
      }
      
      public function onWiredMenuEvent(param1:WiredMenuEvent) : void
      {
         var _loc2_:_SafeCls_1828 = null;
         var _loc3_:String = param1.type;
         if("WIRED_MENU_BUTTON_PREFERENCE_CHANGED" === _loc3_)
         {
            _loc2_ = _window.findChildByName(HabboToolbarIconEnum.getIconName("HTIE_ICON_WIRED_MENU")) as _SafeCls_1828;
            _loc2_.visible = _toolbar.roomEvents != null && _toolbar.roomEvents.showToolbarMenuButton();
         }
         checkSize();
      }
      
      public function getToolbarState() : String
      {
         return _SafeStr_6194;
      }
      
      public function setToolbarState(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc6_:Boolean = false;
         if(param1 == "HTE_STATE_HIDDEN")
         {
            _window.visible = false;
            return;
         }
         _window.visible = true;
         if(param1 != "HTE_STATE_COLLAPSED")
         {
            _SafeStr_6194 = param1;
         }
         var _loc7_:Array = [];
         _window.groupChildrenWithTag("TOGGLE",_loc7_,-1);
         switch(param1)
         {
            case "HTE_STATE_GAME_CENTER_VIEW":
               _loc3_ = "VISIBLE_GAME_CENTER";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HTE_STATE_HOTEL_VIEW":
               _loc3_ = "VISIBLE_HOTEL";
               _window.position = LANDING_VIEW_LOCATION;
               break;
            case "HTE_STATE_NOOB_NOT_HOME":
               _loc3_ = "VISIBLE_NOOB";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HETE_STATE_NOOB_HOME":
               _loc3_ = "VISIBLE_ROOM";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HTE_STATE_ROOM_VIEW":
               _loc3_ = "VISIBLE_ROOM";
               _window.position = DEFAULT_LOCATION;
               break;
            case "HTE_STATE_COLLAPSED":
               _loc3_ = "VISIBLE_COLLAPSED";
               _window.position = DEFAULT_LOCATION;
         }
         var _loc4_:Boolean = param1 == "HTE_STATE_ROOM_VIEW" || param1 == "HETE_STATE_NOOB_HOME" || param1 == "HTE_STATE_NOOB_NOT_HOME" || _SafeStr_5022 && (_SafeStr_6194 == "HTE_STATE_ROOM_VIEW" || _SafeStr_6194 == "HETE_STATE_NOOB_HOME" || _SafeStr_6194 == "HTE_STATE_NOOB_NOT_HOME");
         for each(var _loc2_ in _loc7_)
         {
            if(_loc2_)
            {
               _loc2_.visible = _loc2_.tags.indexOf(_loc3_) >= 0;
               if(_loc2_.name == "STORIES" && !_SafeStr_5022)
               {
                  _loc2_.visible &&= _toolbar.getBoolean("toolbar.stories.enabled");
               }
               else if(_loc2_.name == "BUILDER" && !_SafeStr_5022)
               {
                  _loc2_.visible &&= _toolbar.getBoolean("builders.club.enabled");
               }
               else if(_loc2_.name == "GAMES")
               {
                  _loc2_.visible &&= _toolbar.getBoolean("games_icon_enabled");
               }
               else if(_loc2_.name == "CAMERA")
               {
                  _loc5_ = _toolbar.getProperty("camera.launch.ui.position");
                  _loc6_ = _toolbar.sessionDataManager.isPerkAllowed("CAMERA");
                  _loc2_.visible &&= _loc4_ && _loc5_ == "bottom-icons" && _loc6_;
               }
               else if(_loc2_.name == "WIRED_MENU")
               {
                  _loc2_.visible &&= _loc4_ && _toolbar.roomEvents != null && _toolbar.roomEvents.showToolbarMenuButton();
               }
            }
         }
         checkSize();
      }
      
      public function iconVisibility(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1828 = _window.findChildByName(param1) as _SafeCls_1828;
         if(_loc3_)
         {
            _loc3_.visible = param2;
         }
         checkSize();
      }
      
      public function calculateNewWidth() : int
      {
         var _loc3_:Array = [];
         var _loc2_:int = 1;
         _window.groupChildrenWithTag("TOGGLE",_loc3_,-1);
         for each(var _loc1_ in _loc3_)
         {
            if(_loc1_ && _loc1_.visible)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      private function onNaviHover(param1:WindowMouseEvent) : void
      {
         var _loc2_:Rectangle = null;
         if(_toolbar.navigator == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "WME_OVER":
               _loc2_ = getIconLocation("HTIE_ICON_NAVIGATOR");
               _toolbar.navigator.showToolbarHover(new Point(_loc2_.right + 15,_loc2_.y));
               break;
            case "WME_OUT":
               _toolbar.navigator.hideToolbarHover(true);
         }
      }
      
      private function onIconHoverMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_1828 = param1.target as _SafeCls_1828;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:_SafeCls_2254 = _loc2_.findChildByTag("ICON_BORDER") as _SafeCls_2254;
         var _loc4_:_SafeCls_1989 = _loc2_.findChildByTag("ICON_BMP") as _SafeCls_1989;
         _SafeCls_51.log(param1);
         switch(param1.type)
         {
            case "WME_OVER":
               setIconHoverState(_loc4_,"_hover");
               setIconBgHoverState(_loc3_,"_hover");
               if(param1.target.name == "NAVIGATOR")
               {
                  onNaviHover(param1);
               }
               break;
            case "WME_OUT":
               setIconHoverState(_loc4_,"_normal");
               setIconBgHoverState(_loc3_,"_normal");
               if(param1.target.name == "NAVIGATOR")
               {
                  onNaviHover(param1);
               }
         }
      }
      
      private function setIconHoverState(param1:_SafeCls_1989, param2:String) : void
      {
         var _loc3_:IStaticBitmapWrapperWindow = null;
         var _loc4_:_SafeCls_2133 = null;
         if(param1 is IStaticBitmapWrapperWindow)
         {
            _loc3_ = param1 as IStaticBitmapWrapperWindow;
            _loc3_.assetUri = _loc3_.name + param2;
         }
         else if(param1 is _SafeCls_2133)
         {
            _loc4_ = param1 as _SafeCls_2133;
            if(_loc4_.name == "icon_me_menu")
            {
               _loc4_.bitmap = _SafeStr_5921;
            }
         }
      }
      
      private function setIconBgHoverState(param1:_SafeCls_1828, param2:String) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2 == "_hover")
         {
            param1.color = 7433577;
         }
         else
         {
            param1.color = 5723213;
         }
      }
      
      private function onIconClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:String = _SafeCls_1728(param1.target).name;
         _toolbar.toggleWindowVisibility(_loc2_);
         _windowManager.hideMatchingHint(_loc2_);
      }
      
      public function setIconBitmap(param1:String, param2:BitmapData) : void
      {
         var _loc3_:String = null;
         if(!param2)
         {
            return;
         }
         var _loc5_:String = param1;
         if("HTIE_ICON_MEMENU" === _loc5_)
         {
            _loc3_ = "icon_me_menu";
            setMeMenuIconBitmaps(param2);
         }
         var _loc4_:_SafeCls_1989 = _window.findChildByName(_loc3_) as _SafeCls_1989;
         if(_loc4_ != null)
         {
            setIconHoverState(_loc4_,"_normal");
         }
      }
      
      private function getIconName(param1:String) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case "HTIE_ICON_CATALOGUE":
               _loc2_ = "icons_toolbar_catalogue";
               break;
            case "HTIE_ICON_INVENTORY":
               _loc2_ = "icons_toolbar_inventory";
               break;
            case "HTIE_ICON_MEMENU":
               _loc2_ = "MEMENU";
               break;
            case "HTIE_ICON_NAVIGATOR":
               _loc2_ = "icons_toolbar_navigator";
               break;
            case "HTIE_ICON_PROGRESSION":
               _loc2_ = "icons_toolbar_progression";
               break;
            case "HTIE_ICON_GAMES":
               _loc2_ = "icons_toolbar_games";
               break;
            case "HTIE_ICON_STORIES":
               _loc2_ = "icons_toolbar_stories";
               break;
            case "HTIE_ICON_RECEPTION":
               _loc2_ = "icons_toolbar_reception";
               break;
            case "HTIE_ICON_BUILDER":
               _loc2_ = "icons_toolbar_builder";
               break;
            case "HTIE_ICON_CAMERA":
               _loc2_ = "icons_toolbar_camera";
               break;
            case "HTIE_ICON_WIRED_MENU":
               _loc2_ = "icons_toolbar_wired_menu";
         }
         return _loc2_;
      }
      
      public function getIconLocation(param1:String) : Rectangle
      {
         var _loc4_:_SafeCls_1728 = null;
         var _loc2_:Rectangle = new Rectangle();
         var _loc5_:String = null;
         _loc5_ = getIconName(param1);
         if(_loc5_ != null)
         {
            _loc4_ = _window.findChildByName(_loc5_);
         }
         if(_loc4_ != null && _loc4_.visible)
         {
            _loc4_.getGlobalRectangle(_loc2_);
            return _loc2_;
         }
         var _loc3_:Rectangle = _SafeStr_5486.getIconPosition(param1);
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc3_ = _SafeStr_5538.getIconPosition(param1);
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         return null;
      }
      
      public function geIcon(param1:String) : _SafeCls_1728
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:String = getIconName(param1);
         _loc3_ = _window.findChildByName(_loc2_);
         if(!_loc3_)
         {
            _loc3_ = _SafeStr_5486.getIcon(param1);
         }
         if(!_loc3_)
         {
            _loc3_ = _SafeStr_5538.getIcon(param1);
         }
         return _loc3_;
      }
      
      private function setMeMenuIconBitmaps(param1:BitmapData) : void
      {
         if(_SafeStr_5921 != null)
         {
            _SafeStr_5921.dispose();
         }
         if(param1 != null)
         {
            _SafeStr_5921 = param1.clone();
         }
         param1.dispose();
      }
      
      public function setUnseenItemCount(param1:String, param2:int) : void
      {
         var _loc3_:_SafeCls_1828 = getUnseenItemCounter(param1);
         if(!_loc3_)
         {
            return;
         }
         if(param2 < 0)
         {
            _loc3_.visible = true;
            _loc3_.findChildByName("count").caption = " ";
         }
         else if(param2 > 0)
         {
            _loc3_.visible = true;
            _loc3_.findChildByName("count").caption = param2.toString();
         }
         else
         {
            _loc3_.visible = false;
         }
      }
      
      public function getUnseenItemCounter(param1:String) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1828 = null;
         var _loc4_:String = HabboToolbarIconEnum.getIconName(param1);
         if(!_loc4_)
         {
            _SafeCls_51.log("[Toolbar] Unknown icon type for unseen item counter for iconId: " + param1);
         }
         var _loc3_:_SafeCls_1828 = _unseenItemCounters.getValue(param1) as _SafeCls_1828;
         if(!_loc3_)
         {
            _loc3_ = _windowManager.createUnseenItemCounter();
            _loc2_ = _window.findChildByName(_loc4_) as _SafeCls_1828;
            if(_loc2_)
            {
               if(param1 == "HTIE_ICON_MEMENU")
               {
                  _loc3_.setParamFlag(16,false);
               }
               _loc2_.addChild(_loc3_);
               _loc3_.x = _loc2_.width - _loc3_.width - 0;
               _loc3_.y = 0;
               _unseenItemCounters.add(param1,_loc3_);
            }
         }
         return _loc3_;
      }
      
      public function isNewItemsNotificationEnabled() : Boolean
      {
         return _toolbar.getBoolean("toolbar.new_additions.notification.enabled");
      }
      
      public function animateToIcon(param1:String, param2:BitmapData, param3:int, param4:int) : Motion
      {
         var _loc14_:_SafeCls_1728 = null;
         var _loc16_:int = param2 ? param2.width : 20;
         var _loc19_:int = param2 ? param2.height : 20;
         var _loc18_:_SafeCls_2133 = _windowManager.create("ToolBarTransition",21,0,0,new Rectangle(param3,param4,_loc16_,_loc19_)) as _SafeCls_2133;
         if(param2)
         {
            _loc18_.bitmap = param2;
            _loc18_.disposesBitmap = true;
            _loc18_.filters = [new GlowFilter(16777215,1,2,2,255,1,false,false)];
         }
         _windowManager.getDesktop(2).addChild(_loc18_);
         var _loc7_:String = null;
         _loc7_ = getIconName(param1);
         if(_loc7_ != null)
         {
            _loc14_ = _window.findChildByName(_loc7_);
         }
         if(!_loc14_)
         {
            _loc18_.dispose();
            return null;
         }
         var _loc12_:Rectangle = new Rectangle();
         _loc18_.getGlobalRectangle(_loc12_);
         var _loc10_:Rectangle = new Rectangle();
         _loc14_.getGlobalRectangle(_loc10_);
         var _loc13_:int = _loc12_.x - _loc10_.x;
         var _loc15_:int = _loc12_.y - _loc10_.y;
         var _loc5_:Number = Math.sqrt(_loc13_ * _loc13_ + _loc15_ * _loc15_);
         var _loc8_:int = 500 - Math.abs(1 / _loc5_ * 100 * 500 * 0.5);
         var _loc17_:String = "ToolBarBouncing[ " + _loc7_ + " ]";
         if(!_SafeCls_3405.getMotionByTag(_loc17_))
         {
            _SafeCls_3405.runMotion(new Queue(new Wait(_loc8_ + 8),new DropBounce(_loc14_,400,12))).tag = _loc17_;
         }
         var _loc6_:Motion = new Queue(new EaseOut(new JumpBy(_loc18_,_loc8_,_loc10_.x - _loc12_.x + 20,_loc10_.y - _loc12_.y,100,1),1),new Dispose(_loc18_));
         return _SafeCls_3405.runMotion(_loc6_);
      }
      
      public function set onDuty(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName("guide_icon");
         if(_loc2_ != null)
         {
            _loc2_.visible = param1;
         }
      }
      
      public function set unseenAchievementCount(param1:int) : void
      {
         _SafeStr_9489 = param1;
      }
      
      public function set unseenDailyTasksCount(param1:int) : void
      {
         _SafeStr_10024 = param1;
      }
      
      public function set unseenRewardTrackRewardsCount(param1:int) : void
      {
         _SafeStr_9944 = param1;
      }
      
      public function set unseenMiniMailMessageCount(param1:int) : void
      {
         _SafeStr_9905 = param1;
      }
      
      public function set unseenForumsCount(param1:int) : void
      {
         _SafeStr_9005 = param1;
      }
      
      public function get unseenMeMenuCount() : int
      {
         return _SafeStr_9905 + _SafeStr_9005;
      }
      
      public function get unseenProgMenuCount() : int
      {
         return _SafeStr_9489 + _SafeStr_10024 + _SafeStr_9944;
      }
      
      public function get memenu() : MeMenuNewController
      {
         return _SafeStr_5486;
      }
      
      public function get progmenu() : ProgMenuController
      {
         return _SafeStr_5538;
      }
      
      public function get linkPattern() : String
      {
         return "toolbar/";
      }
      
      private function onCollapseToolsBar(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4979 != null && _SafeStr_4979.running)
         {
            return;
         }
         var _loc3_:int = int(_window ? _window.width : 0);
         var _loc8_:int = _currentToolbarAreaWidth;
         var _loc2_:String = _SafeStr_6194 ?? "HTE_STATE_ROOM_VIEW";
         var _loc6_:Boolean = _SafeStr_5022;
         var _loc9_:String = _loc6_ ? "HTE_STATE_COLLAPSED" : _loc2_;
         var _loc7_:Boolean = !_loc6_;
         var _loc4_:String = _loc7_ ? "HTE_STATE_COLLAPSED" : _loc2_;
         var _loc11_:Object = captureToggleLayout();
         _SafeStr_5022 = _loc7_;
         setToolbarState(_loc4_);
         var _loc12_:int = int(_window ? _window.width : 0);
         var _loc10_:int = _currentToolbarAreaWidth;
         var _loc5_:Object = captureToggleLayout();
         _SafeStr_5022 = _loc6_;
         setToolbarState(_loc9_);
         startCollapseAnimation(_loc3_,_loc12_,_loc8_,_loc10_,true,_loc7_,_loc4_,_loc11_,_loc5_);
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "memenu":
               memenu.toggleVisibility();
               break;
            case "highlight":
               if(_loc2_.length <= 2)
               {
                  return;
               }
               switch(_loc2_[2])
               {
                  case "catalog":
                     _windowManager.showHint(HabboToolbarIconEnum.getIconName("HTIE_ICON_CATALOGUE"));
                     break;
                  case "navigator":
                     _windowManager.showHint(HabboToolbarIconEnum.getIconName("HTIE_ICON_NAVIGATOR"));
                     break;
                  case "memenu":
                     _windowManager.showHint(HabboToolbarIconEnum.getIconName("HTIE_ICON_MEMENU"));
               }
               break;
            default:
               _SafeCls_51.log("Toolbar unknown link-type received: " + _loc2_[1]);
         }
      }
      
      public function getToolbarAreaWidth() : int
      {
         if(!_SafeStr_4854 || !_SafeStr_4854.parent)
         {
            return 0;
         }
         return _currentToolbarAreaWidth;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1989 = "_-01T"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_3079 = "_-8V"
 * @identifier _SafeCls_3405 = "_-V25"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4854 = "_-vn"
 * @identifier _SafeStr_4953 = "_-EF"
 * @identifier _SafeStr_4979 = "_-G2Z"
 * @identifier _SafeStr_5022 = "_-B19"
 * @identifier _SafeStr_5486 = "_-w5"
 * @identifier _SafeStr_5538 = "_-J1V"
 * @identifier _SafeStr_5921 = "_-2i"
 * @identifier _SafeStr_6194 = "_-I23"
 * @identifier _SafeStr_6965 = "_-ue"
 * @identifier _SafeStr_6995 = "_-Kd"
 * @identifier _SafeStr_7701 = "_-520"
 * @identifier _SafeStr_8855 = "_-v1Q"
 * @identifier _SafeStr_9005 = "_-f1U"
 * @identifier _SafeStr_9489 = "_-dr"
 * @identifier _SafeStr_9668 = "_-H1Q"
 * @identifier _SafeStr_9905 = "_-WG"
 * @identifier _SafeStr_9944 = "_-U1e"
 * @identifier _SafeStr_10024 = "_-E15"
 */
