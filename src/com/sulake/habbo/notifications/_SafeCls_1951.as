package com.sulake.habbo.notifications
{
   import _SafePkg_2010._SafeCls_2924;
   import _SafePkg_2010._SafeCls_3025;
   import _SafePkg_2010._SafeCls_3483;
   import _SafePkg_2010._SafeCls_2009;
   import _SafePkg_2010._SafeCls_3933;
   import _SafePkg_2010._SafeCls_2793;
   import _SafePkg_2010._SafeCls_3752;
   import _SafePkg_2010._SafeCls_2011;
   import _SafePkg_2010._SafeCls_3209;
   import _SafePkg_2010._SafeCls_3327;
   import _SafePkg_1731._SafeCls_1995;
   import _SafePkg_1731._SafeCls_3930;
   import _SafePkg_2656.TreasureHuntWinnerInfo;
   import _SafePkg_2656._SafeCls_3563;
   import _SafePkg_2656._SafeCls_3955;
   import _SafePkg_2656._SafeCls_2655;
   import _SafePkg_1929._SafeCls_3236;
   import _SafePkg_2166._SafeCls_2299;
   import _SafePkg_3206._SafeCls_3771;
   import _SafePkg_1820._SafeCls_1819;
   import _SafePkg_2024._SafeCls_2210;
   import _SafePkg_2973._SafeCls_3432;
   import _SafePkg_2393._SafeCls_2959;
   import _SafePkg_3177._SafeCls_3540;
   import _SafePkg_3177._SafeCls_3244;
   import _SafePkg_2437._SafeCls_3168;
   import _SafePkg_3525._SafeCls_3524;
   import _SafePkg_1714._SafeCls_3028;
   import _SafePkg_1992._SafeCls_3927;
   import _SafePkg_1992._SafeCls_3006;
   import _SafePkg_1992._SafeCls_2629;
   import _SafePkg_1992._SafeCls_3220;
   import _SafePkg_2018._SafeCls_3440;
   import _SafePkg_2018._SafeCls_3669;
   import _SafePkg_2018._SafeCls_2947;
   import _SafePkg_2018._SafeCls_3755;
   import _SafePkg_2933._SafeCls_3929;
   import _SafePkg_2005._SafeCls_2078;
   import _SafePkg_1735._SafeCls_1734;
   import _SafePkg_2231._SafeCls_2845;
   import _SafePkg_2231._SafeCls_3718;
   import _SafePkg_2231._SafeCls_2771;
   import _SafePkg_2231._SafeCls_2884;
   import _SafePkg_1891._SafeCls_2001;
   import _SafePkg_3111._SafeCls_3977;
   import _SafePkg_2152._SafeCls_2990;
   import _SafePkg_2152._SafeCls_2483;
   import _SafePkg_2152._SafeCls_3162;
   import _SafePkg_2152._SafeCls_3608;
   import _SafePkg_1810._SafeCls_3693;
   import _SafePkg_1810._SafeCls_2688;
   import _SafePkg_1810._SafeCls_2614;
   import _SafePkg_1810._SafeCls_3586;
   import _SafePkg_1810._SafeCls_2787;
   import _SafePkg_1810._SafeCls_1809;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_2524._SafeCls_3013;
   import _SafePkg_1716._SafeCls_2311;
   import _SafePkg_1716._SafeCls_2466;
   import _SafePkg_2554._SafeCls_3943;
   import _SafePkg_2554._SafeCls_2577;
   import _SafePkg_2554._SafeCls_3868;
   import _SafePkg_2953._SafeCls_3957;
   import _SafePkg_2931._SafeCls_3204;
   import _SafePkg_2942._SafeCls_3790;
   import _SafePkg_3099._SafeCls_3856;
   import _SafePkg_3099._SafeCls_3474;
   import _SafePkg_3099._SafeCls_3098;
   import _SafePkg_2640.WiredTransactionSuccessContents;
   import _SafePkg_2640._SafeCls_3727;
   import _SafePkg_2640._SafeCls_3046;
   import _SafePkg_1708._SafeCls_1924;
   import _SafePkg_3435.NftEmeraldConvertResultMessageEvent;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.localization.ILocalization;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade._SafeCls_3049;
   import com.sulake.habbo.notifications.feed.data.GenericNotificationItemData;
   import com.sulake.habbo.notifications.singular.MOTDNotification;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1951 implements _SafeCls_67
   {
      
      private var _notifications:HabboNotifications;
      
      private var _communication:_SafeCls_73;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _bufferedTreasureHuntWinnerInfo:TreasureHuntWinnerInfo;
      
      private const CALL_FOR_HELP_NOTIFICATION_TYPE:String = "cfh.created";
      
      public function _SafeCls_1951(param1:HabboNotifications, param2:_SafeCls_73)
      {
         super();
         _notifications = param1;
         _communication = param2;
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_3168(onRoomMessagesNotification));
         addMessageEvent(new _SafeCls_1734(onPetRespectFailed));
         addMessageEvent(new _SafeCls_3927(onUserBannedMessageEvent));
         addMessageEvent(new _SafeCls_1924(onUserObject));
         addMessageEvent(new _SafeCls_3244(onWiredTransactionSuccess));
         addMessageEvent(new _SafeCls_3209(onInfoFeedEnable));
         addMessageEvent(new _SafeCls_3474(onTreasureHuntFail));
         addMessageEvent(new _SafeCls_3977(onWiredTradeTransactionNotification));
         addMessageEvent(new _SafeCls_2466(onClubGiftSelected));
         addMessageEvent(new _SafeCls_3933(onBroadcastMessageEvent));
         addMessageEvent(new _SafeCls_3432(onClaimProductResult));
         addMessageEvent(new _SafeCls_2947(onLoginFailedHotelClosed));
         addMessageEvent(new _SafeCls_2011(onActivityPointNotification));
         addMessageEvent(new _SafeCls_2793(onPetLevelNotification));
         addMessageEvent(new _SafeCls_2629(onModMessageEvent));
         addMessageEvent(new _SafeCls_2924(onRestoreClientMessageEvent));
         addMessageEvent(new _SafeCls_3220(onModCautionEvent));
         addMessageEvent(new _SafeCls_3204(onBadgeReceived));
         addMessageEvent(new _SafeCls_3006(onBanInfoMessageEvent));
         addMessageEvent(new _SafeCls_3752(onMOTD));
         addMessageEvent(new _SafeCls_3856(onTreasureHuntFirstWinner));
         addMessageEvent(new _SafeCls_2009(onLevelUp));
         addMessageEvent(new _SafeCls_3440(onHotelClosed));
         addMessageEvent(new _SafeCls_1995(onAccountSafetyLockStatusChanged));
         addMessageEvent(new _SafeCls_2210(onChatStyleNotification));
         addMessageEvent(new _SafeCls_3669(onHotelMaintenance));
         addMessageEvent(new _SafeCls_3755(onHotelClosing));
         addMessageEvent(new _SafeCls_3930(onRespectNotification));
         addMessageEvent(new _SafeCls_2078(onRecyclerFinished));
         addMessageEvent(new _SafeCls_2959(onPetReceived));
         addMessageEvent(new _SafeCls_3236(onRoomEnter));
         addMessageEvent(new NftEmeraldConvertResultMessageEvent(onNftEmeraldConvertResult));
         addMessageEvent(new _SafeCls_3540(onWiredTransactionFail));
         addMessageEvent(new _SafeCls_2134(onRoomEnter));
         addMessageEvent(new _SafeCls_3483(onNotificationDialogMessageEvent));
         addMessageEvent(new _SafeCls_3098(onTreasureHuntUpdate));
         addMessageEvent(new _SafeCls_3327(onClubGiftNotification));
         _notifications.activate();
      }
      
      private function getHuntName(param1:String) : String
      {
         return _notifications.localization.getLocalization("treasure_hunt." + param1 + ".name",param1);
      }
      
      private function onTreasureHuntUpdate(param1:_SafeCls_3098) : void
      {
         var _loc3_:String = null;
         var _loc2_:_SafeCls_3955 = param1.getParser();
         if(!_loc2_.isCompleted)
         {
            _loc3_ = _notifications.localization.getLocalizationWithParams("treasure_hunt.progress.desc","","current",_loc2_.stepsCompleted,"total",_loc2_.totalSteps,"hunt_name",getHuntName(_loc2_.huntId));
         }
         else
         {
            _loc3_ = _notifications.localization.getLocalizationWithParams("treasure_hunt.won.desc","","hunt_name",getHuntName(_loc2_.huntId));
         }
         _notifications.addItem(_loc3_,"treasure_hunt");
      }
      
      private function onTreasureHuntFail(param1:_SafeCls_3474) : void
      {
         var _loc2_:_SafeCls_3563 = param1.getParser();
         var _loc3_:String = _notifications.localization.getLocalizationWithParams("treasure_hunt.level_fail.desc","","level",_loc2_.requiredLevel,"level_paying",_loc2_.requiredLevelPaying);
         _notifications.addItem(_loc3_,"treasure_hunt");
      }
      
      private function onTreasureHuntFirstWinner(param1:_SafeCls_3856) : void
      {
         var _loc2_:_SafeCls_2655 = param1.getParser();
         _bufferedTreasureHuntWinnerInfo = _loc2_.winnerInfo;
         showTreasureHuntWinner();
      }
      
      private function showTreasureHuntWinner(param1:Boolean = false) : void
      {
         var _loc5_:TreasureHuntWinnerInfo = _bufferedTreasureHuntWinnerInfo;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:String = _notifications.localization.getLocalizationWithParams("treasure_hunt.winner.desc","","user_name",_loc5_.userName,"hunt_name",getHuntName(_loc5_.huntId));
         var _loc4_:_SafeCls_1793 = _notifications.avatarRenderManager.createAvatarImage(_loc5_.userFigure,"h",_loc5_.userGender,param1 ? null : this);
         var _loc2_:BitmapData = null;
         if(_loc4_ != null && !_loc4_.isPlaceholder())
         {
            _loc2_ = HabboFaceFocuser.focusUserFace(_loc4_,"head",3,1);
            _loc4_.dispose();
         }
         if(_loc4_ != null || param1)
         {
            _notifications.addItemWithBitmap(_loc3_,"treasure_hunt",_loc2_);
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(_bufferedTreasureHuntWinnerInfo != null && _bufferedTreasureHuntWinnerInfo.userFigure == param1)
         {
            showTreasureHuntWinner(true);
         }
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communication.addHabboConnectionMessageEvent(param1));
      }
      
      public function dispose() : void
      {
         if(_messageEvents != null && _communication != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         _messageEvents = null;
         _notifications = null;
         _communication = null;
      }
      
      private function useNotificationFeed() : Boolean
      {
         return _notifications.getBoolean("notification.feed.enabled");
      }
      
      private function useNotifications() : Boolean
      {
         return _notifications.getBoolean("notification.items.enabled");
      }
      
      internal function onMOTD(param1:IMessageEvent) : void
      {
         var _loc4_:GenericNotificationItemData = null;
         var _loc5_:_SafeCls_3752 = param1 as _SafeCls_3752;
         var _loc3_:_SafeCls_2787 = _loc5_.getParser() as _SafeCls_2787;
         if(_loc3_.messages && _loc3_.messages.length > 0)
         {
            if(useNotifications())
            {
               new MOTDNotification(_loc3_.messages,_notifications.assetLibrary,_notifications.windowManager);
            }
            if(useNotificationFeed())
            {
               for each(var _loc2_ in _loc3_.messages)
               {
                  _loc4_ = new GenericNotificationItemData();
                  _loc4_.title = _loc2_;
                  _loc4_.timeStamp = getTimer();
                  _notifications.feedController.addFeedItem(3,_loc4_);
               }
            }
         }
      }
      
      private function onLevelUp(param1:IMessageEvent) : void
      {
         var _loc4_:String = null;
         _loc4_ = "notification.new.achievement";
         var _loc2_:_SafeCls_2009 = param1 as _SafeCls_2009;
         var _loc3_:_SafeCls_1809 = _loc2_.getParser();
         var _loc6_:String = _notifications.localization.getBadgeName(_loc3_.data.badgeCode);
         _notifications.localization.registerParameter("notification.new.achievement","achievement_name",_loc6_);
         var _loc7_:String = _notifications.localization.getLocalization("notification.new.achievement");
         var _loc5_:BitmapData = _notifications.sessionDataManager.requestBadgeImage(_loc3_.data.badgeCode);
         _notifications.singularController.addItem(_loc7_,"achievement",_loc5_,null,_loc3_.data.badgeCode,"questengine/achievements/" + _loc3_.data.category);
      }
      
      private function onBadgeReceived(param1:IMessageEvent) : void
      {
         var _loc5_:String = null;
         _loc5_ = "notification.new.badge";
         var _loc2_:_SafeCls_3204 = param1 as _SafeCls_3204;
         var _loc3_:_SafeCls_3771 = _loc2_.getParser();
         var _loc4_:String = _notifications.localization.getBadgeName(_loc3_.badgeCode);
         _notifications.localization.registerParameter("notification.new.badge","badge_name",_loc4_);
         var _loc7_:String = _notifications.localization.getLocalization("notification.new.badge");
         var _loc6_:BitmapData = _notifications.sessionDataManager.requestBadgeImage(_loc3_.badgeCode);
         _notifications.singularController.addItem(_loc7_,"badge_received",_loc6_,null,_loc3_.badgeCode,"inventory/open/badges");
      }
      
      internal function onRespectNotification(param1:IMessageEvent) : void
      {
         var _loc4_:ILocalization = null;
         var _loc2_:ILocalization = null;
         var _loc3_:_SafeCls_3930 = param1 as _SafeCls_3930;
         if(_notifications.sessionDataManager.userId == _loc3_.userId)
         {
            _notifications.localization.registerParameter("notifications.text.respect.2","count",String(_loc3_.respectTotal));
            _loc4_ = _notifications.localization.getLocalizationRaw("notifications.text.respect.1");
            _loc2_ = _notifications.localization.getLocalizationRaw("notifications.text.respect.2");
            if(_loc4_)
            {
               _notifications.singularController.addItem(_loc4_.value,"respect",null);
            }
            if(_loc2_)
            {
               _notifications.singularController.addItem(_loc2_.value,"respect",null);
            }
         }
      }
      
      private function onRoomMessagesNotification(param1:_SafeCls_3168) : void
      {
         var _loc2_:ILocalization = null;
         var _loc3_:_SafeCls_3790 = param1.getParser();
         _notifications.localization.registerParameter("notifications.text.room.messages.posted","room_name",_loc3_.roomName);
         _notifications.localization.registerParameter("notifications.text.room.messages.posted","messages_count",_loc3_.messageCount.toString());
         _loc2_ = _notifications.localization.getLocalizationRaw("notifications.text.room.messages.posted");
         var _loc6_:BitmapDataAsset = _notifications.assets.getAssetByName("if_icon_temp_png") as BitmapDataAsset;
         var _loc4_:BitmapData = _loc6_.content as BitmapData;
         if(_loc2_)
         {
            _notifications.singularController.addItem(_loc2_.value,"roommessagesposted",_loc4_.clone());
         }
      }
      
      private function onRecyclerFinished(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2299 = (param1 as _SafeCls_2078).getParser();
         if(_loc3_ == null || _loc3_.recyclerFinishedStatus != 1)
         {
            return;
         }
         var _loc2_:ILocalization = _notifications.localization.getLocalizationRaw("notifications.text.recycle.ok");
         if(_loc2_)
         {
            _notifications.singularController.addItem(_loc2_.value,"recyclerok",null);
         }
         _SafeCls_51.log("[HabboNotifications] recycle ok");
      }
      
      private function onAntiSpamTriggered(param1:_SafeCls_3025) : void
      {
         if(param1 == null)
         {
            return;
         }
      }
      
      private function onInfoFeedEnable(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3209 = param1 as _SafeCls_3209;
         if(_loc2_ != null)
         {
            _notifications.disabled = !_loc2_.enabled;
         }
      }
      
      private function onModCautionEvent(param1:IMessageEvent) : void
      {
         var _loc3_:GenericNotificationItemData = null;
         var _loc2_:_SafeCls_3718 = (param1 as _SafeCls_3220).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         if(useNotifications())
         {
            _notifications.singularController.alertDialogManager.handleModeratorCaution(_loc2_.message,_loc2_.url);
         }
         if(useNotificationFeed())
         {
            _loc3_ = new GenericNotificationItemData();
            _loc3_.title = _loc2_.message;
            _loc3_.buttonAction = _loc2_.url;
            _loc3_.buttonCaption = _loc2_.url;
            _loc3_.timeStamp = getTimer();
            _notifications.feedController.addFeedItem(3,_loc3_);
         }
      }
      
      private function onModMessageEvent(param1:IMessageEvent) : void
      {
         var _loc3_:GenericNotificationItemData = null;
         var _loc2_:_SafeCls_2771 = (param1 as _SafeCls_2629).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         if(useNotifications())
         {
            _notifications.singularController.alertDialogManager.handleModeratorMessage(_loc2_.message,_loc2_.url);
         }
         if(useNotificationFeed())
         {
            _loc3_ = new GenericNotificationItemData();
            _loc3_.title = _loc2_.message;
            _loc3_.buttonAction = _loc2_.url;
            _loc3_.buttonCaption = _loc2_.url;
            _loc3_.timeStamp = getTimer();
            _notifications.feedController.addFeedItem(3,_loc3_);
         }
      }
      
      private function onUserBannedMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2845 = (param1 as _SafeCls_3927).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleUserBannedMessage(_loc2_.message);
      }
      
      private function onBanInfoMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2884 = (param1 as _SafeCls_3006).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleBanInfoMessage(_loc2_.reason,_loc2_.banExpirySeconds,_loc2_.localizedReason);
      }
      
      private function onHotelClosing(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2483 = (param1 as _SafeCls_3755).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleHotelClosingMessage(_loc2_.minutesUntilClosing);
      }
      
      private function onHotelMaintenance(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3162 = (param1 as _SafeCls_3669).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleHotelMaintenanceMessage(_loc2_.minutesUntilMaintenance,_loc2_.duration);
      }
      
      private function onHotelClosed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3608 = (param1 as _SafeCls_3440).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleHotelClosedMessage(_loc2_.openHour,_loc2_.openMinute,_loc2_.userThrownOutAtClose);
      }
      
      private function onLoginFailedHotelClosed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2990 = (param1 as _SafeCls_2947).getParser();
         if(_loc2_ == null || _notifications.singularController.alertDialogManager == null)
         {
            return;
         }
         _notifications.singularController.alertDialogManager.handleLoginFailedHotelClosedMessage(_loc2_.openHour,_loc2_.openMinute);
      }
      
      private function onRestoreClientMessageEvent(param1:IMessageEvent) : void
      {
         HabboWebTools.closeWebPageAndRestoreClient();
      }
      
      private function onPetLevelNotification(param1:_SafeCls_2793) : void
      {
         var _loc2_:_SafeCls_3943 = null;
         var _loc5_:BitmapData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_3586 = param1.getParser();
         _notifications.localization.registerParameter("notifications.text.petlevel","pet_name",_loc4_.petName);
         _notifications.localization.registerParameter("notifications.text.petlevel","level",_loc4_.level.toString());
         var _loc3_:ILocalization = _notifications.localization.getLocalizationRaw("notifications.text.petlevel");
         if(_loc3_)
         {
            _loc2_ = _loc4_.figureData;
            _loc5_ = _notifications.petImageUtility.getPetImage(_loc2_.typeId,_loc2_.paletteId,_loc2_.color);
            _notifications.singularController.addItem(_loc3_.value,"petlevel",_loc5_);
         }
      }
      
      private function onPetReceived(param1:_SafeCls_2959) : void
      {
         var _loc2_:ILocalization = null;
         var _loc4_:_SafeCls_2577 = null;
         var _loc5_:BitmapData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3868 = param1.getParser();
         if(_loc3_.boughtAsGift)
         {
            _loc2_ = _notifications.localization.getLocalizationRaw("notifications.text.petbought");
         }
         else
         {
            _loc2_ = _notifications.localization.getLocalizationRaw("notifications.text.petreceived");
         }
         if(_loc2_)
         {
            _loc4_ = _loc3_.pet;
            _loc5_ = _notifications.petImageUtility.getPetImage(_loc4_.typeId,_loc4_.paletteId,_loc4_.color);
            _notifications.singularController.addItem(_loc2_.value,"petlevel",_loc5_);
         }
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         _notifications.singularController.showModerationDisclaimer();
      }
      
      private function onBroadcastMessageEvent(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_2614 = (param1 as _SafeCls_3933).getParser();
         var _loc2_:String = _loc4_.messageText;
         var _loc3_:RegExp = /\\r/g;
         _loc2_ = _loc2_.replace(_loc3_,"\r");
         _notifications.windowManager.simpleAlert("${notifications.broadcast.title}","",_loc2_,"","",null,"illumina_alert_illustrations_frank_neutral_png");
      }
      
      private function onNotificationDialogMessageEvent(param1:_SafeCls_3483) : void
      {
         var _loc2_:_SafeCls_2688 = param1.getParser();
         if("cfh.created" == _loc2_.type)
         {
            showCallCreatedNotification(_loc2_.parameters["message"],_loc2_.parameters["linkUrl"]);
         }
         else
         {
            _notifications.showNotification(_loc2_.type,_loc2_.parameters);
         }
      }
      
      private function showCallCreatedNotification(param1:String, param2:String) : void
      {
         var _loc3_:String = param1.replace(/\\r/g,"\r");
         if(param2 != null)
         {
            _notifications.windowManager.simpleAlert("${help.cfh.sent.title}","",_loc3_,"${help.main.faq.link.text}",param2,null,"illumina_alert_illustrations_frank_neutral_png");
         }
         else
         {
            _notifications.windowManager.simpleAlert("${help.cfh.sent.title}","",_loc3_,null,null,null,"illumina_alert_illustrations_frank_neutral_png");
         }
      }
      
      private function onPetRespectFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3013 = (param1 as _SafeCls_1734).getParser();
         this._notifications.localization.registerParameter("room.error.pets.respectfailed","required_age","" + _loc2_.requiredDays);
         this._notifications.localization.registerParameter("room.error.pets.respectfailed","avatar_age","" + _loc2_.avatarAgeInDays);
         _notifications.windowManager.alert("${error.title}","${room.error.pets.respectfailed}",0,onAlert);
      }
      
      public function onAlert(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param2.type == "WE_OK" || param2.type == "WE_CANCEL")
         {
            param1.dispose();
         }
      }
      
      private function onClubGiftNotification(param1:_SafeCls_3327) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:_SafeCls_3693 = param1.getParser();
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.numGifts < 1)
         {
            return;
         }
         _notifications.singularController.showClubGiftNotification(_loc2_.numGifts);
      }
      
      private function onUserObject(param1:_SafeCls_1924) : void
      {
         var _loc2_:_SafeCls_1819 = param1.getParser();
         if(_loc2_.accountSafetyLocked)
         {
            _notifications.singularController.showSafetyLockedNotification(_loc2_.id);
         }
      }
      
      private function onAccountSafetyLockStatusChanged(param1:_SafeCls_1995) : void
      {
         var _loc2_:_SafeCls_2001 = param1.getParser();
         if(_loc2_.status == 1)
         {
            _notifications.singularController.hideSafetyLockedNotification();
         }
      }
      
      private function onClubGiftSelected(param1:_SafeCls_2466) : void
      {
         if(!param1 || !_notifications.localization)
         {
            return;
         }
         var _loc3_:_SafeCls_3028 = param1.getParser();
         if(!_loc3_)
         {
            return;
         }
         var _loc6_:Array = _loc3_.products;
         if(!_loc6_ || _loc6_.length == 0)
         {
            return;
         }
         var _loc2_:_SafeCls_2311 = _loc6_[0] as _SafeCls_2311;
         if(!_loc2_)
         {
            return;
         }
         var _loc5_:String = _notifications.localization.getLocalization("notifications.text.club_gift.received");
         var _loc4_:BitmapData = _notifications.productImageUtility.getProductImage(_loc2_.productType,_loc2_.furniClassId,_loc2_.extraParam);
         _notifications.singularController.addItem(_loc5_,"info",_loc4_);
      }
      
      private function onActivityPointNotification(param1:_SafeCls_2011) : void
      {
         var _loc3_:String = null;
         var _loc2_:BitmapData = null;
         if(param1.change <= 0)
         {
            return;
         }
         switch(param1.type - 5)
         {
            case 0:
               _loc3_ = _notifications.localization.getLocalizationWithParams("notifications.text.loyalty.received","","amount",param1.change);
               _loc2_ = _notifications.assets.getAssetByName("if_icon_diamond_png").content as BitmapData;
               _notifications.singularController.addItem(_loc3_,"info",_loc2_.clone());
               return;
            default:
               return;
         }
      }
      
      private function onNftEmeraldConvertResult(param1:IMessageEvent) : void
      {
         var _loc2_:NftEmeraldConvertResultMessageEvent = param1 as NftEmeraldConvertResultMessageEvent;
         var _loc3_:_SafeCls_3524 = _loc2_.getParser();
         if(_loc2_ == null || _loc3_ == null)
         {
            return;
         }
         if(_loc3_.result == 0)
         {
            return;
         }
         if(_loc3_.result == 5)
         {
            _notifications.addItem(_notifications.localization.getLocalization("notification.nft.emerald_convert.not_in_collector","To convert this Emerald furni, it needs to be in your Collector Wallet"),"info");
            return;
         }
         _notifications.addItem(_notifications.localization.getLocalization("notification.nft.emerald_convert_failed"),"info");
      }
      
      private function onChatStyleNotification(param1:_SafeCls_2210) : void
      {
         var _loc2_:_SafeCls_3929 = param1.getParser();
         var _loc4_:String = _notifications.localization.getLocalization(_loc2_.added ? "notification.chatstyles.added" : "notification.chatstyles.removed");
         var _loc3_:BitmapData = _notifications.freeFlowChat.chatStyleLibrary.getStyle(_loc2_.styleId).selectorPreview.clone();
         _notifications.addItemWithBitmap(_loc4_,"info",_loc3_);
      }
      
      private function onWiredTradeTransactionNotification(param1:_SafeCls_3977) : void
      {
         var _loc2_:_SafeCls_3049 = param1.getParser();
         var _loc3_:String = _notifications.localization.getLocalizationWithParams("wired_transactions.notification.trade_error","","error",_notifications.localization.getLocalization("wired_transactions.notification.trade_error." + _loc2_.tradeTransactionNotificationId));
         _notifications.addItem(_loc3_,"info","chests_icon_trading_error");
      }
      
      private function onWiredTransactionSuccess(param1:_SafeCls_3244) : void
      {
         var _loc2_:_SafeCls_3727 = param1.getParser();
         var _loc3_:WiredTransactionSuccessContents = _loc2_.contents;
         var _loc4_:String = "wired_transactions.notification.success." + _loc3_.transactionSuccessTypeId;
         if(_loc3_.rewardContents != null && !_loc3_.openByDefault)
         {
            _loc4_ += ".click_to_popup";
         }
         var _loc6_:String = null;
         if(_loc3_.rewardContents != null)
         {
            _loc6_ = "wiredrewards/open/" + _loc3_.internalId;
         }
         var _loc5_:String = _notifications.localization.getLocalizationWithParams(_loc4_,_notifications.localization.getLocalization("wired_transactions.notification.success"));
         _notifications.addItem(_loc5_,"info","chests_icon_successful",_loc6_);
      }
      
      private function onWiredTransactionFail(param1:_SafeCls_3540) : void
      {
         var _loc2_:_SafeCls_3046 = param1.getParser();
         var _loc3_:String = _notifications.localization.getLocalizationWithParams("wired_transactions.notification.fail","","reason",_notifications.localization.getLocalization("wired_transactions.notification.fail." + _loc2_.transactionFailureTypeId));
         _notifications.addItem(_loc3_,"info","chests_icon_rejected");
      }
      
      private function onClaimProductResult(param1:_SafeCls_3432) : void
      {
         var _loc3_:_SafeCls_3957 = param1.getParser();
         var _loc2_:String = _notifications.localization.getLocalization("claim_product.name." + _loc3_.claimId,_loc3_.claimId);
         var _loc4_:String = _notifications.localization.getLocalizationWithParams("claim_product.result." + _loc3_.result,"","claim_name",_loc2_);
         _notifications.addItem(_loc4_,"info");
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_1734 = "_-K1i"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1809 = "_-yB"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_1995 = "_-X2P"
 * @identifier _SafeCls_2001 = "_-dc"
 * @identifier _SafeCls_2009 = "_-F2Z"
 * @identifier _SafeCls_2011 = "_-eI"
 * @identifier _SafeCls_2078 = "_-a2r"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2210 = "_-Zs"
 * @identifier _SafeCls_2299 = "_-92h"
 * @identifier _SafeCls_2311 = "_-9x"
 * @identifier _SafeCls_2466 = "_-Q2e"
 * @identifier _SafeCls_2483 = "_-jM"
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafeCls_2614 = "_-F2o"
 * @identifier _SafeCls_2629 = "_-U1r"
 * @identifier _SafeCls_2655 = "_-rt"
 * @identifier _SafeCls_2688 = "_-Ey"
 * @identifier _SafeCls_2771 = "_-g1W"
 * @identifier _SafeCls_2787 = "_-c1V"
 * @identifier _SafeCls_2793 = "_-V1q"
 * @identifier _SafeCls_2845 = "_-41S"
 * @identifier _SafeCls_2884 = "_-i1z"
 * @identifier _SafeCls_2924 = "_-02G"
 * @identifier _SafeCls_2947 = "_-i1N"
 * @identifier _SafeCls_2959 = "_-lZ"
 * @identifier _SafeCls_2990 = "_-B1R"
 * @identifier _SafeCls_3006 = "_-B1P"
 * @identifier _SafeCls_3013 = "_-e1T"
 * @identifier _SafeCls_3025 = "_-02h"
 * @identifier _SafeCls_3028 = "_-z1d"
 * @identifier _SafeCls_3046 = "_-a1X"
 * @identifier _SafeCls_3049 = "_-X10"
 * @identifier _SafeCls_3098 = "_-T1Y"
 * @identifier _SafeCls_3162 = "_-rA"
 * @identifier _SafeCls_3168 = "_-Gy"
 * @identifier _SafeCls_3204 = "_-R2K"
 * @identifier _SafeCls_3209 = "_-p1f"
 * @identifier _SafeCls_3220 = "_-n1H"
 * @identifier _SafeCls_3236 = "_-7C"
 * @identifier _SafeCls_3244 = "_-or"
 * @identifier _SafeCls_3327 = "_-pa"
 * @identifier _SafeCls_3432 = "_-i7"
 * @identifier _SafeCls_3440 = "_-Nq"
 * @identifier _SafeCls_3474 = "_-911"
 * @identifier _SafeCls_3483 = "_-625"
 * @identifier _SafeCls_3524 = "_-c1W"
 * @identifier _SafeCls_3540 = "_-7Y"
 * @identifier _SafeCls_3563 = "_-U1G"
 * @identifier _SafeCls_3586 = "_-Q14"
 * @identifier _SafeCls_3608 = "_-zJ"
 * @identifier _SafeCls_3669 = "_-a2z"
 * @identifier _SafeCls_3693 = "_-E2R"
 * @identifier _SafeCls_3718 = "_-4D"
 * @identifier _SafeCls_3727 = "_-A28"
 * @identifier _SafeCls_3752 = "_-Z2A"
 * @identifier _SafeCls_3755 = "_-qd"
 * @identifier _SafeCls_3771 = "_-xt"
 * @identifier _SafeCls_3790 = "_-V2v"
 * @identifier _SafeCls_3856 = "_-02F"
 * @identifier _SafeCls_3868 = "_-M2x"
 * @identifier _SafeCls_3927 = "_-3v"
 * @identifier _SafeCls_3929 = "_-029"
 * @identifier _SafeCls_3930 = "_-Z2s"
 * @identifier _SafeCls_3933 = "_-T8"
 * @identifier _SafeCls_3943 = "_-629"
 * @identifier _SafeCls_3955 = "_-dW"
 * @identifier _SafeCls_3957 = "_-1L"
 * @identifier _SafeCls_3977 = "_-y1J"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafePkg_2018 = "_-I1B"
 * @identifier _SafePkg_2024 = "_-B2d"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafePkg_2166 = "_-6a"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafePkg_2393 = "_-D2t"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_2656 = "_-42J"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafePkg_2933 = "_-L1G"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafePkg_2953 = "_-Yk"
 * @identifier _SafePkg_2973 = "_-C26"
 * @identifier _SafePkg_3099 = "_-iq"
 * @identifier _SafePkg_3111 = "_-QG"
 * @identifier _SafePkg_3177 = "_-EO"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafePkg_3435 = "_-r16"
 * @identifier _SafePkg_3525 = "_-GI"
 */
