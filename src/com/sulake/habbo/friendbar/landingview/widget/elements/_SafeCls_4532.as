package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_1976._SafeCls_3866;
   import _SafePkg_1976._SafeCls_4497;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3107;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.ILayoutNameProvider;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_4521;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_4505;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   import com.sulake.habbo.window.widgets.IRunningNumberWidget;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class _SafeCls_4532 implements IElementHandler, _SafeCls_47, _SafeCls_4505, ILayoutNameProvider, _SafeCls_4521
   {
      
      private var _landingView:HabboLandingView;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_8520:Boolean;
      
      private var _SafeStr_5726:Timer;
      
      private var _SafeStr_8341:Boolean;
      
      public function _SafeCls_4532()
      {
         super();
      }
      
      public function dispose() : void
      {
         if(_landingView)
         {
            _landingView.communicationManager.removeHabboConnectionMessageEvent(new _SafeCls_3866(onCommunityGoalProgress));
            _landingView = null;
         }
         if(_SafeStr_5726)
         {
            _SafeStr_5726.stop();
            _SafeStr_5726.removeEventListener("timer",onPollTimer);
            _SafeStr_5726 = null;
         }
         _window = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         _landingView = param1;
         _window = _SafeCls_1828(param2);
         var _loc7_:int = int(param3[1]);
         var _loc6_:int = int(param3[2]);
         var _loc8_:int = int(param3[3]);
         _SafeStr_8520 = param3[4] == "true";
         var _loc5_:_SafeCls_2270 = _SafeCls_2270(_window.findChildByName("running_number_widget"));
         var _loc9_:IRunningNumberWidget = IRunningNumberWidget(_loc5_.widget);
         _loc9_.digits = _loc7_;
         _loc9_.updateFrequency = _loc6_;
         if(_SafeStr_8520)
         {
            _window.x = int(param3[5]);
            _window.y = int(param3[6]);
         }
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3866(onCommunityGoalProgress));
         _SafeStr_5726 = new Timer(_loc8_);
         _SafeStr_5726.addEventListener("timer",onPollTimer);
      }
      
      public function disable() : void
      {
         _SafeStr_5726.stop();
      }
      
      public function refresh() : void
      {
         _landingView.send(new _SafeCls_3107());
         _SafeStr_8341 = false;
         _SafeStr_5726.start();
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return _SafeStr_8520;
      }
      
      public function get layoutName() : String
      {
         return "element_community_goal_score";
      }
      
      private function onCommunityGoalProgress(param1:_SafeCls_3866) : void
      {
         var _loc4_:_SafeCls_4497 = null;
         var _loc2_:_SafeCls_2270 = null;
         var _loc3_:IRunningNumberWidget = null;
         if(_landingView)
         {
            _loc4_ = param1.getParser().data;
            _loc2_ = _SafeCls_2270(_window.findChildByName("running_number_widget"));
            _loc3_ = IRunningNumberWidget(_loc2_.widget);
            if(_SafeStr_8341)
            {
               _loc3_.number = _loc4_.communityTotalScore;
            }
            else
            {
               _loc3_.initialNumber = _loc4_.communityTotalScore;
               _SafeStr_8341 = true;
            }
         }
      }
      
      private function onPollTimer(param1:TimerEvent) : void
      {
         _landingView.send(new _SafeCls_3107());
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3107 = "_-4t"
 * @identifier _SafeCls_3866 = "_-U2X"
 * @identifier _SafeCls_4497 = "_-x1O"
 * @identifier _SafeCls_4505 = "_-B2G"
 * @identifier _SafeCls_4521 = "_-62w"
 * @identifier _SafeCls_4532 = "_-hK"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_5726 = "_-a1G"
 * @identifier _SafeStr_8341 = "_-u1z"
 * @identifier _SafeStr_8520 = "_-Jg"
 */
