package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_1976._SafeCls_3866;
   import _SafePkg_1976._SafeCls_4497;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3107;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4541 extends _SafeCls_4533
   {
      
      public function _SafeCls_4541()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3866(onCommunityGoalProgress));
      }
      
      override public function refresh() : void
      {
         landingView.send(new _SafeCls_3107());
      }
      
      private function onCommunityGoalProgress(param1:_SafeCls_3866) : void
      {
         var _loc2_:_SafeCls_4497 = param1.getParser().data;
         setTimer(_loc2_.hasGoalExpired ? 0 : _loc2_.timeRemainingInSeconds);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_3107 = "_-4t"
 * @identifier _SafeCls_3866 = "_-U2X"
 * @identifier _SafeCls_4497 = "_-x1O"
 * @identifier _SafeCls_4533 = "_-K14"
 * @identifier _SafeCls_4541 = "_-CB"
 * @identifier _SafePkg_1976 = "_-E5"
 */
