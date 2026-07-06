package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_2684._SafeCls_3253;
   import _SafePkg_2684._SafeCls_2683;
   import _SafePkg_2435._SafeCls_3836;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4528 extends _SafeCls_4524
   {
      
      private var _submittedKey:String;
      
      private var _goalCode:String;
      
      private var _SafeStr_8771:Boolean;
      
      private var _SafeStr_8918:int;
      
      public function _SafeCls_4528()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _submittedKey = param3[2];
         _goalCode = param3[3];
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3836(onInfo));
      }
      
      override public function refresh() : void
      {
         super.refresh();
         landingView.send(new _SafeCls_2683(_goalCode));
      }
      
      override protected function onClick() : void
      {
         landingView.questEngine.reenableRoomCompetitionWindow();
         if(_SafeStr_8771)
         {
            landingView.navigator.goToPrivateRoom(_SafeStr_8918);
            landingView.tracking.trackGoogle("landingView","click_submittedroom");
         }
         else
         {
            landingView.send(new _SafeCls_3253());
            landingView.tracking.trackGoogle("landingView","click_startsubmit");
         }
      }
      
      private function onInfo(param1:_SafeCls_3836) : void
      {
         _SafeStr_8771 = param1.getParser().isPartOf;
         _SafeStr_8918 = param1.getParser().targetId;
         if(_SafeStr_8771)
         {
            window.caption = "${" + _submittedKey + "}";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2683 = "_-U2c"
 * @identifier _SafeCls_3253 = "_-52K"
 * @identifier _SafeCls_3836 = "_-C2d"
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4528 = "_-a1C"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2684 = "_-12i"
 * @identifier _SafeStr_8771 = "_-a2R"
 * @identifier _SafeStr_8918 = "_-x1w"
 */
