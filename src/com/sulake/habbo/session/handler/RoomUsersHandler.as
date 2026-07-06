package com.sulake.habbo.session.handler
{
   import _SafePkg_2511._SafeCls_2510;
   import _SafePkg_1731._SafeCls_2460;
   import _SafePkg_1731._SafeCls_2306;
   import _SafePkg_1731._SafeCls_2067;
   import _SafePkg_2393._SafeCls_2909;
   import _SafePkg_2393._SafeCls_2894;
   import _SafePkg_2393._SafeCls_2392;
   import _SafePkg_2393._SafeCls_3668;
   import _SafePkg_2008._SafeCls_3075;
   import _SafePkg_2488._SafeCls_3397;
   import _SafePkg_1735._SafeCls_2731;
   import _SafePkg_1735._SafeCls_3598;
   import _SafePkg_1735._SafeCls_3208;
   import _SafePkg_1735._SafeCls_3885;
   import _SafePkg_1735._SafeCls_3060;
   import _SafePkg_1735._SafeCls_3328;
   import _SafePkg_1735._SafeCls_3115;
   import _SafePkg_1891._SafeCls_1890;
   import _SafePkg_2102._SafeCls_2627;
   import _SafePkg_2102._SafeCls_2316;
   import _SafePkg_2102._SafeCls_2131;
   import _SafePkg_2102._SafeCls_2262;
   import _SafePkg_2102._SafeCls_3475;
   import _SafePkg_2524._SafeCls_2830;
   import _SafePkg_2524._SafeCls_3738;
   import _SafePkg_2524._SafeCls_3487;
   import _SafePkg_2524._SafeCls_3536;
   import _SafePkg_2524._SafeCls_3619;
   import _SafePkg_2524._SafeCls_2708;
   import _SafePkg_2554._SafeCls_2553;
   import _SafePkg_2554._SafeCls_3500;
   import _SafePkg_2554._SafeCls_3802;
   import _SafePkg_2184._SafeCls_2309;
   import _SafePkg_2184._SafeCls_2903;
   import _SafePkg_2184._SafeCls_2486;
   import _SafePkg_2590._SafeCls_3139;
   import _SafePkg_1755._SafeCls_2021;
   import _SafePkg_1764._SafeCls_2033;
   import _SafePkg_1764._SafeCls_1763;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.PetInfo;
   import com.sulake.habbo.session.UserData;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.session.events.RoomSessionConfirmPetBreedingEvent;
   import com.sulake.habbo.session.events.RoomSessionConfirmPetBreedingResultEvent;
   import com.sulake.habbo.session.events.RoomSessionDanceEvent;
   import com.sulake.habbo.session.events.RoomSessionDoorbellEvent;
   import com.sulake.habbo.session.events.RoomSessionErrorMessageEvent;
   import com.sulake.habbo.session.events.RoomSessionFavouriteGroupUpdateEvent;
   import com.sulake.habbo.session.events.RoomSessionFriendRequestEvent;
   import com.sulake.habbo.session.events.RoomSessionNestBreedingSuccessEvent;
   import com.sulake.habbo.session.events.RoomSessionPetBreedingEvent;
   import com.sulake.habbo.session.events.RoomSessionPetBreedingResultEvent;
   import com.sulake.habbo.session.events.RoomSessionPetCommandsUpdateEvent;
   import com.sulake.habbo.session.events.RoomSessionPetFigureUpdateEvent;
   import com.sulake.habbo.session.events.RoomSessionPetInfoUpdateEvent;
   import com.sulake.habbo.session.events.RoomSessionPetLevelUpdateEvent;
   import com.sulake.habbo.session.events.RoomSessionPetStatusUpdateEvent;
   import com.sulake.habbo.session.events.RoomSessionUserBadgesEvent;
   import com.sulake.habbo.session.events.RoomSessionUserDataUpdateEvent;
   import com.sulake.habbo.session.events.RoomSessionUserFigureUpdateEvent;
   import com.sulake.room.utils.RoomShakingEffect;
   
   public class RoomUsersHandler extends BaseHandler
   {
      
      public function RoomUsersHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_2131(onUsers));
         param1.addMessageEvent(new _SafeCls_2627(onUserRemove));
         param1.addMessageEvent(new _SafeCls_2067(onUserBadges));
         param1.addMessageEvent(new _SafeCls_3075(onDoorbell));
         param1.addMessageEvent(new _SafeCls_2316(onUserChange));
         param1.addMessageEvent(new _SafeCls_2306(onUserNameChange));
         param1.addMessageEvent(new _SafeCls_3598(onPetInfo));
         param1.addMessageEvent(new _SafeCls_3885(onEnabledPetCommands));
         param1.addMessageEvent(new _SafeCls_3208(onPetPlacingError));
         param1.addMessageEvent(new _SafeCls_2731(onPetFigureUpdate));
         param1.addMessageEvent(new _SafeCls_3328(onPetBreedingResult));
         param1.addMessageEvent(new _SafeCls_2392(onPetBreedingEvent));
         param1.addMessageEvent(new _SafeCls_3115(onPetStatusUpdate));
         param1.addMessageEvent(new _SafeCls_3060(onPetLevelUpdate));
         param1.addMessageEvent(new _SafeCls_2909(onConfirmPetBreeding));
         param1.addMessageEvent(new _SafeCls_2894(onConfirmPetBreedingResult));
         param1.addMessageEvent(new _SafeCls_3668(onNestBreedingSuccess));
         param1.addMessageEvent(new _SafeCls_2510(onBotError));
         param1.addMessageEvent(new _SafeCls_1763(onFriendRequest));
         param1.addMessageEvent(new _SafeCls_3139(onDance));
         param1.addMessageEvent(new _SafeCls_3475(onFavoriteMembershipUpdate));
         param1.addMessageEvent(new _SafeCls_2460(onBlockUserUpdate));
      }
      
      private function onFavoriteMembershipUpdate(param1:IMessageEvent) : void
      {
         var _loc5_:RoomSessionFavouriteGroupUpdateEvent = null;
         var _loc3_:_SafeCls_2903 = _SafeCls_3475(param1).getParser();
         var _loc4_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1826 = _loc4_.userDataManager.getUserDataByIndex(_loc3_.roomIndex);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.groupID = "" + _loc3_.habboGroupId;
         _loc2_.groupName = _loc3_.habboGroupName;
         if(listener && listener.events)
         {
            _loc5_ = new RoomSessionFavouriteGroupUpdateEvent(_loc4_,_loc3_.roomIndex,_loc3_.habboGroupId,_loc3_.status,_loc3_.habboGroupName);
            listener.events.dispatchEvent(_loc5_);
         }
      }
      
      private function onUsers(param1:IMessageEvent) : void
      {
         var _loc4_:int = 0;
         var _loc8_:_SafeCls_2262 = null;
         var _loc2_:UserData = null;
         var _loc9_:_SafeCls_2131 = param1 as _SafeCls_2131;
         if(_loc9_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_2309 = _loc9_.getParser();
         var _loc5_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc6_:Boolean = false;
         var _loc7_:Vector.<_SafeCls_1826> = new Vector.<_SafeCls_1826>(0);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.getUserCount())
         {
            _loc8_ = _loc3_.getUser(_loc4_);
            _loc2_ = new UserData(_loc8_.roomIndex);
            _loc2_.name = _loc8_.name;
            _loc2_.custom = _loc8_.custom;
            _loc2_.achievementScore = _loc8_.achievementScore;
            _loc2_.badgesRank = _loc8_.badgesRank;
            _loc2_.figure = _loc8_.figure;
            _loc2_.type = _loc8_.userType;
            _loc2_.webID = _loc8_.webID;
            _loc2_.groupID = _loc8_.groupID;
            _loc2_.groupName = _loc8_.groupName;
            _loc2_.groupStatus = _loc8_.groupStatus;
            _loc2_.sex = _loc8_.sex;
            _loc2_.ownerId = _loc8_.ownerId;
            _loc2_.ownerName = _loc8_.ownerName;
            _loc2_.rarityLevel = _loc8_.rarityLevel;
            _loc2_.hasSaddle = _loc8_.hasSaddle;
            _loc2_.isRiding = _loc8_.isRiding;
            _loc2_.canBreed = _loc8_.canBreed;
            _loc2_.canHarvest = _loc8_.canHarvest;
            _loc2_.canRevive = _loc8_.canRevive;
            _loc2_.hasBreedingPermission = _loc8_.hasBreedingPermission;
            _loc2_.petLevel = _loc8_.petLevel;
            _loc2_.botSkills = _loc8_.botSkills;
            _loc2_.isModerator = _loc8_.isModerator;
            if(_loc8_.userType == 4 && _loc8_.ownerId == -1 && _loc8_.name == "Macklebee")
            {
               _loc6_ = true;
            }
            if(_loc5_.userDataManager.getUserData(_loc8_.roomIndex) == null)
            {
               _loc7_.push(_loc2_);
            }
            _loc5_.userDataManager.setUserData(_loc2_);
            _loc4_++;
         }
         if(_loc6_)
         {
            RoomShakingEffect.init(250,5000);
            RoomShakingEffect.turnVisualizationOn();
         }
         listener.events.dispatchEvent(new RoomSessionUserDataUpdateEvent(_loc5_,_loc7_));
      }
      
      private function onBlockUserUpdate(param1:_SafeCls_2460) : void
      {
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1826 = _loc3_.userDataManager.getUserData(param1.userId);
         if(_loc2_ != null)
         {
            _loc3_.userDataManager.markAsBlocked(_loc2_.roomObjectId,param1.result == 1);
         }
      }
      
      private function onUserRemove(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_2627 = param1 as _SafeCls_2627;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:int = (_loc4_.getParser() as _SafeCls_2486).id;
         _loc3_.userDataManager.removeUserDataByRoomIndex(_loc2_);
      }
      
      private function onUserBadges(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2067 = param1 as _SafeCls_2067;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.userDataManager.setUserSelectedBadges(_loc2_.userId,_loc2_.selectedBadges);
         listener.events.dispatchEvent(new RoomSessionUserBadgesEvent(_loc3_,_loc2_.userId,_loc2_.selectedBadges));
      }
      
      private function onDoorbell(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3075 = param1 as _SafeCls_3075;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.userName == "")
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionDoorbellEvent("RSDE_DOORBELL",_loc3_,_loc2_.userName));
      }
      
      private function onUserChange(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2316 = param1 as _SafeCls_2316;
         if(_loc3_ == null || listener == null)
         {
            return;
         }
         var _loc2_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc2_ == null || _loc2_.userDataManager == null)
         {
            return;
         }
         if(_loc3_.id >= 0)
         {
            _loc2_.userDataManager.updateFigure(_loc3_.id,_loc3_.figure,_loc3_.sex,false,false);
            _loc2_.userDataManager.updateCustom(_loc3_.id,_loc3_.customInfo);
            _loc2_.userDataManager.updateAchievementScore(_loc3_.id,_loc3_.achievementScore);
            _loc2_.userDataManager.updateBadgesRank(_loc3_.id,_loc3_.badgesRank);
            listener.events.dispatchEvent(new RoomSessionUserFigureUpdateEvent(_loc2_,_loc3_.id,_loc3_.figure,_loc3_.sex,_loc3_.customInfo,_loc3_.achievementScore,_loc3_.badgesRank));
         }
      }
      
      private function onUserNameChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2306 = param1 as _SafeCls_2306;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1890 = _loc2_.getParser();
         var _loc4_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.userDataManager.updateNameByIndex(_loc3_.id,_loc3_.newName);
      }
      
      private function onPetInfo(param1:IMessageEvent) : void
      {
         var _loc5_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3598 = param1 as _SafeCls_3598;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3619 = _loc3_.getParser();
         var _loc4_:PetInfo = new PetInfo();
         _loc4_.petId = _loc2_.petId;
         _loc4_.level = _loc2_.level;
         _loc4_.levelMax = _loc2_.maxLevel;
         _loc4_.experience = _loc2_.experience;
         _loc4_.experienceMax = _loc2_.experienceRequiredToLevel;
         _loc4_.energy = _loc2_.energy;
         _loc4_.energyMax = _loc2_.maxEnergy;
         _loc4_.nutrition = _loc2_.nutrition;
         _loc4_.nutritionMax = _loc2_.maxNutrition;
         _loc4_.ownerId = _loc2_.ownerId;
         _loc4_.ownerName = _loc2_.ownerName;
         _loc4_.respect = _loc2_.respect;
         _loc4_.age = _loc2_.age;
         _loc4_.breedId = _loc2_.breedId;
         _loc4_.hasFreeSaddle = _loc2_.hasFreeSaddle;
         _loc4_.isRiding = _loc2_.isRiding;
         _loc4_.canBreed = _loc2_.canBreed;
         _loc4_.canHarvest = _loc2_.canHarvest;
         _loc4_.rarityLevel = _loc2_.rarityLevel;
         _loc4_.canRevive = _loc2_.canRevive;
         _loc4_.skillTresholds = _loc2_.skillTresholds;
         _loc4_.accessRights = _loc2_.accessRights;
         _loc4_.maxWellBeingSeconds = _loc2_.maxWellBeingSeconds;
         _loc4_.remainingWellBeingSeconds = _loc2_.remainingWellBeingSeconds;
         _loc4_.remainingGrowingSeconds = _loc2_.remainingGrowingSeconds;
         _loc4_.hasBreedingPermission = _loc2_.hasBreedingPermission;
         listener.events.dispatchEvent(new RoomSessionPetInfoUpdateEvent(_loc5_,_loc4_));
      }
      
      private function onPetFigureUpdate(param1:IMessageEvent) : void
      {
         var _loc7_:_SafeCls_2731 = param1 as _SafeCls_2731;
         if(_loc7_ == null)
         {
            return;
         }
         var _loc5_:_SafeCls_3536 = _loc7_.getParser();
         var _loc6_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc8_:String = _loc5_.figureData.figureString;
         var _loc9_:int = _loc5_.roomIndex;
         var _loc3_:int = _loc5_.petId;
         var _loc2_:Boolean = _loc5_.hasSaddle;
         var _loc4_:Boolean = _loc5_.isRiding;
         _loc6_.userDataManager.updateFigure(_loc9_,_loc8_,"",_loc2_,_loc4_);
         listener.events.dispatchEvent(new RoomSessionPetFigureUpdateEvent(_loc6_,_loc3_,_loc8_));
      }
      
      private function onPetBreedingResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3328 = param1 as _SafeCls_3328;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_2708 = _loc2_.getParser();
         var _loc4_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc4_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionPetBreedingResultEvent(_loc4_,_loc3_.resultData,_loc3_.otherResultData));
      }
      
      private function onConfirmPetBreeding(param1:_SafeCls_2909) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3500 = param1.parser as _SafeCls_3500;
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionConfirmPetBreedingEvent(_loc3_,_loc2_.nestId,_loc2_.pet1,_loc2_.pet2,_loc2_.rarityCategories,_loc2_.resultPetType));
      }
      
      private function onConfirmPetBreedingResult(param1:_SafeCls_2894) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2553 = param1.parser as _SafeCls_2553;
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionConfirmPetBreedingResultEvent(_loc3_,_loc2_.breedingNestStuffId,_loc2_.result));
      }
      
      private function onNestBreedingSuccess(param1:_SafeCls_3668) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc2_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionNestBreedingSuccessEvent(_loc2_,param1.getParser().petId,param1.getParser().rarityCategory));
      }
      
      private function onPetBreedingEvent(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_2392 = param1 as _SafeCls_2392;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3802 = _loc4_.getParser();
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionPetBreedingEvent(_loc3_,_loc2_.state,_loc2_.ownPetId,_loc2_.otherPetId));
      }
      
      private function onPetStatusUpdate(param1:IMessageEvent) : void
      {
         var _loc8_:_SafeCls_3115 = param1 as _SafeCls_3115;
         if(_loc8_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_3738 = _loc8_.getParser();
         var _loc5_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc9_:int = _loc4_.roomIndex;
         var _loc2_:int = _loc4_.petId;
         var _loc3_:Boolean = _loc4_.canHarvest;
         var _loc10_:Boolean = _loc4_.canRevive;
         var _loc7_:Boolean = _loc4_.canBreed;
         var _loc6_:Boolean = _loc4_.hasBreedingPermission;
         _loc5_.userDataManager.updatePetBreedingStatus(_loc9_,_loc7_,_loc3_,_loc10_,_loc6_);
         listener.events.dispatchEvent(new RoomSessionPetStatusUpdateEvent(_loc5_,_loc2_,_loc7_,_loc3_,_loc10_,_loc6_));
      }
      
      private function onPetLevelUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3060 = param1 as _SafeCls_3060;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_2830 = _loc2_.getParser();
         var _loc6_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc7_:int = _loc4_.roomIndex;
         var _loc3_:int = _loc4_.petId;
         var _loc5_:int = _loc4_.level;
         _loc6_.userDataManager.updatePetLevel(_loc7_,_loc5_);
         listener.events.dispatchEvent(new RoomSessionPetLevelUpdateEvent(_loc6_,_loc3_,_loc5_));
      }
      
      private function onEnabledPetCommands(param1:IMessageEvent) : void
      {
         var _loc4_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3885 = param1 as _SafeCls_3885;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3487 = _loc2_.getParser();
         if(_loc3_ != null)
         {
            listener.events.dispatchEvent(new RoomSessionPetCommandsUpdateEvent(_loc4_,_loc3_.petId,_loc3_.allCommands,_loc3_.enabledCommands));
         }
      }
      
      private function onPetPlacingError(param1:_SafeCls_3208) : void
      {
         var _loc3_:String = null;
         if(param1 == null || param1.getParser() == null)
         {
            return;
         }
         var _loc2_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc2_ == null)
         {
            return;
         }
         switch(param1.getParser().errorCode)
         {
            case 0:
               _loc3_ = "RSEME_PETS_FORBIDDEN_IN_HOTEL";
               break;
            case 1:
               _loc3_ = "RSEME_PETS_FORBIDDEN_IN_FLAT";
               break;
            case 2:
               _loc3_ = "RSEME_MAX_PETS";
               break;
            case 3:
               _loc3_ = "RSEME_NO_FREE_TILES_FOR_PET";
               break;
            case 4:
               _loc3_ = "RSEME_SELECTED_TILE_NOT_FREE_FOR_PET";
               break;
            case 5:
               _loc3_ = "RSEME_MAX_NUMBER_OF_OWN_PETS";
         }
         if(_loc3_ != null)
         {
            listener.events.dispatchEvent(new RoomSessionErrorMessageEvent(_loc3_,_loc2_));
         }
      }
      
      private function onBotError(param1:_SafeCls_2510) : void
      {
         var _loc3_:String = null;
         if(param1 == null || param1.getParser() == null)
         {
            return;
         }
         var _loc2_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc2_ == null)
         {
            return;
         }
         switch(param1.getParser().errorCode)
         {
            case 0:
               _loc3_ = "RSEME_BOTS_FORBIDDEN_IN_HOTEL";
               break;
            case 1:
               _loc3_ = "RSEME_BOTS_FORBIDDEN_IN_FLAT";
               break;
            case 2:
               _loc3_ = "RSEME_BOT_LIMIT_REACHED";
               break;
            case 3:
               _loc3_ = "RSEME_SELECTED_TILE_NOT_FREE_FOR_BOT";
               break;
            case 4:
               _loc3_ = "RSEME_BOT_NAME_NOT_ACCEPTED";
         }
         if(_loc3_ != null)
         {
            listener.events.dispatchEvent(new RoomSessionErrorMessageEvent(_loc3_,_loc2_));
         }
      }
      
      private function onFriendRequest(param1:_SafeCls_1763) : void
      {
         if(!param1 || !listener || !listener.events)
         {
            return;
         }
         var _loc2_:_SafeCls_2021 = param1.getParser();
         if(!_loc2_)
         {
            return;
         }
         var _loc4_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:_SafeCls_2033 = _loc2_.req;
         if(!_loc3_)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionFriendRequestEvent(_loc4_,_loc3_.requestId,_loc3_.requestId,_loc3_.requesterName));
      }
      
      private function onDance(param1:_SafeCls_3139) : void
      {
         var _loc2_:_SafeCls_3397 = param1.getParser();
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         listener.events.dispatchEvent(new RoomSessionDanceEvent(_loc3_,_loc2_.userId,_loc2_.danceStyle));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1763 = "_-zy"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1890 = "_-D2w"
 * @identifier _SafeCls_2021 = "_-b1i"
 * @identifier _SafeCls_2033 = "_-S2o"
 * @identifier _SafeCls_2067 = "_-v1C"
 * @identifier _SafeCls_2131 = "_-A1W"
 * @identifier _SafeCls_2262 = "_-F2q"
 * @identifier _SafeCls_2306 = "_-V2V"
 * @identifier _SafeCls_2309 = "_-B1L"
 * @identifier _SafeCls_2316 = "_-92"
 * @identifier _SafeCls_2392 = "_-e2"
 * @identifier _SafeCls_2460 = "_-J1y"
 * @identifier _SafeCls_2486 = "_-c1U"
 * @identifier _SafeCls_2510 = "_-12Q"
 * @identifier _SafeCls_2553 = "_-52h"
 * @identifier _SafeCls_2627 = "_-3C"
 * @identifier _SafeCls_2708 = "_-xS"
 * @identifier _SafeCls_2731 = "_-52u"
 * @identifier _SafeCls_2830 = "_-4d"
 * @identifier _SafeCls_2894 = "_-My"
 * @identifier _SafeCls_2903 = "_-M19"
 * @identifier _SafeCls_2909 = "_-59"
 * @identifier _SafeCls_3060 = "_-X3"
 * @identifier _SafeCls_3075 = "_-N1e"
 * @identifier _SafeCls_3115 = "_-n1K"
 * @identifier _SafeCls_3139 = "_-82d"
 * @identifier _SafeCls_3208 = "_-Kn"
 * @identifier _SafeCls_3328 = "_-ZW"
 * @identifier _SafeCls_3397 = "_-L1h"
 * @identifier _SafeCls_3475 = "_-O2F"
 * @identifier _SafeCls_3487 = "_-P1u"
 * @identifier _SafeCls_3500 = "_-E2B"
 * @identifier _SafeCls_3536 = "_-T1I"
 * @identifier _SafeCls_3598 = "_-E1b"
 * @identifier _SafeCls_3619 = "_-Yq"
 * @identifier _SafeCls_3668 = "_-xi"
 * @identifier _SafeCls_3738 = "_-91L"
 * @identifier _SafeCls_3802 = "_-F29"
 * @identifier _SafeCls_3885 = "_-TV"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2393 = "_-D2t"
 * @identifier _SafePkg_2488 = "_-L2y"
 * @identifier _SafePkg_2511 = "_-31w"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafePkg_2590 = "_-l1O"
 * @identifier _SafeStr_4591 = "_-Ce"
 */
