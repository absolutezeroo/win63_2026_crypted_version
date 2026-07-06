package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_2684._SafeCls_2827;
   import _SafePkg_2435._SafeCls_3601;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISlotAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces._SafeCls_4474;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.LandingViewWidgetType;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainer;
   import flash.utils.Dictionary;
   
   public class WidgetContainerWidget implements ILandingViewWidget, ISlotAwareWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4569:Dictionary = new Dictionary();
      
      private var _SafeStr_6053:CommonWidgetSettings;
      
      private var _SafeStr_7127:int;
      
      private var _schedulingStr:String;
      
      private var _SafeStr_6002:WidgetContainer;
      
      public function WidgetContainerWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public static function hideChildren(param1:_SafeCls_1828) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            param1.getChildAt(_loc2_).visible = false;
            _loc2_++;
         }
      }
      
      public function set slot(param1:int) : void
      {
         _SafeStr_7127 = param1;
      }
      
      public function get container() : _SafeCls_1728
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_1828(_landingView.getXmlWindow("widget_container_widget"));
         _SafeStr_6053 = new CommonWidgetSettings(_landingView);
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3601(onTimingCode));
         _schedulingStr = _landingView.getProperty("landing.view.dynamic.slot." + _SafeStr_7127 + ".conf");
      }
      
      public function refresh() : void
      {
         _landingView.send(new _SafeCls_2827(_schedulingStr));
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function refreshContent() : void
      {
         hideChildren(_container);
         if(_SafeStr_6002 != null)
         {
            _SafeStr_6002.refresh(_container);
            _SafeStr_6002.container.visible = true;
            _container.height = _SafeStr_6002.container.height;
            _container.width = _SafeStr_6002.container.width;
         }
      }
      
      private function createWidgetContainer(param1:String) : WidgetContainer
      {
         var _loc3_:String = _landingView.getProperty("landing.view." + param1 + ".widget");
         var _loc2_:ILandingViewWidget = LandingViewWidgetType.getWidgetForType(_loc3_,_landingView);
         if(_loc2_ == null)
         {
            return null;
         }
         if(_loc2_ is ISlotAwareWidget)
         {
            ISlotAwareWidget(_loc2_).slot = _SafeStr_7127;
         }
         if(_loc2_ is _SafeCls_4474)
         {
            _SafeCls_4474(_loc2_).configurationCode = param1;
         }
         var _loc4_:WidgetContainer = new WidgetContainer(_loc2_,null,_SafeStr_6053,_container);
         _SafeStr_4569[param1] = _loc4_;
         return _loc4_;
      }
      
      private function onTimingCode(param1:_SafeCls_3601) : void
      {
         if(param1.getParser().schedulingStr == _schedulingStr && !disposed)
         {
            switchCurrentWidget(param1.getParser().code);
            refreshContent();
         }
      }
      
      private function switchCurrentWidget(param1:String) : void
      {
         if(param1 == "")
         {
            _SafeStr_6002 = null;
            return;
         }
         var _loc2_:WidgetContainer = _SafeStr_4569[param1];
         if(_loc2_ == null)
         {
            _loc2_ = createWidgetContainer(param1);
         }
         _SafeStr_6002 = _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2827 = "_-lP"
 * @identifier _SafeCls_3601 = "_-h1K"
 * @identifier _SafeCls_4474 = "_-N1"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2684 = "_-12i"
 * @identifier _SafeStr_4569 = "_-X2q"
 * @identifier _SafeStr_6002 = "_-H1q"
 * @identifier _SafeStr_6053 = "_-31O"
 * @identifier _SafeStr_7127 = "_-w2"
 */
