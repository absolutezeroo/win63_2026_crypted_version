package com.sulake.habbo.notifications.singular
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_3252;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.notifications.HabboNotifications;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.setTimeout;
   
   public class SingularNotificationController implements _SafeCls_64
   {
      
      private static const MODERATION_DISCLAIMER_DELAY_MS:int = 5000;
      
      private static const NEW_FEATURE_CONDITION_RETRY_DELAY_MS:int = 2000;
      
      private static const NEW_FEATURE_CONDITION_MAX_RETRIES:int = 3;
      
      private static const NEW_FEATURE_CONDITION_REWARD_TRACK_INCOMPLETE:String = "reward_track_incomplete";
      
      private static const NEW_FEATURE_CONDITION_STATE_UNAVAILABLE:int = -1;
      
      private static const NEW_FEATURE_CONDITION_STATE_HIDDEN:int = 0;
      
      private static const NEW_FEATURE_CONDITION_STATE_VISIBLE:int = 1;
      
      private var _notifications:HabboNotifications;
      
      private var _SafeStr_5647:Array;
      
      private var _SafeStr_6817:_SafeCls_481;
      
      private var _SafeStr_5264:HabboNotificationViewManager;
      
      private var _SafeStr_6543:HabboAlertDialogManager;
      
      private var _SafeStr_9209:Boolean;
      
      private var _SafeStr_6000:ClubGiftNotification;
      
      private var _SafeStr_6674:Vector.<NewFeatureNotification>;
      
      private var _SafeStr_5745:SafetyLockedNotification;
      
      private var _SafeStr_10239:Dictionary;
      
      private var _SafeStr_5464:Timer;
      
      private var _SafeStr_5769:Boolean;
      
      public function SingularNotificationController(param1:HabboNotifications)
      {
         var _loc5_:int = 0;
         var _loc7_:_SafeCls_481 = null;
         var _loc3_:BitmapDataAsset = null;
         var _loc4_:BitmapData = null;
         super();
         _notifications = param1;
         _SafeStr_5647 = [];
         _SafeStr_6817 = new _SafeCls_481();
         _SafeStr_10239 = new Dictionary();
         _SafeStr_6543 = new HabboAlertDialogManager(_notifications.windowManager,_notifications.localization,_notifications.habboHelp);
         var _loc8_:_SafeCls_1742 = _notifications.assetLibrary.getAssetByName("habbo_notifications_config_xml");
         var _loc2_:XmlAsset = XmlAsset(_loc8_);
         if(_loc2_ != null)
         {
            _SafeCls_3252.parseVariableList(XML(_loc2_.content).children(),_SafeStr_6817);
         }
         var _loc6_:_SafeCls_481 = _SafeStr_6817["styles"];
         if(_loc6_ != null)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc7_ = _loc6_.getWithIndex(_loc5_);
               if(_loc7_["icon"] != null)
               {
                  _loc3_ = _notifications.assetLibrary.getAssetByName(_loc7_["icon"]) as BitmapDataAsset;
                  _loc4_ = _loc3_.content as BitmapData;
                  _loc7_["icon"] = _loc4_;
               }
               _loc5_++;
            }
         }
         _SafeStr_5264 = new HabboNotificationViewManager(_notifications,_notifications.assetLibrary,_notifications.windowManager,_notifications.toolBar,_SafeStr_6817["styles"],_SafeStr_6817);
         _notifications.sessionDataManager.events.addEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImage);
         _notifications.registerUpdateReceiver(this,2);
         setTimeout(maybeShowNewFeatureNotification,2000);
      }
      
      public function get alertDialogManager() : HabboAlertDialogManager
      {
         return _SafeStr_6543;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5464)
         {
            _SafeStr_5464.removeEventListener("timerComplete",onShowModerationDisclaimer);
            _SafeStr_5464 = null;
         }
         if(_SafeStr_5264 != null)
         {
            _SafeStr_5264.dispose();
            _SafeStr_5264 = null;
         }
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         if(_SafeStr_6000 != null)
         {
            _SafeStr_6000.dispose();
            _SafeStr_6000 = null;
         }
         if(_SafeStr_6674 != null)
         {
            for each(var _loc1_ in _SafeStr_6674)
            {
               _loc1_.dispose();
            }
            _SafeStr_6674 = null;
         }
         if(_SafeStr_5745 != null)
         {
            _SafeStr_5745.dispose();
            _SafeStr_5745 = null;
         }
         if(_notifications != null)
         {
            _notifications.removeUpdateReceiver(this);
            _notifications = null;
         }
         _SafeStr_5769 = true;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:HabboNotificationItem = null;
         if(_SafeStr_5647.length > 0 && _SafeStr_5264.isSpaceAvailable())
         {
            _loc2_ = getNextItemFromQueue();
            if(!_SafeStr_5264.showItem(_loc2_))
            {
               _loc2_.dispose();
            }
         }
      }
      
      public function addItem(param1:String, param2:String, param3:BitmapData, param4:String = null, param5:String = null, param6:String = null, param7:Object = null) : int
      {
         if(_notifications.disabled)
         {
            return 0;
         }
         var _loc9_:_SafeCls_481 = _SafeStr_6817["styles"];
         if(_loc9_ == null)
         {
            return 0;
         }
         var _loc12_:_SafeCls_481 = _loc9_[param2];
         if(_loc12_ == null)
         {
            return 0;
         }
         if(param7["id"] != null && hasNotificationById(null))
         {
            return _SafeStr_5647.length;
         }
         var _loc11_:HabboNotificationItemStyle = new HabboNotificationItemStyle(_loc12_,param3,param4,true,param5,param7 == null ? {} : param7,param2);
         if(param6)
         {
            _loc11_.internalLink = param6;
         }
         var _loc8_:HabboNotificationItem = new HabboNotificationItem(param1,_loc11_,this);
         _SafeStr_5647.push(_loc8_);
         return _SafeStr_5647.length;
      }
      
      public function removeNotificationById(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:HabboNotificationItem = null;
         if(param1 == null)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_5647.length)
         {
            _loc2_ = _SafeStr_5647[_loc3_] as HabboNotificationItem;
            if(_loc2_ != null && _loc2_.notificationId == param1)
            {
               _loc2_.dispose();
               _SafeStr_5647.splice(_loc3_,1);
               _loc3_--;
            }
            _loc3_++;
         }
         _SafeStr_5264.removeNotificationById(param1);
      }
      
      private function hasNotificationById(param1:String) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         for each(var _loc2_ in _SafeStr_5647)
         {
            if(_loc2_.notificationId == param1)
            {
               return true;
            }
         }
         return _SafeStr_5264 != null && _SafeStr_5264.hasNotificationId(param1);
      }
      
      private function getNextItemFromQueue() : HabboNotificationItem
      {
         var _loc1_:Array = _SafeStr_5647.splice(0,1);
         return _loc1_[0] as HabboNotificationItem;
      }
      
      public function addSongPlayingNotification(param1:String, param2:String) : void
      {
         _notifications.localization.registerParameter("soundmachine.notification.playing","songname",param1);
         _notifications.localization.registerParameter("soundmachine.notification.playing","songauthor",param2);
         var _loc3_:ILocalization = _notifications.localization.getLocalizationRaw("soundmachine.notification.playing");
         if(_loc3_)
         {
            addItem(_loc3_.value,"soundmachine",null);
         }
      }
      
      public function onInternalLink(param1:String) : void
      {
         _notifications.createLinkEvent(param1);
      }
      
      private function onShowModerationDisclaimer(param1:TimerEvent) : void
      {
         _SafeStr_5464.removeEventListener("timerComplete",onShowModerationDisclaimer);
         _SafeStr_5464 = null;
         showModerationDisclaimer();
      }
      
      public function showModerationDisclaimer() : void
      {
         var _loc1_:String = null;
         if(RoomEnterEffect.isRunning())
         {
            if(_SafeStr_5464 == null)
            {
               _SafeStr_5464 = new Timer(RoomEnterEffect.totalRunningTime + 5000,1);
               _SafeStr_5464.addEventListener("timerComplete",onShowModerationDisclaimer);
               _SafeStr_5464.start();
            }
         }
         else if(!_SafeStr_9209)
         {
            _loc1_ = _notifications.localization.getLocalization("mod.chatdisclaimer","NA");
            this.addItem(_loc1_,"info",null);
            _SafeStr_9209 = true;
            _SafeCls_51.log("DISPLAYED MOD INFO: " + _loc1_);
         }
      }
      
      public function showClubGiftNotification(param1:int) : void
      {
         if(_SafeStr_6000 && (_SafeStr_6000.visible || _SafeStr_6000.isCancelled))
         {
            return;
         }
         _SafeStr_6000 = new ClubGiftNotification(param1,_notifications.assets,_notifications.windowManager,_notifications.catalog,_notifications.toolBar);
      }
      
      public function maybeShowNewFeatureNotification(param1:int = 0) : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_6674 = new Vector.<NewFeatureNotification>();
         var _loc2_:Array = _notifications.getProperty("notifications.new_feature.active").split(",");
         for each(var _loc3_ in _loc2_)
         {
            if(_loc3_.length != 0)
            {
               maybeShowNewFeatureNotificationByKey(_loc3_,param1);
            }
         }
      }
      
      private function maybeShowNewFeatureNotificationByKey(param1:String, param2:int) : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         var _loc3_:int = getNewFeatureConditionState(param1);
         if(_loc3_ == 0)
         {
            return;
         }
         if(_loc3_ == -1)
         {
            if(param2 < 3)
            {
               setTimeout(maybeShowNewFeatureNotificationByKey,2000,param1,param2 + 1);
            }
            return;
         }
         _SafeStr_6674.push(new NewFeatureNotification(_notifications.assets,_notifications.windowManager,_notifications.toolBar,_notifications.localization,_notifications,param1));
      }
      
      private function getNewFeatureConditionState(param1:String) : int
      {
         var _loc2_:String = _notifications.getProperty("notifications.new_feature.condition." + param1);
         if(_loc2_ == null || _loc2_.length == 0)
         {
            return 1;
         }
         var _loc3_:Array = _loc2_.split(":");
         if(_loc3_.length < 2)
         {
            return 1;
         }
         if(_loc3_[0] == "reward_track_incomplete")
         {
            if(_notifications.rewardTrack == null || !_notifications.rewardTrack.hasRewardTrack(_loc3_[1]))
            {
               return -1;
            }
            return _notifications.rewardTrack.isRewardTrackComplete(_loc3_[1]) ? 0 : 1;
         }
         return 1;
      }
      
      public function showSafetyLockedNotification(param1:int) : void
      {
         if(_SafeStr_5745 && _SafeStr_5745.visible)
         {
            return;
         }
         _SafeStr_5745 = new SafetyLockedNotification(param1,_notifications.assets,_notifications.windowManager,_notifications.catalog,_notifications.toolBar);
      }
      
      public function hideSafetyLockedNotification() : void
      {
         if(!_SafeStr_5745)
         {
            return;
         }
         _SafeStr_5745.dispose();
      }
      
      private function onBadgeImage(param1:BadgeImageReadyEvent) : void
      {
         if(param1 != null && this._SafeStr_5264 != null)
         {
            _SafeStr_5264.replaceIcon(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_3252 = "_-L1o"
 * @identifier _SafeStr_5264 = "_-52P"
 * @identifier _SafeStr_5464 = "_-E1H"
 * @identifier _SafeStr_5647 = "_-920"
 * @identifier _SafeStr_5745 = "_-11p"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6000 = "_-M2O"
 * @identifier _SafeStr_6543 = "_-E2r"
 * @identifier _SafeStr_6674 = "_-3A"
 * @identifier _SafeStr_6817 = "_-N1l"
 * @identifier _SafeStr_9209 = "_-910"
 * @identifier _SafeStr_10239 = "_-91R"
 */
