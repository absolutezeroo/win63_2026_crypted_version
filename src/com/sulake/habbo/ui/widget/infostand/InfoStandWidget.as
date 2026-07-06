package com.sulake.habbo.ui.widget.infostand
{
   import _SafePkg_1731._SafeCls_3300;
   import _SafePkg_1749._SafeCls_1748;
   import _SafePkg_1749._SafeCls_1996;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.InfoStandWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetCommandsUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetFigureUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectPlaceEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSongUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUserActionMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class InfoStandWidget extends RoomWidgetBase
   {
      
      private static const PLACEMENT_PAGE_ID:int = -1;
      
      private const USER_VIEW:String = "infostand_user_view";
      
      private const _SafeStr_11368:String = "infostand_furni_view";
      
      private const PET_VIEW:String = "infostand_pet_view";
      
      private const BOT_VIEW:String = "infostand_bot_view";
      
      private const RENTABLE_BOT_VIEW:String = "infostand_rentable_bot_view";
      
      private const _SafeStr_10580:String = "infostand_jukebox_view";
      
      private const CRACKABLE_FURNI_VIEW:String = "infostand_crackable_furni_view";
      
      private const SONGDISK_VIEW:String = "infostand_songdisk_view";
      
      private var _SafeStr_6441:InfoStandFurniView;
      
      private var _SafeStr_4742:InfoStandUserView;
      
      private var _SafeStr_4982:InfoStandPetView;
      
      private var _SafeStr_5231:InfoStandBotView;
      
      private var _SafeStr_5666:InfoStandRentableBotView;
      
      private var _SafeStr_6421:InfoStandJukeboxView;
      
      private var _SafeStr_6534:InfoStandCrackableFurniView;
      
      private var _SafeStr_6297:InfoStandSongDiskView;
      
      private var _SafeStr_11586:Array;
      
      private var _SafeStr_6734:InfoStandUserData;
      
      private var _SafeStr_4620:InfoStandFurniData;
      
      private var _SafeStr_4853:InfoStandPetData;
      
      private var _SafeStr_8764:InfoStandRentableBotData;
      
      private var _SafeStr_4828:_SafeCls_1828;
      
      private var _SafeStr_4802:Timer;
      
      private var _config:_SafeCls_49;
      
      private const UPDATE_INTERVAL_MS:int = 3000;
      
      public function InfoStandWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_49, param6:IHabboCatalog)
      {
         super(param1,param2,param3,param4);
         _config = param5;
         _SafeStr_6441 = new InfoStandFurniView(this,"infostand_furni_view",param6);
         _SafeStr_4742 = new InfoStandUserView(this,"infostand_user_view");
         _SafeStr_4982 = new InfoStandPetView(this,"infostand_pet_view",param6);
         _SafeStr_5231 = new InfoStandBotView(this,"infostand_bot_view");
         _SafeStr_5666 = new InfoStandRentableBotView(this,"infostand_rentable_bot_view",param6);
         _SafeStr_6421 = new InfoStandJukeboxView(this,"infostand_jukebox_view",param6);
         _SafeStr_6534 = new InfoStandCrackableFurniView(this,"infostand_crackable_furni_view",param6);
         _SafeStr_6297 = new InfoStandSongDiskView(this,"infostand_songdisk_view",param6);
         _SafeStr_6734 = new InfoStandUserData();
         _SafeStr_4620 = new InfoStandFurniData();
         _SafeStr_4853 = new InfoStandPetData();
         _SafeStr_8764 = new InfoStandRentableBotData();
         _SafeStr_4802 = new Timer(3000);
         _SafeStr_4802.addEventListener("timer",onUpdateTimer);
         mainContainer.visible = false;
         this.handler.widget = this;
      }
      
      public function get handler() : InfoStandWidgetHandler
      {
         return _SafeStr_4574 as InfoStandWidgetHandler;
      }
      
      public function get furniView() : InfoStandFurniView
      {
         return _SafeStr_6441;
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return mainContainer;
      }
      
      public function get config() : _SafeCls_49
      {
         return _config;
      }
      
      public function get mainContainer() : _SafeCls_1828
      {
         if(_SafeStr_4828 == null)
         {
            _SafeStr_4828 = windowManager.createWindow("infostand_main_container","",4,0,0,new Rectangle(0,0,50,100)) as _SafeCls_1828;
            _SafeStr_4828.tags.push("room_widget_infostand");
            _SafeStr_4828.background = true;
            _SafeStr_4828.color = 0;
         }
         return _SafeStr_4828;
      }
      
      public function favouriteGroupUpdated(param1:int, param2:int, param3:int, param4:String) : void
      {
         var _loc6_:String = null;
         if(!userData || userData.userRoomId != param1)
         {
            return;
         }
         if(!mainContainer)
         {
            return;
         }
         var _loc5_:_SafeCls_1728 = mainContainer.findChildByName("infostand_user_view");
         if(!_loc5_ || !_loc5_.visible)
         {
            return;
         }
         _SafeStr_4742.clearGroupBadge();
         if(param2 != -1)
         {
            _loc6_ = handler.container.sessionDataManager.getGroupBadgeId(param2);
            userData.groupId = param2;
            userData.groupBadgeId = _loc6_;
            userData.groupName = param4;
            _SafeStr_4742.setGroupBadge(_loc6_);
         }
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_1728
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:_SafeCls_1728 = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1);
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
            _SafeCls_51.log("[InfoStandWidget] Missing window XML: " + param1);
         }
         return _loc3_;
      }
      
      public function setRelationshipStatus(param1:int, param2:_SafeCls_481) : void
      {
         if(_SafeStr_6734.userId == param1)
         {
            _SafeStr_4742.setRelationshipStatuses(param2);
         }
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
         _SafeStr_4802 = null;
         if(_SafeStr_4742)
         {
            _SafeStr_4742.dispose();
         }
         _SafeStr_4742 = null;
         if(_SafeStr_6441)
         {
            _SafeStr_6441.dispose();
         }
         _SafeStr_6441 = null;
         if(_SafeStr_5231)
         {
            _SafeStr_5231.dispose();
         }
         _SafeStr_5231 = null;
         if(_SafeStr_5666)
         {
            _SafeStr_5666.dispose();
         }
         _SafeStr_5666 = null;
         if(_SafeStr_4982)
         {
            _SafeStr_4982.dispose();
         }
         _SafeStr_4982 = null;
         if(_SafeStr_6421)
         {
            _SafeStr_6421.dispose();
         }
         _SafeStr_6421 = null;
         if(_SafeStr_6534)
         {
            _SafeStr_6534.dispose();
         }
         _SafeStr_6534 = null;
         if(_SafeStr_6297)
         {
            _SafeStr_6297.dispose();
         }
         _SafeStr_6297 = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWROUE_OBJECT_SELECTED",onRoomObjectSelected);
         param1.addEventListener("RWROUE_OBJECT_DESELECTED",onClose);
         param1.addEventListener("RWROUE_USER_REMOVED",onRoomObjectRemoved);
         param1.addEventListener("RWROUE_FURNI_REMOVED",onRoomObjectRemoved);
         param1.addEventListener("RWROUE_OBJECT_PLACED",onRoomObjectPlaced);
         param1.addEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.addEventListener("RWUIUE_PEER",onUserInfo);
         param1.addEventListener("RWUIUE_BOT",onBotInfo);
         param1.addEventListener("RWFIUE_FURNI",onFurniInfo);
         param1.addEventListener("RWRBIUE_RENTABLE_BOT",onRentableBotInfo);
         param1.addEventListener("RWPIUE_PET_INFO",onPetInfo);
         param1.addEventListener("RWPCUE_PET_COMMANDS",onPetCommands);
         param1.addEventListener("RWPCUE_OPEN_PET_TRAINING",onOpenPetTraining);
         param1.addEventListener("RWPCUE_CLOSE_PET_TRAINING",onClosePetTraining);
         param1.addEventListener("RWSUE_PLAYING_CHANGED",onSongUpdate);
         param1.addEventListener("RWSUE_DATA_RECEIVED",onSongUpdate);
         param1.addEventListener("RWPIUE_PET_FIGURE_UPDATE",onPetFigureUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWROUE_OBJECT_SELECTED",onRoomObjectSelected);
         param1.removeEventListener("RWROUE_OBJECT_DESELECTED",onClose);
         param1.removeEventListener("RWROUE_USER_REMOVED",onRoomObjectRemoved);
         param1.removeEventListener("RWROUE_FURNI_REMOVED",onRoomObjectRemoved);
         param1.removeEventListener("RWROUE_OBJECT_PLACED",onRoomObjectPlaced);
         param1.removeEventListener("RWUIUE_OWN_USER",onUserInfo);
         param1.removeEventListener("RWUIUE_PEER",onUserInfo);
         param1.removeEventListener("RWUIUE_BOT",onBotInfo);
         param1.removeEventListener("RWFIUE_FURNI",onFurniInfo);
         param1.removeEventListener("RWPIUE_PET_INFO",onPetInfo);
         param1.removeEventListener("RWPCUE_PET_COMMANDS",onPetCommands);
         param1.removeEventListener("RWPCUE_OPEN_PET_TRAINING",onOpenPetTraining);
         param1.removeEventListener("RWPCUE_CLOSE_PET_TRAINING",onClosePetTraining);
         param1.removeEventListener("RWSUE_PLAYING_CHANGED",onSongUpdate);
         param1.removeEventListener("RWSUE_DATA_RECEIVED",onSongUpdate);
         param1.removeEventListener("RWPIUE_PET_FIGURE_UPDATE",onPetFigureUpdate);
      }
      
      public function get rentableBotData() : InfoStandRentableBotData
      {
         return _SafeStr_8764;
      }
      
      public function get userData() : InfoStandUserData
      {
         return _SafeStr_6734;
      }
      
      public function get furniData() : InfoStandFurniData
      {
         return _SafeStr_4620;
      }
      
      public function get petData() : InfoStandPetData
      {
         return _SafeStr_4853;
      }
      
      private function onUpdateTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_4982 == null)
         {
            return;
         }
         messageListener.processWidgetMessage(new RoomWidgetUserActionMessage("RWUAM_REQUEST_PET_UPDATE",_SafeStr_4982.getCurrentPetId()));
      }
      
      private function onUserInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         var _loc2_:Boolean = _SafeStr_4742 != null && _SafeStr_4742.window != null && Boolean(_SafeStr_4742.window.visible) && _SafeStr_6734.userId == param1.webID;
         var _loc4_:Array = userData.badges;
         var _loc5_:Array = userData.selectedBadges;
         var _loc6_:Boolean = shouldPreserveDisplayedBadges(_loc2_,_loc4_,_loc5_,param1.badges,param1.selectedBadges);
         var _loc3_:Boolean = shouldPlayGlowForUserInfo(_loc2_,_loc4_,_loc5_,param1.badges,param1.selectedBadges);
         userData.setData(param1);
         if(_loc6_)
         {
            userData.badges = _loc4_;
            userData.selectedBadges = _loc5_;
         }
         if(handler.container.sessionDataManager.isBlocked(param1.webID))
         {
            return;
         }
         _SafeStr_4742.update(param1,_loc3_,_loc6_);
         selectView("infostand_user_view");
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
      }
      
      private function onBotInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         userData.setData(param1);
         _SafeStr_5231.update(param1);
         selectView("infostand_bot_view");
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
      }
      
      private function onRentableBotInfo(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         rentableBotData.setData(param1);
         _SafeStr_5666.update(param1);
         selectView("infostand_rentable_bot_view");
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
      }
      
      private function onFurniInfo(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         furniData.setData(param1);
         if(param1.extraParam == "RWEIEP_JUKEBOX")
         {
            _SafeStr_6421.update(param1);
            selectView("infostand_jukebox_view");
         }
         else if(param1.extraParam.indexOf("RWEIEP_SONGDISK") != -1)
         {
            _SafeStr_6297.update(param1);
            selectView("infostand_songdisk_view");
         }
         else if(param1.extraParam.indexOf("RWEIEP_CRACKABLE_FURNI") != -1)
         {
            _SafeStr_6534.update(param1);
            selectView("infostand_crackable_furni_view");
         }
         else
         {
            _SafeStr_6441.update(param1);
            selectView("infostand_furni_view");
         }
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
      }
      
      private function onPetInfo(param1:RoomWidgetPetInfoUpdateEvent) : void
      {
         petData.setData(param1);
         userData.petRespectLeft = param1.petRespectLeft;
         _SafeStr_4982.update(petData);
         selectView("infostand_pet_view");
         if(_SafeStr_4802)
         {
            _SafeStr_4802.start();
         }
      }
      
      private function onPetFigureUpdate(param1:RoomWidgetPetFigureUpdateEvent) : void
      {
         _SafeStr_4982.updateImage(param1.petId,param1.image);
      }
      
      private function onPetCommands(param1:RoomWidgetPetCommandsUpdateEvent) : void
      {
         var _loc2_:Array = param1.allCommands;
         var _loc3_:Array = param1.enabledCommands;
         if(petData.type == 0 && !_config.getBoolean("nest.breeding.dog.enabled") || petData.type == 1 && !_config.getBoolean("nest.breeding.cat.enabled") || petData.type == 5 && !_config.getBoolean("nest.breeding.pig.enabled"))
         {
            if(_loc2_.indexOf(46) != -1)
            {
               _loc2_.splice(_loc2_.indexOf(46),1);
            }
            if(_loc3_.indexOf(46) != -1)
            {
               _loc3_.splice(_loc3_.indexOf(46),1);
            }
         }
         _SafeStr_4982.updateEnabledTrainingCommands(param1.id,new CommandConfiguration(param1.allCommands,param1.enabledCommands));
      }
      
      private function onOpenPetTraining(param1:RoomWidgetUpdateEvent) : void
      {
         _SafeStr_4982.openTrainView();
      }
      
      private function onClosePetTraining(param1:RoomWidgetUpdateEvent) : void
      {
         _SafeStr_4982.closeTrainView();
      }
      
      public function updateUserData(param1:int, param2:String, param3:int, param4:String, param5:Boolean, param6:int = -1) : void
      {
         if(param1 != userData.userId)
         {
            return;
         }
         userData.badgesRank = param6;
         if(userData.isBot())
         {
            _SafeStr_5231.setFigure(param2);
         }
         else
         {
            _SafeStr_4742.setFigure(param2);
            _SafeStr_4742.setMotto(param4,param5);
            if(handler.isActivityDisplayEnabled)
            {
               _SafeStr_4742.achievementScore = param3;
            }
            _SafeStr_4742.badgesRank = param6;
         }
      }
      
      public function refreshBadges(param1:int, param2:Array = null) : void
      {
         if(param1 != userData.userId)
         {
            return;
         }
         param2 = param2 == null ? [] : param2;
         if(areSelectedBadgesEqual(userData.selectedBadges,param2))
         {
            return;
         }
         var _loc3_:Array = getBadgeCodesFromSelectedBadges(param2);
         userData.badges = _loc3_ == null ? [] : _loc3_;
         userData.selectedBadges = param2;
         if(userData.isBot())
         {
            _SafeStr_5231.updateBadges(userData.badges);
         }
         else
         {
            _SafeStr_4742.updateBadges(userData.badges,userData.selectedBadges,true);
         }
      }
      
      public function refreshBadge(param1:String) : void
      {
         var _loc2_:_SafeCls_3300 = null;
         var _loc3_:int = userData.getBadgeSlot(param1);
         if(_loc3_ >= 0)
         {
            _loc2_ = userData.getSelectedBadge(_loc3_);
            if(userData.isBot())
            {
               _SafeStr_5231.setBadge(_loc3_,param1);
            }
            else
            {
               _SafeStr_4742.setBadge(_loc3_,param1,_loc2_);
            }
            return;
         }
         if(param1 == userData.groupBadgeId)
         {
            _SafeStr_4742.setGroupBadge(param1);
         }
      }
      
      private function onRoomObjectPlaced(param1:RoomWidgetRoomObjectPlaceEvent) : void
      {
         if(param1.placementSource == "info_stand")
         {
            if(!param1.placedInRoom)
            {
               return;
            }
            switch(param1.category - 10)
            {
               case 0:
                  if(!param1.placedOnFloor)
                  {
                     return;
                  }
                  handler.container.connection.send(new _SafeCls_1996(-1,furniData.bcOfferId,furniData.extraParam,param1.x,param1.y,param1.direction));
                  break;
               case 10:
                  if(!param1.placedOnWall)
                  {
                     return;
                  }
                  handler.container.connection.send(new _SafeCls_1748(-1,furniData.bcOfferId,furniData.extraParam,param1.wallLocation));
            }
            requestItemToMover();
         }
      }
      
      public function requestItemToMover() : void
      {
         var _loc1_:IRoomEngine = handler.container.roomEngine;
         _loc1_.initializeRoomObjectInsert("info_stand",-furniData.bcOfferId,furniData.category,furniData.classId,furniData.extraParam,null,-1,-1,null,true);
      }
      
      private function onRoomObjectSelected(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         var _loc2_:RoomWidgetRoomObjectMessage = new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_INFO",param1.id,param1.category);
         messageListener.processWidgetMessage(_loc2_);
      }
      
      private function onRoomObjectRemoved(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         var _loc2_:Boolean = false;
         switch(param1.type)
         {
            case "RWROUE_FURNI_REMOVED":
               _loc2_ = param1.id == _SafeStr_4620.id;
               break;
            case "RWROUE_USER_REMOVED":
               if(_SafeStr_4742 != null && _SafeStr_4742.window != null && Boolean(_SafeStr_4742.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_6734.userRoomId;
                  break;
               }
               if(_SafeStr_4982 != null && _SafeStr_4982.window != null && Boolean(_SafeStr_4982.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_4853.roomIndex;
                  break;
               }
               if(_SafeStr_5231 != null && _SafeStr_5231.window != null && Boolean(_SafeStr_5231.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_6734.userRoomId;
                  break;
               }
               if(_SafeStr_5666 != null && _SafeStr_5666.window != null && Boolean(_SafeStr_5666.window.visible))
               {
                  _loc2_ = param1.id == _SafeStr_8764.userRoomId;
               }
         }
         if(_loc2_)
         {
            close();
         }
      }
      
      private function onSongUpdate(param1:RoomWidgetSongUpdateEvent) : void
      {
         _SafeStr_6421.updateSongInfo(param1);
         _SafeStr_6297.updateSongInfo(param1);
      }
      
      public function close() : void
      {
         hideChildren();
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
      }
      
      private function onClose(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         close();
         if(_SafeStr_4802)
         {
            _SafeStr_4802.stop();
         }
      }
      
      private function hideChildren() : void
      {
         var _loc1_:int = 0;
         if(_SafeStr_4828 != null)
         {
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_4828.numChildren)
            {
               _SafeStr_4828.getChildAt(_loc1_).visible = false;
               _loc1_++;
            }
         }
      }
      
      public function isFurniViewVisible() : Boolean
      {
         var _loc1_:_SafeCls_1728 = null;
         if(_SafeStr_4828 != null)
         {
            _loc1_ = _SafeStr_4828.getChildByName("infostand_furni_view") as _SafeCls_1728;
            if(_loc1_ != null)
            {
               return _loc1_.visible;
            }
         }
         return false;
      }
      
      private function selectView(param1:String) : void
      {
         hideChildren();
         var _loc2_:_SafeCls_1728 = mainContainer.getChildByName(param1) as _SafeCls_1728;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.visible = true;
         mainContainer.visible = true;
         mainContainer.width = _loc2_.width;
         mainContainer.height = _loc2_.height;
      }
      
      public function refreshContainer() : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < mainContainer.numChildren)
         {
            _loc2_ = mainContainer.getChildAt(_loc1_);
            if(_loc2_.visible)
            {
               mainContainer.width = _loc2_.width;
               mainContainer.height = _loc2_.height;
            }
            _loc1_++;
         }
      }
      
      override public function release() : void
      {
         close();
         super.release();
      }
      
      private function getBadgeCodesFromSelectedBadges(param1:Array) : Array
      {
         param1 = param1 == null ? [] : param1;
         var _loc2_:Array = [];
         for each(var _loc3_ in param1)
         {
            if(!(_loc3_ == null || _loc3_.slotIndex < 0))
            {
               _loc2_[_loc3_.slotIndex] = _loc3_.badgeCode;
            }
         }
         return _loc2_;
      }
      
      private function shouldPreserveDisplayedBadges(param1:Boolean, param2:Array, param3:Array, param4:Array, param5:Array) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(hasSelectedBadges(param3) && !hasSelectedBadges(param5))
         {
            return true;
         }
         return areDisplayedBadgesEqual(param2,param3,param4,param5);
      }
      
      private function shouldPlayGlowForUserInfo(param1:Boolean, param2:Array, param3:Array, param4:Array, param5:Array) : Boolean
      {
         if(!param1)
         {
            return true;
         }
         if(hasSelectedBadges(param3) && !hasSelectedBadges(param5))
         {
            return false;
         }
         return !areDisplayedBadgesEqual(param2,param3,param4,param5);
      }
      
      private function areDisplayedBadgesEqual(param1:Array, param2:Array, param3:Array, param4:Array) : Boolean
      {
         var _loc6_:Boolean = hasSelectedBadges(param2);
         var _loc5_:Boolean = hasSelectedBadges(param4);
         if(_loc6_ || _loc5_)
         {
            return _loc6_ && _loc5_ && areSelectedBadgesEqual(param2,param4);
         }
         return areBadgeCodesEqual(param1,param3);
      }
      
      private function hasSelectedBadges(param1:Array) : Boolean
      {
         return param1 != null && param1.length > 0;
      }
      
      private function areBadgeCodesEqual(param1:Array, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         param1 = param1 == null ? [] : param1;
         param2 = param2 == null ? [] : param2;
         if(param1.length != param2.length)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] !== param2[_loc3_])
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      private function areSelectedBadgesEqual(param1:Array, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         param1 = param1 == null ? [] : param1;
         param2 = param2 == null ? [] : param2;
         if(param1.length != param2.length)
         {
            return false;
         }
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            if(!areSelectedBadgeEntriesEqual(getSelectedBadgeBySlot(param1,_loc3_),getSelectedBadgeBySlot(param2,_loc3_)))
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      private function areSelectedBadgeEntriesEqual(param1:_SafeCls_3300, param2:_SafeCls_3300) : Boolean
      {
         if(param1 == param2)
         {
            return true;
         }
         if(param1 == null || param2 == null)
         {
            return false;
         }
         return param1.slotIndex == param2.slotIndex && param1.badgeCode == param2.badgeCode && param1.ownerCount == param2.ownerCount && param1.badgeRarityId == param2.badgeRarityId;
      }
      
      private function getSelectedBadgeBySlot(param1:Array, param2:int) : _SafeCls_3300
      {
         param1 = param1 == null ? [] : param1;
         for each(var _loc3_ in param1)
         {
            if(_loc3_ != null && _loc3_.slotIndex == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1748 = "_-E2h"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1996 = "_-Hc"
 * @identifier _SafeCls_3300 = "_-R23"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4620 = "_-N2o"
 * @identifier _SafeStr_4742 = "_-v1D"
 * @identifier _SafeStr_4802 = "_-w"
 * @identifier _SafeStr_4828 = "_-lK"
 * @identifier _SafeStr_4853 = "_-O2l"
 * @identifier _SafeStr_4982 = "_-pU"
 * @identifier _SafeStr_5231 = "_-M1S"
 * @identifier _SafeStr_5666 = "_-b1n"
 * @identifier _SafeStr_6297 = "_-Z1B"
 * @identifier _SafeStr_6421 = "_-I1R"
 * @identifier _SafeStr_6441 = "_-gi"
 * @identifier _SafeStr_6534 = "_-98"
 * @identifier _SafeStr_6734 = "_-e1D"
 * @identifier _SafeStr_8764 = "_-Q7"
 * @identifier _SafeStr_10580 = "_-DQ"
 * @identifier _SafeStr_11368 = "_-uN"
 * @identifier _SafeStr_11586 = "_-c9"
 */
