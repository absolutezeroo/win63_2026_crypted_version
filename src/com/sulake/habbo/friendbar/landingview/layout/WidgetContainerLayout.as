package com.sulake.habbo.friendbar.landingview.layout
{
   import _SafePkg_2684._SafeCls_2827;
   import _SafePkg_2435._SafeCls_3601;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISlotAwareWidget;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class WidgetContainerLayout implements _SafeCls_64
   {
      
      private static const WIDGET_COLORABLE_TEXTELEMENT_TAG:String = "COLORABLE";
      
      private static const _SafeStr_10667:int = 0;
      
      private static const DEFAULT_LAYOUT:String = "landing_view_default_dynamic_layout";
      
      private static const GENERIC_RECEPTION_LAYOUT:String = "landing_view_generic_reception";
      
      private static const WIDGET_PLACEHOLDER_PREFIX:String = "widget_placeholder_";
      
      private static const _SafeStr_9021:Array = ["background_back","background_front","background_gradient_top","background_hotel_top","background_gradient","background_right","background_horizon","background_left","background_left_bottom"];
      
      protected var _landingView:HabboLandingView;
      
      protected var _window:_SafeCls_1828;
      
      protected var _dynamicWidgetLayout:DynamicLayoutManager;
      
      protected var _SafeStr_6106:MovingBackgroundObjects;
      
      protected var _orgWindowWidth:int;
      
      protected var _SafeStr_9854:int;
      
      private var _SafeStr_4569:Array = [];
      
      private var _SafeStr_6053:CommonWidgetSettings;
      
      private var _schedulingStr:String;
      
      public function WidgetContainerLayout(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
         registerFixedWidgets();
         _SafeStr_6106 = new MovingBackgroundObjects(_landingView);
         _SafeStr_6053 = new CommonWidgetSettings(_landingView);
         param1.registerUpdateReceiver(this,1000);
      }
      
      private static function getColorizableElements(param1:_SafeCls_1828) : Array
      {
         var _loc2_:Array = new Array(0);
         param1.groupChildrenWithTag("COLORABLE",_loc2_,-1);
         return _loc2_;
      }
      
      public static function applyColorizableWidgetTextColor(param1:_SafeCls_1828, param2:uint) : void
      {
         if(param1 == null)
         {
            return;
         }
         for each(var _loc3_ in getColorizableElements(param1))
         {
            _loc3_.textColor = param2;
         }
      }
      
      public static function applyColorizableWidgetEtchingColor(param1:_SafeCls_1828, param2:uint) : void
      {
         if(param1 == null)
         {
            return;
         }
         for each(var _loc3_ in getColorizableElements(param1))
         {
            _loc3_.etchingColor = param2;
         }
      }
      
      public static function applyColorizableWidgetEtchingPosition(param1:_SafeCls_1828, param2:String) : void
      {
         if(param1 == null)
         {
            return;
         }
         for each(var _loc3_ in getColorizableElements(param1))
         {
            _loc3_.etchingPosition = param2;
         }
      }
      
      public static function applyCommonWidgetSettings(param1:_SafeCls_1828, param2:CommonWidgetSettings) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param2.isTextColorSet || param2.isEtchingColorSet || param2.isEtchingPositionSet)
         {
            for each(var _loc3_ in getColorizableElements(param1))
            {
               _loc3_.textColor = param2.isTextColorSet ? param2.textColor : _loc3_.textColor;
               _loc3_.etchingColor = param2.isEtchingColorSet ? param2.etchingColor : _loc3_.etchingColor;
               _loc3_.etchingPosition = param2.isEtchingPositionSet ? param2.etchingPosition : _loc3_.etchingPosition;
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            _SafeStr_6106.update(param1);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function dispose() : void
      {
         if(_landingView)
         {
            _landingView.removeUpdateReceiver(this);
         }
         _landingView = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_4569)
         {
            for each(var _loc1_ in _SafeStr_4569)
            {
               _loc1_.dispose();
            }
            _SafeStr_4569 = null;
         }
         if(_SafeStr_6106)
         {
            _SafeStr_6106.dispose();
            _SafeStr_6106 = null;
         }
         if(_dynamicWidgetLayout)
         {
            _dynamicWidgetLayout.dispose();
            _dynamicWidgetLayout = null;
         }
         if(_SafeStr_6053)
         {
            _SafeStr_6053 = null;
         }
      }
      
      public function activate() : void
      {
         if(_window == null)
         {
            createWindow();
            registerDynamicWidgets();
            _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3601(onTimingCode));
            _schedulingStr = _landingView.getProperty("landing.view.bgtiming");
         }
         for each(var _loc1_ in _SafeStr_4569)
         {
            _loc1_.refresh(_window);
         }
         resizeWindow();
         _landingView.windowManager.getWindowContext(0).getDesktopWindow().addEventListener("WE_RESIZED",onDesktopResized);
         _window.invalidate();
         if(navigatorPosition != null)
         {
            _landingView.navigator.openNavigator(navigatorPosition);
         }
         _landingView.send(new _SafeCls_2827(_schedulingStr));
         _window.visible = true;
      }
      
      private function get navigatorPosition() : Point
      {
         var _loc2_:Point = null;
         var _loc1_:_SafeCls_1728 = _window.findChildByName("navigator_placer");
         if(_loc1_ == null)
         {
            return null;
         }
         _loc2_ = new Point();
         _loc1_.getGlobalPosition(_loc2_);
         return _loc2_;
      }
      
      public function disable() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
         for each(var _loc1_ in _SafeStr_4569)
         {
            _loc1_.disable();
         }
      }
      
      protected function createWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         var _loc1_:String = getLayout();
         _window = _SafeCls_1828(_landingView.getXmlWindow(_loc1_,0));
         hideWarningIfPresent();
         if(_landingView.getBoolean("landing.view.right_pane_dimmer.hidden"))
         {
            if(_window.findChildByName("right_pane_dimmer") != null)
            {
               _window.findChildByName("right_pane_dimmer").visible = false;
            }
         }
         setOrgWindowSize();
         setupBottomSlotWidgetName();
      }
      
      private function hideWarningIfPresent() : void
      {
         var _loc1_:_SafeCls_1728 = _window.findChildByName("warning");
         if(_loc1_ != null)
         {
            _loc1_.visible = false;
         }
      }
      
      protected function setOrgWindowSize() : void
      {
         _orgWindowWidth = _window.width;
         _SafeStr_9854 = _window.height;
      }
      
      protected function setupBottomSlotWidgetName() : void
      {
         var _loc1_:String = null;
         var _loc2_:_SafeCls_1728 = _window.findChildByName("widget_placeholder_bottom_slot");
         if(_loc2_ != null)
         {
            _loc1_ = _landingView.getProperty("landing.view.dynamic.slot.6.widget");
            if(_loc1_ == "")
            {
               _loc2_.visible = false;
            }
            else
            {
               _loc2_.name = "widget_placeholder_" + _loc1_;
            }
         }
      }
      
      private function getLayout() : String
      {
         return _landingView.propertyExists("landing.view.layoutxml") ? _landingView.getProperty("landing.view.layoutxml") : "landing_view_default_dynamic_layout";
      }
      
      private function isGenericReceptionLayout() : Boolean
      {
         return getLayout() == "landing_view_generic_reception";
      }
      
      protected function resizeWindow() : void
      {
         if(_window != null)
         {
            if(_dynamicWidgetLayout != null)
            {
               resizeDynamicLayout();
            }
            else
            {
               resizeCustomLayout();
            }
            _window.invalidate();
         }
         for each(var _loc1_ in _SafeStr_4569)
         {
            _loc1_.windowResized();
         }
      }
      
      private function resizeDynamicLayout() : void
      {
         var _loc1_:Rectangle = _window.desktop.rectangle;
         _window.width = _loc1_.width;
         _window.height = _loc1_.height;
         var _loc2_:int = _SafeStr_9854 - _loc1_.height;
         var _loc3_:int = _orgWindowWidth - _loc1_.width;
         _dynamicWidgetLayout.resizeTo(_dynamicWidgetLayout.topItemListInitialWidth - _loc3_,_dynamicWidgetLayout.topItemListInitialHeight - _loc2_);
      }
      
      private function resizeCustomLayout() : void
      {
         _window.x = 0;
         _window.y = 0;
         var _loc1_:Rectangle = _window.desktop.rectangle;
         _window.x = Math.max(0,(_loc1_.width - _window.width) / 2);
         if(_loc1_.height > _window.height || isGenericReceptionLayout())
         {
            _window.y = Math.max(0,(_loc1_.height - _window.height) / 2);
         }
         else
         {
            _window.y = _loc1_.height - _window.height;
         }
      }
      
      protected function onDesktopResized(param1:_SafeCls_1884) : void
      {
         resizeWindow();
      }
      
      private function setBackgroundGraphics(param1:String) : void
      {
         var _loc4_:IStaticBitmapWrapperWindow = null;
         var _loc2_:String = null;
         param1 = param1 == null || param1 == "" ? "" : param1 + ".";
         for each(var _loc3_ in _SafeStr_9021)
         {
            _loc4_ = IStaticBitmapWrapperWindow(_window.findChildByName(_loc3_));
            if(_loc4_)
            {
               if(_landingView.getProperty("landing.view." + param1 + _loc3_ + ".visible") == "false")
               {
                  _loc4_.visible = false;
               }
               else
               {
                  _loc4_.visible = true;
                  _loc2_ = _landingView.getProperty("landing.view." + param1 + _loc3_ + ".uri",null);
                  if(_loc4_.assetUri != _loc2_ && _loc2_ != null && _loc2_ != "")
                  {
                     _loc4_.assetUri = _loc2_;
                  }
               }
            }
         }
      }
      
      private function registerFixedWidgets() : void
      {
         registerPlaceholderAnchoredWidget("avatarimage");
         registerPlaceholderAnchoredWidget("expiringcatalogpage");
         registerPlaceholderAnchoredWidget("expiringcatalogpagesmall");
         registerPlaceholderAnchoredWidget("communitygoal");
         registerPlaceholderAnchoredWidget("catalogpromo");
         registerPlaceholderAnchoredWidget("achievementcompetition_hall_of_fame");
         registerPlaceholderAnchoredWidget("achievementcompetition_prizes");
         registerPlaceholderAnchoredWidget("dailyquest");
         registerPlaceholderAnchoredWidget("nextlimitedrarecountdown");
         registerPlaceholderAnchoredWidget("habbomoderationpromo");
         registerPlaceholderAnchoredWidget("habbotalentspromo");
         registerPlaceholderAnchoredWidget("habbowaypromo");
         registerPlaceholderAnchoredWidget("safetyquizpromo");
         registerPlaceholderAnchoredWidget("generic");
         registerPlaceholderAnchoredWidget("widgetcontainer");
      }
      
      private function registerPlaceholderAnchoredWidget(param1:String) : void
      {
         var _loc2_:ILandingViewWidget = LandingViewWidgetType.getWidgetForType(param1,_landingView);
         _SafeStr_4569.push(new WidgetContainer(_loc2_,"widget_placeholder_" + param1,_SafeStr_6053));
      }
      
      private function registerDynamicWidgets() : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc1_:ILandingViewWidget = null;
         if(_window.findChildByName("placeholder_dynamic_widget_slots") == null)
         {
            _SafeCls_51.log("ERROR! Tried to initialize dynamic widget list for landing view without the dynamic element present");
            return;
         }
         _dynamicWidgetLayout = new DynamicLayoutManager(this,_SafeStr_6053);
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc2_ = _landingView.getProperty("landing.view.dynamic.slot." + (_loc3_ + 1) + ".widget",null);
            _loc1_ = LandingViewWidgetType.getWidgetForType(_loc2_,_landingView);
            if(_loc1_ != null)
            {
               if(_loc1_ is ISlotAwareWidget)
               {
                  ISlotAwareWidget(_loc1_).slot = _loc3_ + 1;
               }
               _SafeStr_4569.push(new WidgetContainer(_loc1_,null,_SafeStr_6053,_dynamicWidgetLayout.getDynamicSlotContainer(_loc3_)));
            }
            _loc3_++;
         }
         if(_landingView.getBoolean("landing.view.dynamic.slot.5.ignore"))
         {
            _dynamicWidgetLayout.ignoreBottomRightSlot = true;
         }
         if(_landingView.getBoolean("landing.view.dynamic.slot.4.separator"))
         {
            _dynamicWidgetLayout.enableSeparator(4,_landingView.getProperty("landing.view.dynamic.slot.4.title"));
         }
         if(_landingView.getBoolean("landing.view.dynamic.slot.5.separator"))
         {
            _dynamicWidgetLayout.enableSeparator(5,_landingView.getProperty("landing.view.dynamic.slot.5.title"));
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get landingView() : HabboLandingView
      {
         return _landingView;
      }
      
      private function onTimingCode(param1:_SafeCls_3601) : void
      {
         if(param1.getParser().schedulingStr == _schedulingStr && _landingView)
         {
            setBackgroundGraphics(param1.getParser().code);
            _SafeStr_6106.timingCode = param1.getParser().code;
            _SafeStr_6106.initialize(_window);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2827 = "_-lP"
 * @identifier _SafeCls_3601 = "_-h1K"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2684 = "_-12i"
 * @identifier _SafeStr_4569 = "_-X2q"
 * @identifier _SafeStr_6053 = "_-31O"
 * @identifier _SafeStr_6106 = "_-21o"
 * @identifier _SafeStr_9021 = "_-O1I"
 * @identifier _SafeStr_9854 = "_-Qm"
 * @identifier _SafeStr_10667 = "_-H1I"
 */
