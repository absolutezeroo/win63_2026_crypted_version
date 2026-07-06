package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_1976._SafeCls_3161;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3761;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3128;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class ConcurrentUsersInfoElementHandler implements IElementHandler, _SafeCls_47
   {
      
      private static const STATE_DISABLED:int = 0;
      
      private static const STATE_ACTIVE:int = 1;
      
      private static const STATE_REDEEM:int = 2;
      
      private static const STATE_REWARDED:int = 3;
      
      private static const UPDATE_INTERVAL_MS:int = 5000;
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_4549:GenericWidget;
      
      private var _localizationKey:String;
      
      private var _SafeStr_4597:int = -1;
      
      private var _SafeStr_8154:int = -1;
      
      private var _SafeStr_7828:int = -1;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4802:Timer;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function ConcurrentUsersInfoElementHandler()
      {
         super();
         _SafeStr_4802 = new Timer(5000);
         _SafeStr_4802.addEventListener("timer",onUpdateTimer);
      }
      
      private function onUpdateTimer(param1:TimerEvent) : void
      {
         if(_window == null || _window.visible == false || !_landingView.isLandingViewVisible)
         {
            return;
         }
         refresh();
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
         _SafeStr_4802 = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         _SafeStr_4549 = param4;
         _landingView = param1;
         _window = param2 as _SafeCls_1828;
         _localizationKey = param3[1];
         _window.findChildByName("users_desc").caption = "${" + _localizationKey + "}";
         var _loc5_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_window.findChildByName("badge_image"));
         var _loc6_:String = param3.length > 2 ? param3[2] : "ConcurrentUsersReward";
         var _loc7_:String = "${image.library.url}album1584/" + _loc6_ + ".png";
         _loc5_.assetUri = _loc7_;
         updateLocalization();
         param2.procedure = onButton;
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3161(onConcurrentUsersGoalProgress));
         _SafeStr_4802.start();
      }
      
      public function refresh() : void
      {
         _landingView.send(new _SafeCls_3128());
      }
      
      private function updateLocalization() : void
      {
         var _loc4_:String = "landing.view.concurrentusers.caption";
         var _loc3_:String = "landing.view.concurrentusers.bodytext";
         _landingView.windowManager.registerLocalizationParameter(_localizationKey,"userCount",_SafeStr_8154.toString());
         _landingView.windowManager.registerLocalizationParameter(_localizationKey,"userGoal",_SafeStr_7828.toString());
         _landingView.windowManager.registerLocalizationParameter("landing.view.concurrentusers.bodytext","userCount",_SafeStr_8154.toString());
         _landingView.windowManager.registerLocalizationParameter("landing.view.concurrentusers.bodytext","userGoal",_SafeStr_7828.toString());
         _landingView.windowManager.registerLocalizationParameter("landing.view.concurrentusers.bodytext","domain",_landingView.localizationManager.getLocalization("landing.view.hotel.domain","Habbo"));
         switch(_SafeStr_4597)
         {
            case 0:
               _window.findChildByName("state.active").visible = true;
               _window.findChildByName("state.achieved").visible = false;
               break;
            case 1:
               _window.findChildByName("state.active").visible = true;
               _window.findChildByName("state.achieved").visible = false;
               break;
            case 2:
               if(_SafeStr_4802)
               {
                  _SafeStr_4802.stop();
               }
               _loc4_ += ".success";
               _loc3_ += ".success";
               _window.findChildByName("state.active").visible = false;
               _window.findChildByName("state.active").enable();
               _window.findChildByName("state.achieved").visible = true;
               _window.findChildByName("action_button").visible = true;
               break;
            case 3:
               if(_SafeStr_4802)
               {
                  _SafeStr_4802.stop();
               }
               _loc4_ += ".success";
               _loc3_ += ".success";
               _window.findChildByName("state.active").visible = false;
               _window.findChildByName("state.achieved").visible = true;
               _window.findChildByName("action_button").visible = false;
         }
         var _loc1_:_SafeCls_4531 = _SafeStr_4549.getElementByName("bodytext") as _SafeCls_4531;
         if(_loc1_)
         {
            _loc1_.localizationKey = _loc3_;
         }
         var _loc2_:_SafeCls_4531 = _SafeStr_4549.getElementByName("caption") as _SafeCls_4531;
         if(_loc2_)
         {
            _loc2_.localizationKey = _loc4_;
         }
      }
      
      private function onConcurrentUsersGoalProgress(param1:_SafeCls_3161) : void
      {
         _SafeStr_4597 = param1.getParser().state;
         _SafeStr_8154 = param1.getParser().userCount;
         _SafeStr_7828 = param1.getParser().userCountGoal;
         updateLocalization();
      }
      
      private function onButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            onClick();
         }
      }
      
      protected function onClick() : void
      {
         _landingView.send(new _SafeCls_3761());
         _landingView.send(new _SafeCls_3128());
         _window.findChildByName("state.active").disable();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3128 = "_-yS"
 * @identifier _SafeCls_3161 = "_-L14"
 * @identifier _SafeCls_3761 = "_-i1K"
 * @identifier _SafeCls_4531 = "_-yu"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4802 = "_-w"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7828 = "_-71q"
 * @identifier _SafeStr_8154 = "_-91V"
 */
