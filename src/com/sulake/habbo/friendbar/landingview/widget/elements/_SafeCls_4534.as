package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_2684._SafeCls_3812;
   import _SafePkg_2435._SafeCls_3606;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4534 extends _SafeCls_4533
   {
      
      private var _timeStr:String;
      
      public function _SafeCls_4534()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _timeStr = param3[6];
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3606(onTime));
      }
      
      override public function refresh() : void
      {
         landingView.send(new _SafeCls_3812(_timeStr));
      }
      
      private function onTime(param1:_SafeCls_3606) : void
      {
         if(param1.getParser().timeStr == _timeStr)
         {
            setTimer(param1.getParser().secondsUntil);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_3606 = "_-U1j"
 * @identifier _SafeCls_3812 = "_-Qf"
 * @identifier _SafeCls_4533 = "_-K14"
 * @identifier _SafeCls_4534 = "_-T27"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2684 = "_-12i"
 */
