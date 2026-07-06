package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_2020._SafeCls_3765;
   import _SafePkg_2931._SafeCls_2930;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3832;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_4505;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4537 extends _SafeCls_4524 implements _SafeCls_4505
   {
      
      private var _badgeRequestCode:String;
      
      private var _SafeStr_8983:Boolean = true;
      
      public function _SafeCls_4537()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _badgeRequestCode = param3[2];
         param2.x = int(param3[3]);
         param2.y = int(param3[4]);
         if(param3.length > 5)
         {
            _SafeStr_8983 = param3[5] == "true";
         }
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2930(onInfo));
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3832(onReward));
      }
      
      override protected function onClick() : void
      {
         landingView.requestBadge(_badgeRequestCode);
         landingView.tracking.trackGoogle("landingView","click_requestbadge_" + _badgeRequestCode);
      }
      
      override public function refresh() : void
      {
         super.refresh();
         landingView.send(new _SafeCls_3765(_badgeRequestCode));
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return _SafeStr_8983;
      }
      
      private function onInfo(param1:_SafeCls_2930) : void
      {
         if(param1.getParser().requestCode == _badgeRequestCode)
         {
            window.visible = !param1.getParser().fulfilled;
         }
      }
      
      private function onReward(param1:_SafeCls_3832) : void
      {
         if(window)
         {
            landingView.send(new _SafeCls_3765(_badgeRequestCode));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2930 = "_-n1O"
 * @identifier _SafeCls_3765 = "_-4N"
 * @identifier _SafeCls_3832 = "_-w1s"
 * @identifier _SafeCls_4505 = "_-B2G"
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4537 = "_-K2h"
 * @identifier _SafePkg_2020 = "_-G5"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafeStr_8983 = "_-nP"
 */
