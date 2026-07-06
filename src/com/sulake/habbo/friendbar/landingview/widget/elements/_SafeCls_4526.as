package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4526 extends _SafeCls_4524
   {
      
      private var _SafeStr_6722:int;
      
      public function _SafeCls_4526()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _SafeStr_6722 = int(param3[2]);
      }
      
      override protected function onClick() : void
      {
         landingView.navigator.goToPrivateRoom(_SafeStr_6722);
         landingView.tracking.trackGoogle("landingView","click_gotoroom");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4526 = "_-rz"
 * @identifier _SafeStr_6722 = "_-eY"
 */
