package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_1976._SafeCls_3161;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_4505;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4539 implements IElementHandler, _SafeCls_4505
   {
      
      private var _SafeStr_4582:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_8154:int;
      
      private var _SafeStr_7828:int;
      
      public function _SafeCls_4539()
      {
         super();
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         _SafeStr_4582 = IStaticBitmapWrapperWindow(param2);
         var _loc5_:String = param3[1];
         _SafeStr_4582.assetUri = _loc5_;
         _SafeStr_4582.x = param3.length > 2 ? int(param3[2]) : 0;
         _SafeStr_4582.y = param3.length > 3 ? int(param3[3]) : 0;
         _SafeCls_51.log("Init Concurrent users meter: " + _loc5_);
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3161(onConcurrentUsersGoalProgress));
      }
      
      public function refresh() : void
      {
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return true;
      }
      
      private function onConcurrentUsersGoalProgress(param1:_SafeCls_3161) : void
      {
         _SafeStr_4597 = param1.getParser().state;
         _SafeStr_8154 = param1.getParser().userCount;
         _SafeStr_7828 = param1.getParser().userCountGoal;
         var _loc3_:int = _SafeStr_8154 / _SafeStr_7828 * 100;
         _loc3_ = Math.max(20,Math.min(100,_loc3_));
         _loc3_ = Math.floor(_loc3_ / 10) * 10;
         var _loc2_:String = "challenge_meter_" + _loc3_;
         _SafeStr_4582.assetUri = "${image.library.url}reception/" + _loc2_ + ".png";
         _SafeCls_51.log("Updating meter: " + _loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_3161 = "_-L14"
 * @identifier _SafeCls_4505 = "_-B2G"
 * @identifier _SafeCls_4539 = "_-ps"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_7828 = "_-71q"
 * @identifier _SafeStr_8154 = "_-91V"
 */
