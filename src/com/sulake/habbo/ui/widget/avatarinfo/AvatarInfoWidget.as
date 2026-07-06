package com.sulake.habbo.ui.widget.avatarinfo
{
   import _SafePkg_3419._SafeCls_3418;
   import _SafePkg_3419._SafeCls_3504;
   import _SafePkg_1910._SafeCls_2980;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.inventory.events.HabboInventoryEffectsEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.events.WiredUserClickHandledEvent;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.AvatarInfoWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills.BotChangeNameConfiguration;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills.BotChatterMarkovConfiguration;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills.BotSkillConfigurationViewBase;
   import com.sulake.habbo.ui.widget.avatarinfo.botskills._SafeCls_2698;
   import com.sulake.habbo.ui.widget.contextmenu.ContextInfoView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_1870;
   import com.sulake.habbo.ui.widget.events.ConfirmPetBreedingPetData;
   import com.sulake.habbo.ui.widget.events.RoomWidgetAvatarInfoEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetConfirmPetBreedingEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetConfirmPetBreedingResultEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetBreedingEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetBreedingResultEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetLevelUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetStatusUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotForceOpenContextMenuEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotSkillListUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectNameEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserLocationUpdateEvent;
   import com.sulake.habbo.ui.widget.events.UseProductItem;
   import com.sulake.habbo.ui.widget.memenu._SafeCls_3596;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetGetObjectLocationMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class AvatarInfoWidget extends RoomWidgetBase implements _SafeCls_64, _SafeCls_1870
   {
      
      private static const EFFECT_TYPE_RIDE:int = 77;
      
      private static const EFFECT_TYPE_DEEP_WATER:int = 29;
      
      private static const EFFECT_TYPE_SHALLOW_WATER:int = 30;
      
      private static const _SafeStr_10794:int = 185;
      
      private static const AVATAR_HIGHLIGHT_DURATION_MSEC:int = 5000;
      
      private static const _SafeStr_10783:String = "avatar";
      
      private static const _SafeStr_11443:String = "use_minimized_own_avatar_menu";
      
      private var _SafeStr_4617:_SafeCls_50;
      
      private var _SafeStr_5128:_SafeCls_49;
      
      private var _SafeStr_4550:AvatarContextInfoButtonView;
      
      private var _SafeStr_4895:DecorateModeView;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _SafeStr_6130:Boolean = false;
      
      private var _SafeStr_6159:Timer;
      
      private var _SafeStr_7849:_SafeCls_2798;
      
      private var _SafeStr_4824:_SafeCls_2578;
      
      private var _SafeStr_5133:PetInfoData;
      
      private var _SafeStr_7543:int = -1;
      
      private var _SafeStr_10401:Boolean = true;
      
      private var _SafeStr_5843:AvatarContextInfoButtonView;
      
      private var _cachedOwnAvatarMenu:OwnAvatarMenuView;
      
      private var _SafeStr_5648:AvatarMenuView;
      
      private var _SafeStr_5587:RentableBotMenuView;
      
      private var _SafeStr_6484:OwnPetMenuView;
      
      private var _SafeStr_5550:PetMenuView;
      
      private var _SafeStr_6774:NewUserHelpView;
      
      private var _avatarNameBubbles:_SafeCls_481;
      
      private var _useProductBubbles:_SafeCls_481;
      
      private var _breedPetBubbles:_SafeCls_481;
      
      private var _SafeStr_4966:UseProductConfirmationView;
      
      private var _SafeStr_4972:BreedMonsterPlantsConfirmationView;
      
      private var _SafeStr_5284:ConfirmPetBreedingView;
      
      private var _SafeStr_4888:BreedPetsResultView;
      
      private var _breedingConfirmationAlert:_SafeCls_1785;
      
      private var _SafeStr_7960:int = -1;
      
      private var _SafeStr_6730:int = -1;
      
      private var _SafeStr_7727:Boolean = false;
      
      private var _handlePetInfo:Boolean = true;
      
      private var _catalog:IHabboCatalog;
      
      private var _roomEvents:IHabboUserDefinedRoomEvents;
      
      private var _SafeStr_5434:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_5950:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_8360:NestBreedingSuccessView;
      
      private var _SafeStr_5652:int;
      
      private var _buttonsSetup:Function;
      
      public function AvatarInfoWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_49, param5:_SafeCls_85, param6:_SafeCls_50, param7:IHabboCatalog, param8:IHabboUserDefinedRoomEvents)
      {
         super(param1,param2,param3,param5);
         _SafeStr_4617 = param6;
         _catalog = param7;
         _roomEvents = param8;
         _SafeStr_5128 = param4;
         _SafeStr_7849 = new _SafeCls_2798();
         _SafeStr_5133 = new PetInfoData();
         _SafeStr_4824 = null;
         _avatarNameBubbles = new _SafeCls_481();
         _useProductBubbles = new _SafeCls_481();
         _breedPetBubbles = new _SafeCls_481();
         this.handler.roomEngine.events.addEventListener("REOE_ADDED",onRoomObjectAdded);
         this.handler.roomEngine.events.addEventListener("REOE_REMOVED",onRoomObjectRemoved);
         this.handler.container.inventory.events.addEventListener("HIEE_EFFECTS_CHANGED",onEffectsChanged);
         _roomEvents.events.addEventListener("WIRED_USER_CLICK_HANDLED",onUserClickHandledEvent);
         this.handler.widget = this;
      }
      
      public function get component() : _SafeCls_50
      {
         return _SafeStr_4617;
      }
      
      public function get handler() : AvatarInfoWidgetHandler
      {
         return _SafeStr_4574 as AvatarInfoWidgetHandler;
      }
      
      public function get configuration() : _SafeCls_49
      {
         return _SafeStr_5128;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _SafeStr_4683;
      }
      
      public function set handlePetInfo(param1:Boolean) : void
      {
         _handlePetInfo = param1;
      }
      
      private function onRoomObjectAdded(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:_SafeCls_1826 = null;
         var _loc3_:_SafeCls_66 = null;
         if(param1.category == 100 && handler != null && handler.roomSession != null)
         {
            _loc2_ = handler.roomSession.userDataManager.getUserDataByIndex(param1.objectId);
            _loc3_ = handler.friendList;
            if(_loc2_ && _loc3_)
            {
               if(handler.friendList.getFriendNames().indexOf(_loc2_.name) > -1)
               {
                  showUserName(_loc2_,param1.objectId);
               }
            }
         }
      }
      
      private function onRoomObjectRemoved(param1:RoomEngineObjectEvent) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         if(param1.category == 100)
         {
            for each(var _loc2_ in _avatarNameBubbles)
            {
               if(_loc2_.objectId == param1.objectId)
               {
                  removeView(_loc2_,false);
               }
            }
            _loc4_ = [];
            for each(var _loc8_ in _breedPetBubbles)
            {
               _loc6_ = _loc8_.requestRoomObjectId;
               if(_loc6_ == _loc5_)
               {
                  _loc4_.push(_loc8_);
               }
            }
            for each(_loc8_ in _loc4_)
            {
               removeView(_loc8_,false);
            }
            if(_SafeStr_4972 != null)
            {
               if(param1.objectId == _SafeStr_4972.requestRoomObjectId || param1.objectId == _SafeStr_4972.targetRoomObjectId)
               {
                  removeBreedMonsterPlantsConfirmationView();
               }
            }
            if(_SafeStr_5284 != null)
            {
               if(param1.objectId == _SafeStr_5284.requestRoomObjectId || param1.objectId == _SafeStr_5284.targetRoomObjectId)
               {
                  removeConfirmPetBreedingView();
               }
            }
            if(_SafeStr_4966 != null)
            {
               if(param1.objectId == _SafeStr_4966.requestObjectId || param1.objectId == _SafeStr_4966.targetRoomObjectId)
               {
                  removeUseProductConfirmationView();
               }
            }
         }
         if(param1.category == 10)
         {
            _loc5_ = param1.objectId;
            if(_SafeStr_4966 != null)
            {
               if(_SafeStr_4966.requestObjectId == _loc5_)
               {
                  removeUseProductConfirmationView();
               }
            }
            if(_SafeStr_4888 != null)
            {
               _SafeStr_4888.roomObjectRemoved(_loc5_);
            }
            _loc3_ = [];
            for each(var _loc7_ in _useProductBubbles)
            {
               _loc6_ = _loc7_.requestRoomObjectId;
               if(_loc6_ == _loc5_)
               {
                  _loc3_.push(_loc7_);
               }
            }
            for each(_loc7_ in _loc3_)
            {
               removeView(_loc7_,false);
            }
         }
      }
      
      public function showUseProductMenuForItems(param1:Array) : void
      {
         var _loc3_:_SafeCls_1826 = null;
         removeUseProductViews();
         removeUseProductConfirmationView();
         removeBreedMonsterPlantsConfirmationView();
         for each(var _loc2_ in param1)
         {
            _loc3_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc2_.id);
            showUseProductMenu(_loc3_,_loc2_);
         }
      }
      
      public function showBreedPetMenuForItems(param1:Array) : void
      {
         var _loc3_:_SafeCls_1826 = null;
         removeBreedPetViews();
         removeUseProductConfirmationView();
         removeBreedMonsterPlantsConfirmationView();
         for each(var _loc2_ in param1)
         {
            _loc3_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc2_.id);
            showBreedPetMenu(_loc3_,_loc2_);
         }
      }
      
      private function onEffectsChanged(param1:HabboInventoryEffectsEvent) : void
      {
         if(_SafeStr_4550 is OwnAvatarMenuView)
         {
            (_SafeStr_4550 as OwnAvatarMenuView).updateButtons();
         }
      }
      
      private function getOwnCharacterInfo() : void
      {
         messageListener.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OWN_CHARACTER_INFO",0,0));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         removeAvatarHighlightTimer();
         _buttonsSetup = null;
         _SafeStr_5652 = -1;
         var _loc2_:IEventDispatcher = _roomEvents?.events;
         if(_loc2_ != null)
         {
            _loc2_.removeEventListener("WIRED_USER_CLICK_HANDLED",onUserClickHandledEvent);
         }
         _roomEvents = null;
         for each(var _loc1_ in _avatarNameBubbles)
         {
            _loc1_.dispose();
         }
         _avatarNameBubbles = null;
         for each(var _loc3_ in _useProductBubbles)
         {
            _loc3_.dispose();
         }
         _useProductBubbles = null;
         for each(var _loc5_ in _breedPetBubbles)
         {
            _loc5_.dispose();
         }
         _breedPetBubbles = null;
         if(_SafeStr_4617)
         {
            _SafeStr_4617.removeUpdateReceiver(this);
            _SafeStr_4617 = null;
         }
         if(_SafeStr_5843)
         {
            _SafeStr_5843.dispose();
            _SafeStr_5843 = null;
         }
         if(_SafeStr_5648)
         {
            _SafeStr_5648.dispose();
            _SafeStr_5648 = null;
         }
         if(_cachedOwnAvatarMenu)
         {
            _cachedOwnAvatarMenu.dispose();
            _cachedOwnAvatarMenu = null;
         }
         if(_SafeStr_5587)
         {
            _SafeStr_5587.dispose();
            _SafeStr_5587 = null;
         }
         if(_SafeStr_5550)
         {
            _SafeStr_5550.dispose();
            _SafeStr_5550 = null;
         }
         if(_SafeStr_4550)
         {
            if(!_SafeStr_4550.disposed)
            {
               _SafeStr_4550.dispose();
               _SafeStr_4550 = null;
            }
         }
         if(_SafeStr_4895)
         {
            _SafeStr_4895.dispose();
            _SafeStr_4895 = null;
         }
         if(_SafeStr_4966)
         {
            _SafeStr_4966.dispose();
            _SafeStr_4966 = null;
         }
         removeBreedMonsterPlantsConfirmationView();
         removeConfirmPetBreedingView();
         if(_SafeStr_4888)
         {
            _SafeStr_4888.dispose();
            _SafeStr_4888 = null;
         }
         if(_breedingConfirmationAlert)
         {
            _breedingConfirmationAlert.dispose();
            _breedingConfirmationAlert = null;
         }
         if(_SafeStr_5434)
         {
            for each(var _loc4_ in _SafeStr_5434.getKeys())
            {
               BotSkillConfigurationViewBase(_SafeStr_5434.getValue(_loc4_)).dispose();
            }
            _SafeStr_5434.dispose();
            _SafeStr_5434 = null;
         }
         if(_SafeStr_5950 && _SafeStr_5950.length > 0)
         {
            _SafeStr_5950.dispose();
            _SafeStr_5950 = null;
         }
         handler.roomEngine.events.removeEventListener("REOE_ADDED",onRoomObjectAdded);
         handler.roomEngine.events.removeEventListener("REOE_REMOVED",onRoomObjectRemoved);
         handler.container.inventory.events.removeEventListener("HIEE_EFFECTS_CHANGED",onEffectsChanged);
         _SafeStr_4550 = null;
         _SafeStr_5128 = null;
         super.dispose();
      }
      
      public function close() : void
      {
         removeView(_SafeStr_4550,false);
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(!param1)
         {
            return;
         }
         param1.addEventListener("RWRBFOCME_OPEN",updateEventHandler);
         param1.addEventListener("RWRBSLUE_SKILL_LIST",updateEventHandler);
         param1.addEventListener("RWRBIUE_RENTABLE_BOT",updateEventHandler);
         param1.addEventListener("RWAIE_AVATAR_INFO",updateEventHandler);
         param1.addEventListener("RWUIUE_OWN_USER",updateEventHandler);
         param1.addEventListener("RWUIUE_PEER",updateEventHandler);
         param1.addEventListener("RWROUE_FURNI_ADDED",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_SELECTED",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_DESELECTED",updateEventHandler);
         param1.addEventListener("RWFIUE_FURNI",updateEventHandler);
         param1.addEventListener("RWUIUE_BOT",updateEventHandler);
         param1.addEventListener("RWPIUE_PET_INFO",updateEventHandler);
         param1.addEventListener("rwudue_user_data_updated",updateEventHandler);
         param1.addEventListener("RWROUE_USER_REMOVED",updateEventHandler);
         param1.addEventListener("RWONE_TYPE",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_ROLL_OVER",updateEventHandler);
         param1.addEventListener("RWROUE_OBJECT_ROLL_OUT",updateEventHandler);
         param1.addEventListener("RWPIUE_PET_STATUS_UPDATE",updateEventHandler);
         param1.addEventListener("RWPLUE_PET_LEVEL_UPDATE",updateEventHandler);
         param1.addEventListener("RWPBRE_PET_BREEDING_RESULT",updateEventHandler);
         param1.addEventListener("RWPPBE_PET_BREEDING_",updateEventHandler);
         param1.addEventListener("RWIUM_INVENTORY_UPDATED",updateEventHandler);
         param1.addEventListener("RWPPBE_CONFIRM_PET_BREEDING_",updateEventHandler);
         param1.addEventListener("RWPPBE_CONFIRM_PET_BREEDING_RESULT",updateEventHandler);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWRBFOCME_OPEN",updateEventHandler);
         param1.removeEventListener("RWRBSLUE_SKILL_LIST",updateEventHandler);
         param1.removeEventListener("RWRBIUE_RENTABLE_BOT",updateEventHandler);
         param1.removeEventListener("RWAIE_AVATAR_INFO",updateEventHandler);
         param1.removeEventListener("RWUIUE_OWN_USER",updateEventHandler);
         param1.removeEventListener("RWUIUE_PEER",updateEventHandler);
         param1.removeEventListener("RWROUE_FURNI_ADDED",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_SELECTED",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_DESELECTED",updateEventHandler);
         param1.removeEventListener("RWFIUE_FURNI",updateEventHandler);
         param1.removeEventListener("RWUIUE_BOT",updateEventHandler);
         param1.removeEventListener("RWPIUE_PET_INFO",updateEventHandler);
         param1.removeEventListener("rwudue_user_data_updated",updateEventHandler);
         param1.removeEventListener("RWROUE_USER_REMOVED",updateEventHandler);
         param1.removeEventListener("RWONE_TYPE",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_ROLL_OUT",updateEventHandler);
         param1.removeEventListener("RWROUE_OBJECT_ROLL_OUT",updateEventHandler);
         param1.removeEventListener("RWPIUE_PET_STATUS_UPDATE",updateEventHandler);
         param1.removeEventListener("RWPLUE_PET_LEVEL_UPDATE",updateEventHandler);
         param1.removeEventListener("RWPBRE_PET_BREEDING_RESULT",updateEventHandler);
         param1.removeEventListener("RWPPBE_PET_BREEDING_",updateEventHandler);
         param1.removeEventListener("RWIUM_INVENTORY_UPDATED",updateEventHandler);
         param1.removeEventListener("RWPPBE_CONFIRM_PET_BREEDING_",updateEventHandler);
         param1.removeEventListener("RWPPBE_CONFIRM_PET_BREEDING_RESULT",updateEventHandler);
      }
      
      private function updateEventHandler(param1:RoomWidgetUpdateEvent) : void
      {
         var _loc12_:RoomWidgetAvatarInfoEvent = null;
         var _loc8_:RoomWidgetPetStatusUpdateEvent = null;
         var _loc3_:_SafeCls_1826 = null;
         var _loc22_:RoomWidgetPetLevelUpdateEvent = null;
         var _loc27_:_SafeCls_1826 = null;
         var _loc2_:RoomWidgetPetBreedingResultEvent = null;
         var _loc4_:BreedPetsResultData = null;
         var _loc14_:BreedPetsResultData = null;
         var _loc20_:RoomWidgetPetBreedingEvent = null;
         var _loc7_:int = 0;
         var _loc25_:int = 0;
         var _loc16_:RoomWidgetConfirmPetBreedingEvent = null;
         var _loc15_:RoomWidgetConfirmPetBreedingResultEvent = null;
         var _loc9_:RoomWidgetUserInfoUpdateEvent = null;
         var _loc11_:_SafeCls_2798 = null;
         var _loc13_:RoomWidgetRentableBotInfoUpdateEvent = null;
         var _loc5_:IRoomSession = null;
         var _loc26_:_SafeCls_1826 = null;
         var _loc23_:RoomWidgetRentableBotSkillListUpdateEvent = null;
         var _loc18_:RoomWidgetRentableBotForceOpenContextMenuEvent = null;
         var _loc21_:int = 0;
         var _loc17_:_SafeCls_1826 = null;
         var _loc6_:RoomWidgetUserInfoUpdateEvent = null;
         var _loc24_:RoomWidgetPetInfoUpdateEvent = null;
         var _loc19_:RoomWidgetRoomObjectUpdateEvent = null;
         switch(param1.type)
         {
            case "RWAIE_AVATAR_INFO":
               _loc12_ = param1 as RoomWidgetAvatarInfoEvent;
               _SafeStr_6130 = !_SafeStr_4755 && handler.container.roomSession != null && _loc12_.roomIndex == handler.container.roomSession.ownUserRoomId;
               if(_loc12_.allowNameChange)
               {
                  useMinimizedOwnAvatarMenu = true;
                  selectOwnAvatar();
               }
               else
               {
                  updateUserView(_loc12_.userId,_loc12_.userName,_loc12_.userType,_loc12_.roomIndex,_loc12_.allowNameChange,null);
               }
               _SafeStr_4755 = true;
               break;
            case "RWONE_TYPE":
               if(RoomWidgetRoomObjectNameEvent(param1).category == 100)
               {
                  updateUserView(RoomWidgetRoomObjectNameEvent(param1).userId,RoomWidgetRoomObjectNameEvent(param1).userName,RoomWidgetRoomObjectNameEvent(param1).userType,RoomWidgetRoomObjectNameEvent(param1).roomIndex,false,null);
               }
               break;
            case "RWROUE_FURNI_ADDED":
               if(RoomWidgetRoomObjectUpdateEvent(param1).category == 10)
               {
                  if(_SafeStr_4888 != null)
                  {
                     _SafeStr_4888.roomObjectAdded(RoomWidgetRoomObjectUpdateEvent(param1).id);
                  }
               }
               break;
            case "RWROUE_OBJECT_SELECTED":
               if(RoomWidgetRoomObjectUpdateEvent(param1).category == 100)
               {
                  _handlePetInfo = true;
               }
               removeBreedPetViews();
               break;
            case "RWROUE_OBJECT_DESELECTED":
               if(_SafeStr_4550 && !(_SafeStr_4550 is NewUserHelpView))
               {
                  removeView(_SafeStr_4550,false);
               }
               removeUseProductViews();
               removeBreedPetViews();
               break;
            case "RWFIUE_FURNI":
               if(_SafeStr_4550)
               {
                  removeView(_SafeStr_4550,false);
               }
               removeUseProductViews();
               removeBreedPetViews();
               break;
            case "RWROUE_OBJECT_ROLL_OVER":
               if(_SafeStr_6130)
               {
                  return;
               }
               if(!(_SafeStr_4550 is AvatarMenuView || _SafeStr_4550 is OwnAvatarMenuView || _SafeStr_4550 is OwnPetMenuView || _SafeStr_4550 is NewUserHelpView || _SafeStr_4550 is RentableBotMenuView))
               {
                  _SafeStr_7543 = RoomWidgetRoomObjectUpdateEvent(param1).id;
                  messageListener.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_NAME",RoomWidgetRoomObjectUpdateEvent(param1).id,RoomWidgetRoomObjectUpdateEvent(param1).category));
               }
               break;
            case "RWROUE_OBJECT_ROLL_OUT":
               if(_SafeStr_6130)
               {
                  return;
               }
               if(!(_SafeStr_4550 is AvatarMenuView || _SafeStr_4550 is OwnAvatarMenuView || _SafeStr_4550 is OwnPetMenuView || _SafeStr_4550 is NewUserHelpView || _SafeStr_4550 is RentableBotMenuView))
               {
                  if(RoomWidgetRoomObjectUpdateEvent(param1).id == _SafeStr_7543)
                  {
                     if(_SafeStr_4550 && !_SafeStr_4550.allowNameChange)
                     {
                        removeView(_SafeStr_4550,false);
                        _SafeStr_7543 = -1;
                     }
                  }
               }
               break;
            case "RWPIUE_PET_STATUS_UPDATE":
               _loc8_ = param1 as RoomWidgetPetStatusUpdateEvent;
               if(_SafeStr_4550 && _SafeStr_4550 is OwnPetMenuView)
               {
                  if(_loc8_ != null && _SafeStr_5133 != null)
                  {
                     _loc3_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc8_.petId);
                     if(_loc3_ != null && _loc3_.webID == _SafeStr_5133.id)
                     {
                        removeView(_SafeStr_4550,true);
                     }
                  }
               }
               if(_loc8_ != null)
               {
                  removeBreedPetViewsWithId(_loc8_.petId);
               }
               break;
            case "RWPLUE_PET_LEVEL_UPDATE":
               _loc22_ = param1 as RoomWidgetPetLevelUpdateEvent;
               if(_SafeStr_4550 && _SafeStr_4550 is OwnPetMenuView)
               {
                  if(_loc22_ != null && _SafeStr_5133 != null)
                  {
                     _loc27_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc22_.petId);
                     if(_loc27_ != null && _loc27_.webID == _SafeStr_5133.id)
                     {
                        removeView(_SafeStr_4550,true);
                     }
                  }
               }
               if(_loc22_ != null)
               {
                  removeBreedPetViewsWithId(_loc22_.petId);
               }
               break;
            case "RWPBRE_PET_BREEDING_RESULT":
               _loc2_ = param1 as RoomWidgetPetBreedingResultEvent;
               _loc4_ = new BreedPetsResultData();
               _loc4_.stuffId = _loc2_.resultData.stuffId;
               _loc4_.classId = _loc2_.resultData.classId;
               _loc4_.productCode = _loc2_.resultData.productCode;
               _loc4_.userId = _loc2_.resultData.userId;
               _loc4_.userName = _loc2_.resultData.userName;
               _loc4_.rarityLevel = _loc2_.resultData.rarityLevel;
               _loc4_.hasMutation = _loc2_.resultData.hasMutation;
               _loc14_ = new BreedPetsResultData();
               _loc14_.stuffId = _loc2_.resultData2.stuffId;
               _loc14_.classId = _loc2_.resultData2.classId;
               _loc14_.productCode = _loc2_.resultData2.productCode;
               _loc14_.userId = _loc2_.resultData2.userId;
               _loc14_.userName = _loc2_.resultData2.userName;
               _loc14_.rarityLevel = _loc2_.resultData2.rarityLevel;
               _loc14_.hasMutation = _loc2_.resultData2.hasMutation;
               showBreedPetsResultView(_loc4_,_loc14_);
               break;
            case "RWPPBE_PET_BREEDING_":
               _loc20_ = param1 as RoomWidgetPetBreedingEvent;
               _loc7_ = findPetRoomObjectIdByWebId(_loc20_.ownPetId);
               _loc25_ = findPetRoomObjectIdByWebId(_loc20_.otherPetId);
               switch(_loc20_.state)
               {
                  case 0:
                     showBreedMonsterPlantsConfirmationView(_loc7_,_loc25_,false);
                     break;
                  case 1:
                     cancelBreedingPets(_loc7_,_loc25_);
                     break;
                  case 2:
                     acceptBreedingPets(_loc7_,_loc25_);
                     break;
                  case 3:
                     showBreedMonsterPlantsConfirmationView(_loc7_,_loc25_,true);
               }
               break;
            case "RWIUM_INVENTORY_UPDATED":
               if(_SafeStr_4888 != null)
               {
                  _SafeStr_4888.updatePlacingButtons();
               }
               break;
            case "RWPPBE_CONFIRM_PET_BREEDING_":
               _loc16_ = param1 as RoomWidgetConfirmPetBreedingEvent;
               showConfirmPetBreedingView(_loc16_.pet1,_loc16_.pet2,_loc16_.nestId,_loc16_.rarityCategories,_loc16_.resultPetTypeId);
               break;
            case "RWPPBE_CONFIRM_PET_BREEDING_RESULT":
               switch((_loc15_ = param1 as RoomWidgetConfirmPetBreedingResultEvent).result)
               {
                  case 0:
                     removeConfirmPetBreedingView();
                     break;
                  case 1:
                     windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.nonest.head}","${breedpets.confirmation.alert.nonest.desc}");
                     removeConfirmPetBreedingView();
                     break;
                  case 2:
                     windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.petsmissing.head}","${breedpets.confirmation.alert.petsmissing.desc}");
                     removeConfirmPetBreedingView();
                     break;
                  case 3:
                     windowManager.simpleAlert("${breedpets.confirmation.alert.title}","${breedpets.confirmation.alert.name.invalid.head}","${breedpets.confirmation.alert.name.invalid.desc}");
                     if(_SafeStr_5284)
                     {
                        _SafeStr_5284.enable();
                     }
               }
               break;
            case "RWUIUE_OWN_USER":
            case "RWUIUE_PEER":
               _loc9_ = param1 as RoomWidgetUserInfoUpdateEvent;
               _SafeStr_7849.populate(_loc9_);
               _loc11_ = _loc9_.isSpectatorMode ? null : _SafeStr_7849;
               updateUserView(_loc9_.webID,_loc9_.name,_loc9_.userType,_loc9_.userRoomId,_SafeStr_7849.allowNameChange,_loc11_);
               break;
            case "RWRBIUE_RENTABLE_BOT":
               _loc13_ = param1 as RoomWidgetRentableBotInfoUpdateEvent;
               if(!_SafeStr_4824)
               {
                  _SafeStr_4824 = new _SafeCls_2578();
               }
               _SafeStr_4824.populate(_loc13_);
               _loc5_ = handler.container.roomSessionManager.getSession(_loc21_);
               if(!_loc5_)
               {
                  return;
               }
               _loc26_ = _loc5_.userDataManager.getRentableBotUserData(_loc13_.webID);
               if(!_loc26_)
               {
                  return;
               }
               _SafeStr_5950[_loc13_.webID.toString()] = _loc26_.botSkillData;
               if(_SafeStr_4824 && _loc26_.botSkillData)
               {
                  _SafeStr_4824.cloneAndSetSkillsWithCommands(_loc26_.botSkillData);
               }
               updateRentableBotView(_loc13_.webID,_loc13_.name,_loc13_.userRoomId,_SafeStr_4824);
               break;
            case "RWRBSLUE_SKILL_LIST":
               _loc23_ = param1 as RoomWidgetRentableBotSkillListUpdateEvent;
               _SafeStr_5950[_loc23_.botId.toString()] = _loc23_.botSkillsWithCommands;
               if(_SafeStr_4824)
               {
                  _SafeStr_4824.cloneAndSetSkillsWithCommands(_loc23_.botSkillsWithCommands);
                  updateRentableBotView(_SafeStr_4824.id,_SafeStr_4824.name,_SafeStr_4824.roomIndex,_SafeStr_4824,true);
               }
               break;
            case "RWRBFOCME_OPEN":
               _loc18_ = param1 as RoomWidgetRentableBotForceOpenContextMenuEvent;
               if(_SafeStr_4824)
               {
                  updateRentableBotView(_SafeStr_4824.id,_SafeStr_4824.name,_SafeStr_4824.roomIndex,_SafeStr_4824,false,true);
                  break;
               }
               _loc21_ = handler.container.roomEngine.activeRoomId;
               _loc17_ = handler.container.roomSessionManager.getSession(_loc21_).userDataManager.getUserDataByType(_loc18_.botId,4);
               messageListener.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_INFO",_loc17_.roomObjectId,100));
               handler.container.roomEngine.selectAvatar(_loc21_,_loc17_.roomObjectId);
               break;
            case "RWUIUE_BOT":
               _loc6_ = param1 as RoomWidgetUserInfoUpdateEvent;
               updateUserView(_loc6_.webID,_loc6_.name,_loc6_.userType,_loc6_.userRoomId,false,null);
               break;
            case "RWPIUE_PET_INFO":
               if(_handlePetInfo)
               {
                  _loc24_ = param1 as RoomWidgetPetInfoUpdateEvent;
                  _SafeStr_5133.populate(_loc24_);
                  updatePetView(_loc24_.id,_loc24_.name,_loc24_.roomIndex,_SafeStr_5133);
               }
               break;
            case "rwudue_user_data_updated":
               if(!_SafeStr_4755)
               {
                  getOwnCharacterInfo();
               }
               break;
            case "RWROUE_USER_REMOVED":
               _loc19_ = param1 as RoomWidgetRoomObjectUpdateEvent;
               if(_SafeStr_4550 && _SafeStr_4550.roomIndex == _loc19_.id)
               {
                  removeView(_SafeStr_4550,false);
               }
               for each(var _loc10_ in _avatarNameBubbles)
               {
                  if(_loc10_.objectId == _loc19_.id)
                  {
                     removeView(_loc10_,false);
                     break;
                  }
               }
               removeBreedPetViewsWithId(_loc19_.id);
         }
         checkUpdateNeed();
      }
      
      private function findPetRoomObjectIdByWebId(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc2_:IRoomObject = null;
         var _loc6_:_SafeCls_1826 = null;
         var _loc5_:int = handler.container.roomSession.roomId;
         var _loc3_:int = handler.container.roomEngine.getRoomObjectCount(_loc5_,100);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = handler.container.roomEngine.getRoomObjectWithIndex(_loc5_,_loc4_,100);
            _loc6_ = handler.container.roomSession.userDataManager.getUserDataByIndex(_loc2_.getId());
            if(!(_loc6_ == null || _loc6_.type != 2))
            {
               if(_loc6_.webID == param1)
               {
                  return _loc2_.getId();
               }
            }
            _loc4_++;
         }
         return -1;
      }
      
      private function removeBreedPetViewsWithId(param1:int) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in _breedPetBubbles)
         {
            if(_loc2_.objectId == param1 || _loc2_.requestRoomObjectId == param1)
            {
               if(_loc3_.indexOf(_loc2_) == -1)
               {
                  _loc3_.push(_loc2_);
               }
            }
         }
         for each(var _loc4_ in _loc3_)
         {
            removeView(_loc4_,false);
         }
      }
      
      public function selectOwnAvatar() : void
      {
         var _loc2_:RoomWidgetRoomObjectMessage = null;
         if(!handler || !handler.container || !handler.roomSession)
         {
            return;
         }
         var _loc3_:int = handler.container.sessionDataManager.userId;
         var _loc1_:_SafeCls_1826 = handler.roomSession.userDataManager.getUserData(_loc3_);
         if(!_loc1_)
         {
            return;
         }
         _loc2_ = new RoomWidgetRoomObjectMessage("RWROM_SELECT_OBJECT",_loc1_.roomObjectId,100);
         handler.container.processWidgetMessage(_loc2_);
      }
      
      public function get ownAvatarPosture() : String
      {
         var _loc2_:IRoomObjectModel = null;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc2_ = _loc1_.getModel();
            if(_loc2_ != null)
            {
               return _loc2_.getString("figure_posture");
            }
         }
         return "std";
      }
      
      public function get canStandUp() : Boolean
      {
         var _loc2_:IRoomObjectModel = null;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc2_ = _loc1_.getModel();
            if(_loc2_ != null)
            {
               return _loc2_.getNumber("figure_can_stand_up") > 0;
            }
         }
         return false;
      }
      
      public function get isSwimming() : Boolean
      {
         var _loc3_:IRoomObjectModel = null;
         var _loc2_:Number = NaN;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.getModel();
            if(_loc3_ != null)
            {
               _loc2_ = _loc3_.getNumber("figure_effect");
               return _loc2_ == 29 || _loc2_ == 30 || _loc2_ == 185;
            }
         }
         return false;
      }
      
      private function updateRentableBotView(param1:int, param2:String, param3:int, param4:_SafeCls_2578, param5:Boolean = false, param6:Boolean = false) : void
      {
         var showBotContextMenu:Boolean;
         var doNotOpen:Boolean;
         var botId:int = param1;
         var name:String = param2;
         var roomIndex:int = param3;
         var data:_SafeCls_2578 = param4;
         var keepClosed:Boolean = param5;
         var forceOpen:Boolean = param6;
         if(!data)
         {
            return;
         }
         showBotContextMenu = _SafeStr_5128.getBoolean("menu.bot.enabled");
         doNotOpen = keepClosed && !_SafeStr_4550;
         if(forceOpen)
         {
            doNotOpen = false;
         }
         if(showBotContextMenu && _SafeStr_4550 && !(_SafeStr_4550 is AvatarMenuView || _SafeStr_4550 is OwnAvatarMenuView || _SafeStr_4550 is PetMenuView || _SafeStr_4550 is OwnPetMenuView || _SafeStr_4550 is RentableBotMenuView))
         {
            removeView(_SafeStr_4550,false);
         }
         removeUseProductViews();
         if(forceOpen || _SafeStr_4550 != null && _SafeStr_4550.userId == botId && !keepClosed || _SafeStr_4550 == null || _SafeStr_4550.userId != botId || _SafeStr_4550.userName != name || _SafeStr_4550.roomIndex != roomIndex || _SafeStr_4550.userType != 4)
         {
            if(_SafeStr_4550)
            {
               removeView(_SafeStr_4550,false);
            }
            if(!isGameMode())
            {
               if(!_SafeStr_5587)
               {
                  _SafeStr_5587 = new RentableBotMenuView(this);
               }
               if(!doNotOpen)
               {
                  _SafeStr_5652 = roomIndex;
                  _buttonsSetup = function():void
                  {
                     _SafeStr_4550 = _SafeStr_5587;
                     RentableBotMenuView.setup(_SafeStr_5587 as RentableBotMenuView,botId,name,roomIndex,4,data);
                  };
                  maybeSetupMenuView(roomIndex);
               }
            }
         }
         else if(_SafeStr_4550 is RentableBotMenuView)
         {
            if(_SafeStr_4550.userName == name)
            {
               removeView(_SafeStr_4550,false);
            }
         }
      }
      
      private function updatePetView(param1:int, param2:String, param3:int, param4:PetInfoData) : void
      {
         var petId:int = param1;
         var userName:String = param2;
         var roomIndex:int = param3;
         var petData:PetInfoData = param4;
         if(!petData)
         {
            return;
         }
         if(_SafeStr_4550 && !(_SafeStr_4550 is AvatarMenuView || _SafeStr_4550 is OwnAvatarMenuView || _SafeStr_4550 is PetMenuView || _SafeStr_4550 is OwnPetMenuView || _SafeStr_4550 is RentableBotMenuView))
         {
            removeView(_SafeStr_4550,false);
         }
         removeUseProductViews();
         if(_SafeStr_4550 == null || _SafeStr_4550.userId != petId || _SafeStr_4550.userName != userName || _SafeStr_4550.roomIndex != roomIndex || _SafeStr_4550.userType != 2)
         {
            if(_SafeStr_4550)
            {
               removeView(_SafeStr_4550,false);
            }
            if(!isGameMode())
            {
               _SafeStr_5652 = roomIndex;
               if(petData.isOwnPet)
               {
                  if(!_SafeStr_6484)
                  {
                     _SafeStr_6484 = new OwnPetMenuView(this,_catalog);
                  }
                  _buttonsSetup = function():void
                  {
                     _SafeStr_4550 = _SafeStr_6484;
                     OwnPetMenuView.setup(_SafeStr_6484 as OwnPetMenuView,petId,userName,roomIndex,2,petData);
                  };
               }
               else
               {
                  if(!_SafeStr_5550)
                  {
                     _SafeStr_5550 = new PetMenuView(this);
                  }
                  _buttonsSetup = function():void
                  {
                     _SafeStr_4550 = _SafeStr_5550;
                     PetMenuView.setup(_SafeStr_5550 as PetMenuView,petId,userName,roomIndex,2,petData);
                  };
               }
               maybeSetupMenuView(roomIndex);
            }
         }
         else if(_SafeStr_4550 is AvatarMenuView || _SafeStr_4550 is OwnAvatarMenuView)
         {
            if(_SafeStr_4550.userName == userName)
            {
               removeView(_SafeStr_4550,false);
            }
         }
      }
      
      private function maybeSetupMenuView(param1:int) : void
      {
         if(_roomEvents.hasClickUserWired())
         {
            return;
         }
         setupMenuView(param1);
      }
      
      private function onUserClickHandledEvent(param1:WiredUserClickHandledEvent) : void
      {
         if(disposed || !param1.openMenu || _buttonsSetup == null)
         {
            return;
         }
         setupMenuView(param1.index);
         checkUpdateNeed();
      }
      
      private function setupMenuView(param1:int) : void
      {
         if(_SafeStr_5652 == param1 && _buttonsSetup != null)
         {
            _buttonsSetup();
            _SafeStr_5652 = -1;
            _buttonsSetup = null;
         }
      }
      
      private function isGameMode() : Boolean
      {
         return handler != null && handler.roomEngine != null && handler.roomEngine.getActiveRoomIsPlayingGame();
      }
      
      private function updateUserView(param1:int, param2:String, param3:int, param4:int, param5:Boolean, param6:_SafeCls_2798) : void
      {
         var friendNameView:UserNameView;
         var blocked:Boolean;
         var userId:int = param1;
         var userName:String = param2;
         var userType:int = param3;
         var roomIndex:int = param4;
         var allowNameChange:Boolean = param5;
         var data:_SafeCls_2798 = param6;
         var showAvatarContextMenu:Boolean = data != null;
         if(showAvatarContextMenu && _SafeStr_4550 && !(_SafeStr_4550 is AvatarMenuView || _SafeStr_4550 is OwnAvatarMenuView || _SafeStr_4550 is PetMenuView || _SafeStr_4550 is OwnPetMenuView || _SafeStr_4550 is RentableBotMenuView))
         {
            removeView(_SafeStr_4550,false);
         }
         removeUseProductViews();
         if(_SafeStr_4550 == null || _SafeStr_4550.userId != userId || _SafeStr_4550.userName != userName || _SafeStr_4550.roomIndex != roomIndex || _SafeStr_4550.userType != 1 || allowNameChange)
         {
            if(_SafeStr_4550)
            {
               removeView(_SafeStr_4550,false);
            }
            if(!isGameMode())
            {
               if(showAvatarContextMenu)
               {
                  _SafeStr_5652 = roomIndex;
                  _buttonsSetup = null;
                  if(data.isOwnUser)
                  {
                     if(isUserDecorating)
                     {
                        return;
                     }
                     if(RoomEnterEffect.isRunning())
                     {
                        if(!_SafeStr_6774)
                        {
                           _SafeStr_6774 = new NewUserHelpView(this);
                        }
                        _buttonsSetup = function():void
                        {
                           _SafeStr_4550 = _SafeStr_6774;
                           NewUserHelpView.setup(_SafeStr_6774 as NewUserHelpView,userId,userName,roomIndex,1);
                        };
                     }
                     else
                     {
                        if(!_cachedOwnAvatarMenu)
                        {
                           _cachedOwnAvatarMenu = new OwnAvatarMenuView(this);
                        }
                        _buttonsSetup = function():void
                        {
                           _SafeStr_4550 = _cachedOwnAvatarMenu;
                           OwnAvatarMenuView.setup(_cachedOwnAvatarMenu as OwnAvatarMenuView,userId,userName,roomIndex,1,data);
                        };
                     }
                  }
                  else
                  {
                     if(!_SafeStr_5648)
                     {
                        _SafeStr_5648 = new AvatarMenuView(this);
                     }
                     _buttonsSetup = function():void
                     {
                        _SafeStr_4550 = _SafeStr_5648;
                        AvatarMenuView.setup(_SafeStr_5648 as AvatarMenuView,userId,userName,roomIndex,userType,data);
                     };
                     for each(friendNameView in _avatarNameBubbles)
                     {
                        if(friendNameView.userId == userId)
                        {
                           removeView(friendNameView,false);
                           break;
                        }
                     }
                  }
                  maybeSetupMenuView(roomIndex);
               }
               else if(!handler.roomEngine.isDecorateMode)
               {
                  if(!_SafeStr_5843)
                  {
                     _SafeStr_5843 = new AvatarContextInfoButtonView(this);
                  }
                  _SafeStr_4550 = _SafeStr_5843;
                  blocked = handler.container.sessionDataManager.isBlocked(userId);
                  if(handler.container.sessionDataManager.userId == userId)
                  {
                     AvatarContextInfoButtonView.setup(_SafeStr_4550,userId,userName,roomIndex,userType,allowNameChange,false,blocked);
                     if(_SafeStr_6130)
                     {
                        _catalog.windowManager.registerHintWindow("avatar",_SafeStr_4550.window);
                        _catalog.windowManager.showHint("avatar");
                        if(!handler.container.sessionDataManager.isNoob)
                        {
                           setAvatarHightlightTimer();
                        }
                     }
                  }
                  else
                  {
                     AvatarContextInfoButtonView.setup(_SafeStr_4550,userId,userName,roomIndex,userType,allowNameChange,true,blocked);
                  }
               }
            }
         }
         else if(_SafeStr_4550 is AvatarMenuView || _SafeStr_4550 is OwnAvatarMenuView)
         {
            if(_SafeStr_4550.userName == userName)
            {
               removeView(_SafeStr_4550,false);
            }
         }
      }
      
      public function removeView(param1:ContextInfoView, param2:Boolean) : void
      {
         _SafeStr_6130 = false;
         removeAvatarHighlightTimer();
         if(param1)
         {
            if(_SafeStr_10401)
            {
               param1.hide(param2);
            }
            else
            {
               param1.dispose();
               _SafeStr_5843 = null;
               _SafeStr_5648 = null;
               _cachedOwnAvatarMenu = null;
               _SafeStr_6484 = null;
               _SafeStr_5587 = null;
               _SafeStr_5550 = null;
               _SafeStr_6774 = null;
            }
            if(param1 == _SafeStr_4550)
            {
               _SafeStr_4550 = null;
            }
            if(param1 is UserNameView)
            {
               _avatarNameBubbles.remove((param1 as UserNameView).userName);
               param1.dispose();
               checkUpdateNeed();
            }
            if(param1 is UseProductView)
            {
               _useProductBubbles.remove((param1 as UseProductView).userId);
               param1.dispose();
               checkUpdateNeed();
            }
            if(param1 is BreedPetView)
            {
               _breedPetBubbles.remove((param1 as BreedPetView).userId);
               param1.dispose();
               checkUpdateNeed();
            }
         }
      }
      
      public function removeUseProductViews() : void
      {
         for each(var _loc1_ in _useProductBubbles)
         {
            _loc1_.dispose();
         }
         _useProductBubbles.reset();
         checkUpdateNeed();
      }
      
      public function removeBreedPetViews() : void
      {
         for each(var _loc1_ in _breedPetBubbles)
         {
            _loc1_.dispose();
         }
         _breedPetBubbles.reset();
         checkUpdateNeed();
      }
      
      public function showUserName(param1:_SafeCls_1826, param2:int) : void
      {
         var _loc3_:UserNameView = null;
         if(_avatarNameBubbles[param1.name] == null)
         {
            _loc3_ = new UserNameView(this);
            UserNameView.setup(_loc3_,param1.webID,param1.name,-1,1,param2,4288528218,8000,param1.isBlocked);
            _avatarNameBubbles[param1.name] = _loc3_;
            checkUpdateNeed();
         }
      }
      
      public function showGamePlayerName(param1:int, param2:String, param3:uint, param4:int) : void
      {
         var _loc5_:UserNameView = null;
         if(_avatarNameBubbles[param2] == null)
         {
            _loc5_ = new UserNameView(this,true);
            UserNameView.setup(_loc5_,param1,param2,param1,1,param1,param3,param4);
            _avatarNameBubbles[param2] = _loc5_;
            checkUpdateNeed();
         }
      }
      
      private function showUseProductMenu(param1:_SafeCls_1826, param2:UseProductItem) : void
      {
         var _loc3_:UseProductView = null;
         if(_useProductBubbles[param1.webID.toString()] == null)
         {
            _loc3_ = new UseProductView(this);
            UseProductView.setup(_loc3_,param1.webID,param1.name,-1,2,param2);
            _useProductBubbles[param1.webID.toString()] = _loc3_;
            checkUpdateNeed();
         }
      }
      
      private function showBreedPetMenu(param1:_SafeCls_1826, param2:UseProductItem) : void
      {
         var _loc3_:BreedPetView = null;
         if(_breedPetBubbles[param1.webID.toString()] == null)
         {
            _loc3_ = new BreedPetView(this);
            BreedPetView.setup(_loc3_,param1.webID,param1.name,-1,2,param2,param1.canBreed);
            _breedPetBubbles[param1.webID.toString()] = _loc3_;
            checkUpdateNeed();
         }
      }
      
      private function setAvatarHightlightTimer() : void
      {
         _SafeStr_6159 = new Timer(5000);
         _SafeStr_6159.addEventListener("timer",onAvatarHighlightTimerEvent);
         _SafeStr_6159.start();
      }
      
      private function removeAvatarHighlightTimer() : void
      {
         _SafeStr_6130 = false;
         _catalog.windowManager.unregisterHintWindow("avatar");
         if(!_SafeStr_6159)
         {
            return;
         }
         _SafeStr_6159.stop();
         _SafeStr_6159 = null;
      }
      
      private function onAvatarHighlightTimerEvent(param1:TimerEvent) : void
      {
         removeAvatarHighlightTimer();
      }
      
      public function checkUpdateNeed() : void
      {
         if(!_SafeStr_4617)
         {
            return;
         }
         if(_SafeStr_4550 || _avatarNameBubbles.length > 0 || _useProductBubbles.length > 0 || _breedPetBubbles.length > 0 || _SafeStr_4895 && _SafeStr_4895.isVisible)
         {
            _SafeStr_4617.registerUpdateReceiver(this,10);
         }
         else
         {
            _SafeStr_4617.removeUpdateReceiver(this);
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:RoomWidgetUserLocationUpdateEvent = null;
         if(_SafeStr_4550)
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_SafeStr_4550.userId,_SafeStr_4550.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(!_loc3_)
            {
               return;
            }
            _SafeStr_4550.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
         }
         if(_SafeStr_4895 && _SafeStr_4895.isVisible())
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_SafeStr_4895.userId,_SafeStr_4895.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(!_loc3_)
            {
               return;
            }
            _SafeStr_4895.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
         }
         for each(var _loc2_ in _avatarNameBubbles)
         {
            if(_loc2_.isGameRoomMode)
            {
               _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_GAME_OBJECT_LOCATION",_loc2_.userId,_loc2_.userType)) as RoomWidgetUserLocationUpdateEvent;
            }
            else
            {
               _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc2_.userId,_loc2_.userType)) as RoomWidgetUserLocationUpdateEvent;
            }
            if(_loc3_)
            {
               _loc2_.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
            }
         }
         for each(var _loc4_ in _useProductBubbles)
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc4_.userId,_loc4_.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(_loc3_)
            {
               _loc4_.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
            }
         }
         for each(var _loc5_ in _breedPetBubbles)
         {
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc5_.userId,_loc5_.userType)) as RoomWidgetUserLocationUpdateEvent;
            if(_loc3_)
            {
               _loc5_.update(_loc3_.rectangle,_loc3_.screenLocation,param1);
            }
         }
      }
      
      public function openAvatarEditor() : void
      {
         handler.container.avatarEditor.openEditor(0,null,null,true);
         handler.container.avatarEditor.loadOwnAvatarInEditor(0);
      }
      
      public function get hasClub() : Boolean
      {
         return handler.container.sessionDataManager.hasClub;
      }
      
      public function get hasVip() : Boolean
      {
         return handler.container.sessionDataManager.hasVip;
      }
      
      public function get hasEffectOn() : Boolean
      {
         var _loc1_:Array = handler.container.inventory.getActivatedAvatarEffects();
         for each(var _loc2_ in _loc1_)
         {
            if(_loc2_.isInUse)
            {
               return true;
            }
         }
         return false;
      }
      
      public function set isDancing(param1:Boolean) : void
      {
         _SafeStr_7727 = param1;
      }
      
      public function get isDancing() : Boolean
      {
         return _SafeStr_7727;
      }
      
      public function get hasFreeSaddle() : Boolean
      {
         if(_SafeStr_5133 != null)
         {
            return _SafeStr_5133.hasFreeSaddle;
         }
         return false;
      }
      
      public function get isRiding() : Boolean
      {
         if(_SafeStr_5133 != null)
         {
            return _SafeStr_5133.isRiding;
         }
         return false;
      }
      
      public function get isCurrentUserRiding() : Boolean
      {
         var _loc3_:IRoomObjectModel = null;
         var _loc2_:Number = NaN;
         var _loc1_:IRoomObject = findCurrentUserRoomObject();
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.getModel();
            if(_loc3_ != null)
            {
               _loc2_ = _loc3_.getNumber("figure_effect");
               if(_loc2_ == 77)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function openTrainingView() : void
      {
         handler.container.events.dispatchEvent(new RoomWidgetUpdateEvent("RWPCUE_OPEN_PET_TRAINING"));
      }
      
      public function closeTrainingView() : void
      {
         handler.container.events.dispatchEvent(new RoomWidgetUpdateEvent("RWPCUE_CLOSE_PET_TRAINING"));
      }
      
      public function get useMinimizedOwnAvatarMenu() : Boolean
      {
         return handler.container.config.getBoolean("use_minimized_own_avatar_menu");
      }
      
      public function set useMinimizedOwnAvatarMenu(param1:Boolean) : void
      {
         handler.container.config.setProperty("use_minimized_own_avatar_menu",param1 ? "1" : "0");
      }
      
      public function sendSignRequest(param1:int) : void
      {
         handler.container.roomSession.sendSignMessage(param1);
      }
      
      public function showUseProductConfirmation(param1:int, param2:int, param3:int) : void
      {
         if(!_SafeStr_4966)
         {
            _SafeStr_4966 = new UseProductConfirmationView(this);
         }
         _SafeStr_4966.open(param1,param2,param3);
      }
      
      private function removeUseProductConfirmationView() : void
      {
         if(_SafeStr_4966)
         {
            _SafeStr_4966.dispose();
            _SafeStr_4966 = null;
         }
      }
      
      public function showBreedingPetsWaitingConfirmationAlert(param1:int, param2:int) : void
      {
         removeBreedingPetsWaitingConfirmationAlert();
         _breedingConfirmationAlert = windowManager.confirm("${breedpets.confirmation.notification.title}","${breedpets.confirmation.notification.text}",0,onWaitingConfirmationAlert);
         _SafeStr_7960 = param1;
         _SafeStr_6730 = param2;
      }
      
      public function onWaitingConfirmationAlert(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param2.type == "WE_OK")
         {
         }
         if(param2.type == "WE_CANCEL")
         {
            if(_SafeStr_6730 != -1 && _SafeStr_6730 != -1)
            {
               cancelBreedPets(_SafeStr_7960,_SafeStr_6730);
            }
         }
         removeBreedingPetsWaitingConfirmationAlert();
      }
      
      private function removeBreedingPetsWaitingConfirmationAlert() : void
      {
         if(_breedingConfirmationAlert != null)
         {
            _breedingConfirmationAlert.dispose();
            _breedingConfirmationAlert = null;
            _SafeStr_7960 = -1;
            _SafeStr_6730 = -1;
         }
      }
      
      public function acceptBreedingPets(param1:int, param2:int) : void
      {
         if(_SafeStr_4972 != null)
         {
            if(_SafeStr_4972.requestRoomObjectId == param1 && _SafeStr_4972.targetRoomObjectId == param2)
            {
               removeBreedMonsterPlantsConfirmationView();
            }
         }
         if(_breedingConfirmationAlert != null)
         {
            _breedingConfirmationAlert.dispose();
         }
      }
      
      public function cancelBreedingPets(param1:int, param2:int) : void
      {
         if(_SafeStr_4972 != null)
         {
            if(_SafeStr_4972.requestRoomObjectId == param1 && _SafeStr_4972.targetRoomObjectId == param2)
            {
               removeBreedMonsterPlantsConfirmationView();
            }
         }
         removeBreedingPetsWaitingConfirmationAlert();
         windowManager.alert("${breedpets.cancel.notification.title}","${breedpets.cancel.notification.text}",0,onBreedingAlert);
      }
      
      public function onBreedingAlert(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param2.type == "WE_OK" || param2.type == "WE_CANCEL")
         {
            param1.dispose();
         }
      }
      
      public function showBreedMonsterPlantsConfirmationView(param1:int, param2:int, param3:Boolean) : void
      {
         if(!_SafeStr_4972)
         {
            _SafeStr_4972 = new BreedMonsterPlantsConfirmationView(this);
         }
         _SafeStr_4972.open(param1,param2,param3);
      }
      
      public function showConfirmPetBreedingView(param1:ConfirmPetBreedingPetData, param2:ConfirmPetBreedingPetData, param3:int, param4:Array, param5:int) : void
      {
         if(!_SafeStr_5284)
         {
            _SafeStr_5284 = new ConfirmPetBreedingView(this);
         }
         var _loc6_:int = findPetRoomObjectIdByWebId(param1.webId);
         var _loc7_:int = findPetRoomObjectIdByWebId(param2.webId);
         _SafeStr_5284.open(_loc6_,_loc7_,param3,param4,param5,param1.level,param2.level);
      }
      
      private function removeBreedMonsterPlantsConfirmationView() : void
      {
         if(_SafeStr_4972)
         {
            _SafeStr_4972.dispose();
            _SafeStr_4972 = null;
         }
      }
      
      private function removeConfirmPetBreedingView() : void
      {
         if(_SafeStr_5284)
         {
            _SafeStr_5284.dispose();
            _SafeStr_5284 = null;
         }
      }
      
      public function showBreedPetsResultView(param1:BreedPetsResultData, param2:BreedPetsResultData) : void
      {
         if(!_SafeStr_4888)
         {
            _SafeStr_4888 = new BreedPetsResultView(this);
         }
         _SafeStr_4888.open(param1,param2);
      }
      
      public function removeBreedPetsResultView(param1:BreedPetsResultView) : void
      {
         if(param1 != null)
         {
            if(param1 == _SafeStr_4888)
            {
               _SafeStr_4888.dispose();
               _SafeStr_4888 = null;
            }
            else
            {
               param1.dispose();
            }
         }
      }
      
      private function findCurrentUserRoomObject() : IRoomObject
      {
         var _loc4_:int = 0;
         var _loc2_:IRoomObject = null;
         var _loc1_:_SafeCls_1826 = null;
         var _loc5_:int = handler.container.sessionDataManager.userId;
         var _loc6_:int = handler.roomEngine.activeRoomId;
         var _loc3_:int = handler.roomEngine.getRoomObjectCount(_loc6_,100);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = handler.roomEngine.getRoomObjectWithIndex(_loc6_,_loc4_,100);
            if(_loc2_ != null)
            {
               _loc1_ = handler.roomSession.userDataManager.getUserDataByIndex(_loc2_.getId());
               if(_loc1_ != null)
               {
                  if(_loc1_.webID == _loc5_)
                  {
                     return _loc2_;
                  }
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      internal function get isUserDecorating() : Boolean
      {
         return handler.roomSession.isUserDecorating;
      }
      
      internal function set isUserDecorating(param1:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc3_:RoomWidgetUserLocationUpdateEvent = null;
         handler.roomSession.isUserDecorating = param1;
         if(param1)
         {
            _loc5_ = handler.container.sessionDataManager.userId;
            if(!_SafeStr_4895)
            {
               _loc4_ = handler.container.sessionDataManager.userName;
               _loc2_ = handler.container.roomSession.ownUserRoomId;
               _SafeStr_4895 = new DecorateModeView(this,_loc5_,_loc4_,_loc2_);
            }
            _SafeStr_4895.show();
            _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc5_,1)) as RoomWidgetUserLocationUpdateEvent;
            if(_loc3_)
            {
               _SafeStr_4895.update(_loc3_.rectangle,_loc3_.screenLocation,0);
            }
         }
         else if(_SafeStr_4895)
         {
            _SafeStr_4895.hide(false);
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function isMonsterPlant() : Boolean
      {
         if(_SafeStr_5133 != null)
         {
            return _SafeStr_5133.petType == 16;
         }
         return false;
      }
      
      public function cancelBreedPets(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1826 = handler.container.roomSession.userDataManager.getUserDataByIndex(param1);
         var _loc4_:_SafeCls_1826 = handler.container.roomSession.userDataManager.getUserDataByIndex(param2);
         if(_loc3_ && _loc4_)
         {
            handler.container.connection.send(new _SafeCls_2980(1,_loc3_.webID,_loc4_.webID));
         }
      }
      
      public function acceptBreedPets(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1826 = handler.container.roomSession.userDataManager.getUserDataByIndex(param1);
         var _loc4_:_SafeCls_1826 = handler.container.roomSession.userDataManager.getUserDataByIndex(param2);
         if(_loc3_ && _loc4_)
         {
            handler.container.connection.send(new _SafeCls_2980(2,_loc3_.webID,_loc4_.webID));
         }
      }
      
      public function breedPets(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1826 = handler.container.roomSession.userDataManager.getUserDataByIndex(param1);
         var _loc4_:_SafeCls_1826 = handler.container.roomSession.userDataManager.getUserDataByIndex(param2);
         if(_loc3_ && _loc4_)
         {
            handler.container.connection.send(new _SafeCls_2980(0,_loc3_.webID,_loc4_.webID));
         }
      }
      
      public function openBotSkillConfigurationView(param1:int, param2:int, param3:Point = null) : void
      {
         if(!_SafeStr_5434.hasKey(param2))
         {
            switch(param2 - 2)
            {
               case 0:
                  _SafeStr_5434.add(2,new BotChatterMarkovConfiguration(this));
                  break;
               case 3:
                  _SafeStr_5434.add(5,new BotChangeNameConfiguration(this));
                  break;
               default:
                  return;
            }
         }
         var _loc4_:_SafeCls_2698 = _SafeStr_5434.getValue(param2);
         _loc4_.open(param1,param3);
      }
      
      public function cancelPetBreeding(param1:int) : void
      {
         handler.container.connection.send(new _SafeCls_3504(param1));
      }
      
      public function confirmPetBreeding(param1:int, param2:String, param3:int, param4:int) : void
      {
         handler.container.connection.send(new _SafeCls_3418(param1,param2,param3,param4));
      }
      
      public function showNestBreedingSuccess(param1:int, param2:int) : void
      {
         if(_SafeStr_8360 == null)
         {
            _SafeStr_8360 = new NestBreedingSuccessView(this);
         }
         var _loc3_:int = findPetRoomObjectIdByWebId(param1);
         _SafeStr_8360.open(_loc3_,param2);
      }
      
      public function get friendList() : _SafeCls_66
      {
         return handler.friendList;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1870 = "_-GU"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2578 = "_-D2C"
 * @identifier _SafeCls_2698 = "_-91a"
 * @identifier _SafeCls_2798 = "_-V15"
 * @identifier _SafeCls_2980 = "_-5L"
 * @identifier _SafeCls_3418 = "_-22b"
 * @identifier _SafeCls_3504 = "_-v1l"
 * @identifier _SafeCls_3596 = "_-oK"
 * @identifier _SafePkg_1910 = "_-s1N"
 * @identifier _SafePkg_3419 = "_-i1F"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4683 = "_-61a"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4824 = "_-uF"
 * @identifier _SafeStr_4888 = "_-9X"
 * @identifier _SafeStr_4895 = "_-Qn"
 * @identifier _SafeStr_4966 = "_-X1N"
 * @identifier _SafeStr_4972 = "_-p1K"
 * @identifier _SafeStr_5128 = "_-f1i"
 * @identifier _SafeStr_5133 = "_-d1X"
 * @identifier _SafeStr_5284 = "_-CC"
 * @identifier _SafeStr_5434 = "_-fY"
 * @identifier _SafeStr_5550 = "_-A1Y"
 * @identifier _SafeStr_5587 = "_-b28"
 * @identifier _SafeStr_5648 = "_-2B"
 * @identifier _SafeStr_5652 = "_-eg"
 * @identifier _SafeStr_5843 = "_-G2r"
 * @identifier _SafeStr_5950 = "_-H12"
 * @identifier _SafeStr_6130 = "_-TB"
 * @identifier _SafeStr_6159 = "_-V1f"
 * @identifier _SafeStr_6484 = "_-S1G"
 * @identifier _SafeStr_6730 = "_-j"
 * @identifier _SafeStr_6774 = "_-D2x"
 * @identifier _SafeStr_7543 = "_-I18"
 * @identifier _SafeStr_7727 = "_-xv"
 * @identifier _SafeStr_7849 = "_-Aw"
 * @identifier _SafeStr_7960 = "_-N26"
 * @identifier _SafeStr_8360 = "_-D2A"
 * @identifier _SafeStr_10401 = "_-521"
 * @identifier _SafeStr_10783 = "_-fT"
 * @identifier _SafeStr_10794 = "_-824"
 * @identifier _SafeStr_11443 = "_-S2m"
 */
