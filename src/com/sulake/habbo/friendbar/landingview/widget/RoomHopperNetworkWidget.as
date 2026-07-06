package com.sulake.habbo.friendbar.landingview.widget
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   
   public class RoomHopperNetworkWidget implements ILandingViewWidget, ISettingsAwareWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_1828;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9818:int;
      
      private var _SafeStr_8294:Array = [];
      
      public function RoomHopperNetworkWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
         _SafeStr_8294.push("title");
         _SafeStr_8294.push("header");
         _SafeStr_8294.push("info");
      }
      
      protected static function get xmlAssetName() : String
      {
         return "room_hopper_network";
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_1828(_landingView.getXmlWindow(xmlAssetName));
         _SafeStr_9818 = _landingView.getInteger("landing.view.roomhopper.network.id",0);
         var _loc1_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_container.findChildByName("bitmap"));
         _loc1_.assetUri = _landingView.getProperty("landing.view.roomhopper.image.uri");
         _container.findChildByName("button").procedure = onRoomForwardButton;
      }
      
      public function refresh() : void
      {
      }
      
      public function get container() : _SafeCls_1728
      {
         return _container;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_container)
            {
               _container.dispose();
               _container = null;
            }
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_container,param1);
      }
      
      private function onRoomForwardButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.navigator.goToRoomNetwork(_SafeStr_9818,false);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_8294 = "_-wO"
 * @identifier _SafeStr_9818 = "_-pA"
 */
