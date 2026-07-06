package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_2684._SafeCls_3352;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4538 extends _SafeCls_4524
   {
      
      private var _goalCode:String;
      
      public function _SafeCls_4538()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _goalCode = param3[2];
      }
      
      override protected function onClick() : void
      {
         landingView.questEngine.reenableRoomCompetitionWindow();
         landingView.send(new _SafeCls_3352(_goalCode));
         landingView.tracking.trackGoogle("landingView","click_gotocompetitionroom");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_3352 = "_-S2A"
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4538 = "_-ov"
 * @identifier _SafePkg_2684 = "_-12i"
 */
