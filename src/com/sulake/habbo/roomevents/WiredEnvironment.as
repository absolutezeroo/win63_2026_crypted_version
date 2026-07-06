package com.sulake.habbo.roomevents
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3728;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3319;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3436;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3523;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3096;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3496;
   import com.sulake.habbo.room._SafeCls_87;
   import com.sulake.habbo.roomevents.events.WiredAchievementsUpdatedEvent;
   import com.sulake.habbo.roomevents.events.WiredUserClickHandledEvent;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class WiredEnvironment implements _SafeCls_47
   {
      
      private static const _SafeStr_10936:String = "wired_env";
      
      public static const CLICK_USER_DEFAULT:int = 0;
      
      public static const CLICK_USER_CLICK_WALK_BEHIND:int = 1;
      
      public static const CLICK_USER_PASS_THROUGH:int = 2;
      
      public static const CLICK_FURNI_DEFAULT:int = 0;
      
      public static const CLICK_FURNI_PASS_THROUGH:int = 1;
      
      private static const CLICK_SETTINGS_NOTIFICATION_TOGGLE_ID:String = "wired_click_settings_toggle";
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4546:HabboUserDefinedRoomEvents;
      
      private var _messageEvents:Array;
      
      private var _SafeStr_6575:Boolean = false;
      
      private var _SafeStr_6150:Vector.<String> = new Vector.<String>();
      
      private var _SafeStr_5703:int = 0;
      
      private var _SafeStr_5751:int = 0;
      
      private var _SafeStr_5456:Boolean = false;
      
      private var _SafeStr_8649:uint = 4294967295;
      
      public function WiredEnvironment(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _SafeStr_4546 = param1;
         _messageEvents = [];
         _messageEvents.push(new _SafeCls_3319(onWiredEnvironmentEvent));
         _messageEvents.push(new _SafeCls_3728(onWiredClickUserResponseEvent));
         _messageEvents.push(new _SafeCls_3436(onWiredClickSettingsEvent));
         for each(var _loc2_ in _messageEvents)
         {
            _SafeStr_4546.communication.addHabboConnectionMessageEvent(_loc2_);
         }
      }
      
      private function hideClickSettingsIfInactive() : void
      {
         if(!hasActiveClickSettings())
         {
            _SafeStr_5456 = false;
            _SafeStr_4546.notifications.removeNotificationById("wired_click_settings_toggle");
         }
      }
      
      private function onWiredClickSettingsEvent(param1:_SafeCls_3436) : void
      {
         var _loc4_:String = null;
         var _loc3_:Object = null;
         var _loc2_:_SafeCls_3096 = param1.getParser();
         var _loc5_:Boolean = _SafeStr_5703 != _loc2_.userOption || _SafeStr_5751 != _loc2_.furniOption;
         if(_SafeStr_5456 && !_SafeStr_4546.wiredMenu.hasWritePermission)
         {
            _SafeStr_5456 = false;
            _loc5_ = true;
            _SafeStr_4546.notifications.removeNotificationById("wired_click_settings_toggle");
         }
         if(_loc5_)
         {
            _SafeStr_5703 = _loc2_.userOption;
            _SafeStr_5751 = _loc2_.furniOption;
            if(!hasActiveClickSettings())
            {
               clearTimeout(_SafeStr_8649);
               _SafeStr_8649 = setTimeout(hideClickSettingsIfInactive,3000);
            }
            if(_SafeStr_5456)
            {
               _loc4_ = "${notification.click_settings}";
               if(hasActiveClickSettings())
               {
                  _loc4_ = _SafeStr_4546.localization.getLocalization("notification.click_settings_ignored") + " " + _SafeStr_4546.localization.getLocalization("notification.click_settings");
               }
               _SafeStr_4546.notifications.addItem(_loc4_,"wired");
               return;
            }
            applyClickSettings(_SafeStr_5703,_SafeStr_5751);
            if(_SafeStr_4546.wiredMenu.hasWritePermission && hasActiveClickSettings())
            {
               _loc3_ = {};
               _loc3_["id"] = "wired_click_settings_toggle";
               _loc3_["stay"] = true;
               _loc3_["toggle_callback"] = onToggleClickSettingsNotification;
               _SafeStr_4546.notifications.addItem("${notification.click_settings}","wired",null,null,_loc3_);
               return;
            }
            _SafeStr_4546.notifications.addItem("${notification.click_settings}","wired");
         }
      }
      
      public function get achievements() : Vector.<String>
      {
         return _SafeStr_6150;
      }
      
      public function leaveRoom() : void
      {
         _SafeStr_4546.notifications.removeNotificationById("wired_click_settings_toggle");
         _SafeStr_5456 = false;
         clearTimeout(_SafeStr_8649);
         if(_SafeStr_5703 != 0 || _SafeStr_5751 != 0 || _SafeStr_5456)
         {
            _SafeStr_5703 = 0;
            _SafeStr_5751 = 0;
            applyClickSettings(0,0);
         }
      }
      
      private function onToggleClickSettingsNotification(param1:Boolean) : void
      {
         _SafeStr_5456 = param1;
         if(param1)
         {
            applyClickSettings(0,0);
         }
         else
         {
            applyClickSettings(_SafeStr_5703,_SafeStr_5751);
         }
      }
      
      private function hasActiveClickSettings() : Boolean
      {
         return _SafeStr_5703 != 0 || _SafeStr_5751 != 0;
      }
      
      private function applyClickSettings(param1:int, param2:int) : void
      {
         (_SafeStr_4546.roomEngine as _SafeCls_87).setClickSettings("wired_env",param1 == 2,param2 == 1);
      }
      
      private function onWiredEnvironmentEvent(param1:_SafeCls_3319) : void
      {
         var _loc2_:_SafeCls_3496 = param1.getParser();
         _SafeStr_6575 = _loc2_.hasClickUserWired;
         _SafeStr_6150 = _loc2_.enabledAchievements;
         _SafeStr_4546.events.dispatchEvent(new WiredAchievementsUpdatedEvent("WIRED_ACHIEVEMENTS_UPDATED",_SafeStr_6150));
      }
      
      private function onWiredClickUserResponseEvent(param1:_SafeCls_3728) : void
      {
         var _loc2_:_SafeCls_3523 = param1.getParser();
         _SafeStr_4546.events.dispatchEvent(new WiredUserClickHandledEvent("WIRED_USER_CLICK_HANDLED",_loc2_.index,_loc2_.openMenu));
      }
      
      public function clear() : void
      {
         _SafeStr_6575 = false;
      }
      
      public function get hasClickUserWired() : Boolean
      {
         return _SafeStr_6575;
      }
      
      public function get clickUserOption() : int
      {
         return _SafeStr_5456 ? 0 : _SafeStr_5703;
      }
      
      public function get clickFurniOption() : int
      {
         return _SafeStr_5751;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_6575 = false;
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4546.communication.removeHabboConnectionMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _SafeStr_4546 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_87 = "_-K1G"
 * @identifier _SafeCls_3096 = "_-PE"
 * @identifier _SafeCls_3319 = "_-M2L"
 * @identifier _SafeCls_3436 = "_-kC"
 * @identifier _SafeCls_3496 = "_-SJ"
 * @identifier _SafeCls_3523 = "_-D2T"
 * @identifier _SafeCls_3728 = "_-A2J"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_5456 = "_-z13"
 * @identifier _SafeStr_5703 = "_-B7"
 * @identifier _SafeStr_5751 = "_-m1j"
 * @identifier _SafeStr_6150 = "_-C1c"
 * @identifier _SafeStr_6575 = "_-613"
 * @identifier _SafeStr_8649 = "_-kb"
 * @identifier _SafeStr_10936 = "_-EA"
 */
