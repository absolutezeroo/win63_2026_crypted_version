package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4535 extends _SafeCls_4524
   {
      
      private var _SafeStr_5371:String;
      
      private var _configurationCode:String;
      
      public function _SafeCls_4535()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _SafeStr_5371 = param3[2];
         _configurationCode = param4.configurationCode;
      }
      
      override protected function onClick() : void
      {
         landingView.context.createLinkEvent(_SafeStr_5371);
         landingView.tracking.trackEventLog("LandingView",_configurationCode,"client_link",_SafeStr_5371);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4535 = "_-32C"
 * @identifier _SafeStr_5371 = "_-y1z"
 */
