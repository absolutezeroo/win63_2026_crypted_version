package com.sulake.habbo.room
{
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.room.object.logic.AvatarLogic;
   import com.sulake.habbo.room.object.logic.PetLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureClothingChangeLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureCreditLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureCuckooClockLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureDiceLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureEcotronBoxLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureExternalImageLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureFireworksLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureGuildCustomizedLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureHabboWheelLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureHockeyScoreLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureJukeboxLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMannequinLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMultiHeightLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMultiStateLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureMysteryTrophyLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureNftCreditLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureNftRewardBoxLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureOneWayDoorLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePetProductLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePlaceholderLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePlanetSystemLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePresentLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurniturePushableLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureRandomStateLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureRoomBackgroundLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureRoomBillboardLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureSongDiskLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureSoundMachineLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureStickieLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureTrophyLogic;
   import com.sulake.habbo.room.object.logic.furniture.FurnitureWelcomeGiftLogic;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2137;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2235;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1722;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2284;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2296;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1854;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1812;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2031;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2249;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2246;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1882;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2016;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1972;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2164;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2079;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2112;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1849;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2330;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2305;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1850;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1950;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1723;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2000;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1980;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2227;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1818;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2271;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2277;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1822;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2298;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1867;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2317;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2236;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_1823;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2103;
   import com.sulake.habbo.room.object.logic.furniture._SafeCls_2048;
   import com.sulake.habbo.room.object.logic.game.SnowballLogic;
   import com.sulake.habbo.room.object.logic.game._SafeCls_2258;
   import com.sulake.habbo.room.object.logic.room.RoomLogic;
   import com.sulake.habbo.room.object.logic.room.RoomTileCursorLogic;
   import com.sulake.habbo.room.object.logic.room.SelectionArrowLogic;
   import com.sulake.room.IRoomObjectFactory;
   import com.sulake.room.IRoomObjectManager;
   import com.sulake.room.RoomObjectManager;
   import com.sulake.room.object.logic.IRoomObjectEventHandler;
   
   public class RoomObjectFactory extends _SafeCls_50 implements IRoomObjectFactory
   {
      
      private var _createdLogicTypes:_SafeCls_481 = new _SafeCls_481();
      
      private var _trackedEventTypes:_SafeCls_481 = new _SafeCls_481();
      
      private var _objectEventListeners:Array = [];
      
      public function RoomObjectFactory(param1:_SafeCls_54, param2:uint = 0)
      {
         super(param1,param2);
      }
      
      public function addObjectEventListener(param1:Function) : void
      {
         var _loc2_:* = null;
         if(_objectEventListeners.indexOf(param1) < 0)
         {
            _objectEventListeners.push(param1);
            if(param1 != null)
            {
               for each(_loc2_ in _trackedEventTypes.getKeys())
               {
                  events.addEventListener(_loc2_,param1);
               }
            }
         }
      }
      
      public function removeObjectEventListener(param1:Function) : void
      {
         var _loc3_:* = null;
         var _loc2_:int = _objectEventListeners.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _objectEventListeners.splice(_loc2_,1);
            if(param1 != null)
            {
               for each(_loc3_ in _trackedEventTypes.getKeys())
               {
                  events.removeEventListener(_loc3_,param1);
               }
            }
         }
      }
      
      private function addTrackedEventType(param1:String) : void
      {
         if(_trackedEventTypes.getValue(param1) == null)
         {
            _trackedEventTypes.add(param1,true);
            for each(var _loc2_ in _objectEventListeners)
            {
               if(_loc2_ != null)
               {
                  events.addEventListener(param1,_loc2_);
               }
            }
         }
      }
      
      public function createRoomObjectLogic(param1:String) : IRoomObjectEventHandler
      {
         var _loc6_:IRoomObjectEventHandler = null;
         var _loc2_:Array = null;
         var _loc3_:Class = null;
         switch(param1)
         {
            case "furniture_basic":
               _loc3_ = _SafeCls_1722;
               break;
            case "furniture_multistate":
               _loc3_ = FurnitureMultiStateLogic;
               break;
            case "furniture_multiheight":
               _loc3_ = FurnitureMultiHeightLogic;
               break;
            case "furniture_placeholder":
               _loc3_ = FurniturePlaceholderLogic;
               break;
            case "user":
            case "bot":
            case "rentable_bot":
               _loc3_ = AvatarLogic;
               break;
            case "pet":
               _loc3_ = PetLogic;
               break;
            case "furniture_randomstate":
               _loc3_ = FurnitureRandomStateLogic;
               break;
            case "furniture_credit":
               _loc3_ = FurnitureCreditLogic;
               break;
            case "furniture_stickie":
               _loc3_ = FurnitureStickieLogic;
               break;
            case "furniture_external_image_wallitem":
               _loc3_ = FurnitureExternalImageLogic;
               break;
            case "furniture_present":
               _loc3_ = FurniturePresentLogic;
               break;
            case "furniture_trophy":
               _loc3_ = FurnitureTrophyLogic;
               break;
            case "furniture_furnichest":
               _loc3_ = _SafeCls_1812;
               break;
            case "furniture_coinschest":
               _loc3_ = _SafeCls_2227;
               break;
            case "furniture_ecotron_box":
               _loc3_ = FurnitureEcotronBoxLogic;
               break;
            case "furniture_dice":
               _loc3_ = FurnitureDiceLogic;
               break;
            case "furniture_hockey_score":
               _loc3_ = FurnitureHockeyScoreLogic;
               break;
            case "furniture_habbowheel":
               _loc3_ = FurnitureHabboWheelLogic;
               break;
            case "furniture_one_way_door":
               _loc3_ = FurnitureOneWayDoorLogic;
               break;
            case "furniture_planet_system":
               _loc3_ = FurniturePlanetSystemLogic;
               break;
            case "furniture_window":
               _loc3_ = _SafeCls_1823;
               break;
            case "furniture_roomdimmer":
               _loc3_ = _SafeCls_2000;
               break;
            case "tile_cursor":
               _loc3_ = RoomTileCursorLogic;
               break;
            case "selection_arrow":
               _loc3_ = SelectionArrowLogic;
               break;
            case "furniture_sound_machine":
               _loc3_ = FurnitureSoundMachineLogic;
               break;
            case "furniture_jukebox":
               _loc3_ = FurnitureJukeboxLogic;
               break;
            case "furniture_crackable":
               _loc3_ = _SafeCls_2305;
               break;
            case "furniture_song_disk":
               _loc3_ = FurnitureSongDiskLogic;
               break;
            case "furniture_pushable":
               _loc3_ = FurniturePushableLogic;
               break;
            case "furniture_clothing_change":
               _loc3_ = FurnitureClothingChangeLogic;
               break;
            case "furniture_counter_clock":
               _loc3_ = _SafeCls_1867;
               break;
            case "furniture_score":
               _loc3_ = _SafeCls_1950;
               break;
            case "furniture_es":
               _loc3_ = _SafeCls_2112;
               break;
            case "furniture_fireworks":
               _loc3_ = FurnitureFireworksLogic;
               break;
            case "furniture_bb":
               _loc3_ = FurnitureRoomBillboardLogic;
               break;
            case "furniture_bg":
               _loc3_ = FurnitureRoomBackgroundLogic;
               break;
            case "furniture_welcome_gift":
               _loc3_ = FurnitureWelcomeGiftLogic;
               break;
            case "furniture_floor_hole":
               _loc3_ = _SafeCls_1980;
               break;
            case "room":
               _loc3_ = RoomLogic;
               break;
            case "furniture_mannequin":
               _loc3_ = FurnitureMannequinLogic;
               break;
            case "furniture_guild_customized":
               _loc3_ = FurnitureGuildCustomizedLogic;
               break;
            case "furniture_group_forum_terminal":
               _loc3_ = _SafeCls_2016;
               break;
            case "furniture_pet_customization":
               _loc3_ = FurniturePetProductLogic;
               break;
            case "game_snowball":
               _loc3_ = SnowballLogic;
               break;
            case "game_snowsplash":
               _loc3_ = _SafeCls_2258;
               break;
            case "furniture_cuckoo_clock":
               _loc3_ = FurnitureCuckooClockLogic;
               break;
            case "furniture_vote_counter":
               _loc3_ = _SafeCls_2031;
               break;
            case "furniture_vote_majority":
               _loc3_ = _SafeCls_2330;
               break;
            case "furniture_soundblock":
               _loc3_ = _SafeCls_2296;
               break;
            case "furniture_random_teleport":
               _loc3_ = _SafeCls_1972;
               break;
            case "furniture_monsterplant_seed":
               _loc3_ = _SafeCls_1723;
               break;
            case "furniture_purchasable_clothing":
               _loc3_ = _SafeCls_2246;
               break;
            case "furniture_background_color":
               _loc3_ = _SafeCls_1882;
               break;
            case "furniture_area_hide":
               _loc3_ = _SafeCls_1818;
               break;
            case "furniture_mysterybox":
               _loc3_ = _SafeCls_2103;
               break;
            case "furniture_effectbox":
               _loc3_ = _SafeCls_2284;
               break;
            case "furniture_mysterytrophy":
               _loc3_ = FurnitureMysteryTrophyLogic;
               break;
            case "furniture_achievement_resolution":
               _loc3_ = _SafeCls_1850;
               break;
            case "furniture_lovelock":
               _loc3_ = _SafeCls_2079;
               break;
            case "furniture_wildwest_wanted":
               _loc3_ = _SafeCls_1854;
               break;
            case "furniture_hween_lovelock":
               _loc3_ = _SafeCls_2137;
               break;
            case "furniture_badge_display":
               _loc3_ = _SafeCls_1849;
               break;
            case "furniture_high_score":
               _loc3_ = _SafeCls_1822;
               break;
            case "furniture_internal_link":
               _loc3_ = _SafeCls_2271;
               break;
            case "furniture_editable_internal_link":
               _loc3_ = _SafeCls_2277;
               break;
            case "furniture_editable_room_link":
               _loc3_ = _SafeCls_2235;
               break;
            case "furniture_custom_stack_height":
               _loc3_ = _SafeCls_2298;
               break;
            case "furniture_youtube":
               _loc3_ = _SafeCls_2249;
               break;
            case "furniture_rentable_space":
               _loc3_ = _SafeCls_2164;
               break;
            case "furniture_change_state_when_step_on":
               _loc3_ = _SafeCls_2236;
               break;
            case "furniture_vimeo":
               _loc3_ = _SafeCls_2317;
               break;
            case "furniture_crafting_gizmo":
               _loc3_ = _SafeCls_2048;
               break;
            case "furniture_nft_credit":
               _loc3_ = FurnitureNftCreditLogic;
               break;
            case "furniture_nft_reward_box":
               _loc3_ = FurnitureNftRewardBoxLogic;
         }
         if(_loc3_ == null)
         {
            return null;
         }
         var _loc4_:Object = new _loc3_();
         if(_loc4_ is IRoomObjectEventHandler)
         {
            _loc6_ = _loc4_ as IRoomObjectEventHandler;
            _loc6_.eventDispatcher = this.events;
            if(_createdLogicTypes.getValue(param1) == null)
            {
               _createdLogicTypes.add(param1,true);
               _loc2_ = _loc6_.getEventTypes();
               for each(var _loc5_ in _loc2_)
               {
                  addTrackedEventType(_loc5_);
               }
            }
            return _loc6_;
         }
         return null;
      }
      
      public function createRoomObjectManager() : IRoomObjectManager
      {
         return new RoomObjectManager();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1722 = "_-41r"
 * @identifier _SafeCls_1723 = "_-M1O"
 * @identifier _SafeCls_1812 = "_-B2x"
 * @identifier _SafeCls_1818 = "_-X2y"
 * @identifier _SafeCls_1822 = "_-a1i"
 * @identifier _SafeCls_1823 = "_-p6"
 * @identifier _SafeCls_1849 = "_-IA"
 * @identifier _SafeCls_1850 = "_-Ja"
 * @identifier _SafeCls_1854 = "_-825"
 * @identifier _SafeCls_1867 = "_-iy"
 * @identifier _SafeCls_1882 = "_-E2j"
 * @identifier _SafeCls_1950 = "_-K1x"
 * @identifier _SafeCls_1972 = "_-Fq"
 * @identifier _SafeCls_1980 = "_-P1d"
 * @identifier _SafeCls_2000 = "_-P1E"
 * @identifier _SafeCls_2016 = "_-Eq"
 * @identifier _SafeCls_2031 = "_-C2m"
 * @identifier _SafeCls_2048 = "_-w1w"
 * @identifier _SafeCls_2079 = "_-H1p"
 * @identifier _SafeCls_2103 = "_-s0"
 * @identifier _SafeCls_2112 = "_-H1z"
 * @identifier _SafeCls_2137 = "_-22m"
 * @identifier _SafeCls_2164 = "_-G2v"
 * @identifier _SafeCls_2227 = "_-Ur"
 * @identifier _SafeCls_2235 = "_-41b"
 * @identifier _SafeCls_2236 = "_-mt"
 * @identifier _SafeCls_2246 = "_-E2C"
 * @identifier _SafeCls_2249 = "_-D6"
 * @identifier _SafeCls_2258 = "_-O2m"
 * @identifier _SafeCls_2271 = "_-Xr"
 * @identifier _SafeCls_2277 = "_-a1K"
 * @identifier _SafeCls_2284 = "_-428"
 * @identifier _SafeCls_2296 = "_-6q"
 * @identifier _SafeCls_2298 = "_-gY"
 * @identifier _SafeCls_2305 = "_-J2O"
 * @identifier _SafeCls_2317 = "_-j1I"
 * @identifier _SafeCls_2330 = "_-Il"
 */
