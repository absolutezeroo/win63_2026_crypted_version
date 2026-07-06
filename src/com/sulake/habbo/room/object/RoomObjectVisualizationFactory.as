package com.sulake.habbo.room.object
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualizationData;
   import com.sulake.habbo.room.object.visualization.furniture.AnimatedFurnitureVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.AnimatedFurnitureVisualizationData;
   import com.sulake.habbo.room.object.visualization.furniture.AvatarFurnitureVisualizationData;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureBottleVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureBuilderPlaceholderVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureCuboidVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureExternalImageVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureFireworksVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureGiftWrappedFireworksVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureGiftWrappedVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureHabboWheelVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureMannequinVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurniturePartyBeamerVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurniturePlanetSystemVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurniturePosterVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureQueueTileVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureRoomBackgroundVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureRoomBillboardVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureStickieVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureValRandomizerVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureVisualizationData;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureWaterAreaVisualization;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_1838;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2105;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2068;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_1888;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_1942;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2141;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2070;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2331;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2245;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_1724;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2025;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_1802;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2276;
   import com.sulake.habbo.room.object.visualization.game.SnowSplashVisualization;
   import com.sulake.habbo.room.object.visualization.game.SnowballVisualization;
   import com.sulake.habbo.room.object.visualization.pet.AnimatedPetVisualization;
   import com.sulake.habbo.room.object.visualization.pet.AnimatedPetVisualizationData;
   import com.sulake.habbo.room.object.visualization.room.RoomVisualization;
   import com.sulake.habbo.room.object.visualization.room.RoomVisualizationData;
   import com.sulake.habbo.room.object.visualization.room.TileCursorVisualization;
   import com.sulake.iid.*;
   import com.sulake.room.object.IRoomObjectVisualizationFactory;
   import com.sulake.room.object.visualization.IRoomObjectGraphicVisualization;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.utils.GraphicAssetCollection;
   import com.sulake.room.object.visualization.utils._SafeCls_2174;
   
   public class RoomObjectVisualizationFactory extends _SafeCls_50 implements IRoomObjectVisualizationFactory
   {
      
      private var _habboAvatar:_SafeCls_581 = null;
      
      private var _SafeStr_5879:_SafeCls_481;
      
      private var _SafeStr_8865:Boolean = true;
      
      public function RoomObjectVisualizationFactory(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_8865 = param2 == 0;
         _SafeStr_5879 = new _SafeCls_481();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _habboAvatar = param1;
         },false)]);
      }
      
      override public function dispose() : void
      {
         var _loc1_:IRoomObjectVisualizationData = null;
         var _loc2_:int = 0;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_5879 != null)
         {
            _loc1_ = null;
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_5879.length)
            {
               _loc1_ = _SafeStr_5879.getWithIndex(_loc2_) as IRoomObjectVisualizationData;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_5879.dispose();
            _SafeStr_5879 = null;
         }
         super.dispose();
      }
      
      public function createRoomObjectVisualization(param1:String) : IRoomObjectGraphicVisualization
      {
         var _loc3_:Class = null;
         switch(param1)
         {
            case "room":
               _loc3_ = RoomVisualization;
               break;
            case "tile_cursor":
               _loc3_ = TileCursorVisualization;
               break;
            case "user":
               _loc3_ = AvatarVisualization;
               break;
            case "bot":
            case "rentable_bot":
               _loc3_ = AvatarVisualization;
               break;
            case "pet_animated":
               _loc3_ = AnimatedPetVisualization;
               break;
            case "furniture_static":
               _loc3_ = FurnitureVisualization;
               break;
            case "furniture_animated":
               _loc3_ = AnimatedFurnitureVisualization;
               break;
            case "furniture_resetting_animated":
               _loc3_ = _SafeCls_1724;
               break;
            case "furniture_poster":
               _loc3_ = FurniturePosterVisualization;
               break;
            case "furniture_habbowheel":
               _loc3_ = FurnitureHabboWheelVisualization;
               break;
            case "furniture_val_randomizer":
               _loc3_ = FurnitureValRandomizerVisualization;
               break;
            case "furniture_bottle":
               _loc3_ = FurnitureBottleVisualization;
               break;
            case "furniture_furnichest":
               _loc3_ = _SafeCls_1802;
               break;
            case "furniture_coinschest":
               _loc3_ = _SafeCls_1942;
               break;
            case "furniture_planet_system":
               _loc3_ = FurniturePlanetSystemVisualization;
               break;
            case "furniture_queue_tile":
               _loc3_ = FurnitureQueueTileVisualization;
               break;
            case "furniture_party_beamer":
               _loc3_ = FurniturePartyBeamerVisualization;
               break;
            case "furniture_cuboid":
               _loc3_ = FurnitureCuboidVisualization;
               break;
            case "furniture_gift_wrapped":
               _loc3_ = FurnitureGiftWrappedVisualization;
               break;
            case "furniture_counter_clock":
               _loc3_ = _SafeCls_2331;
               break;
            case "furniture_water_area":
               _loc3_ = FurnitureWaterAreaVisualization;
               break;
            case "furniture_score_board":
               _loc3_ = _SafeCls_1888;
               break;
            case "furniture_fireworks":
               _loc3_ = FurnitureFireworksVisualization;
               break;
            case "furniture_gift_wrapped_fireworks":
               _loc3_ = FurnitureGiftWrappedFireworksVisualization;
               break;
            case "furniture_bb":
               _loc3_ = FurnitureRoomBillboardVisualization;
               break;
            case "furniture_bg":
               _loc3_ = FurnitureRoomBackgroundVisualization;
               break;
            case "furniture_stickie":
               _loc3_ = FurnitureStickieVisualization;
               break;
            case "furniture_mannequin":
               _loc3_ = FurnitureMannequinVisualization;
               break;
            case "furniture_guild_customized":
               _loc3_ = _SafeCls_2025;
               break;
            case "furniture_guild_isometric_badge":
               _loc3_ = _SafeCls_2070;
               break;
            case "game_snowball":
               _loc3_ = SnowballVisualization;
               break;
            case "game_snowsplash":
               _loc3_ = SnowSplashVisualization;
               break;
            case "furniture_vote_counter":
               _loc3_ = _SafeCls_1838;
               break;
            case "furniture_vote_majority":
               _loc3_ = _SafeCls_2141;
               break;
            case "furniture_soundblock":
               _loc3_ = _SafeCls_2276;
               break;
            case "furniture_badge_display":
               _loc3_ = _SafeCls_2068;
               break;
            case "furniture_youtube":
               _loc3_ = _SafeCls_2105;
               break;
            case "furniture_external_image":
               _loc3_ = FurnitureExternalImageVisualization;
               break;
            case "furniture_builder_placeholder":
               _loc3_ = FurnitureBuilderPlaceholderVisualization;
         }
         if(_loc3_ == null)
         {
            return null;
         }
         var _loc2_:Object = new _loc3_();
         if(_loc2_ is IRoomObjectGraphicVisualization)
         {
            return _loc2_ as IRoomObjectGraphicVisualization;
         }
         return null;
      }
      
      public function getRoomObjectVisualizationData(param1:String, param2:String, param3:XML) : IRoomObjectVisualizationData
      {
         var _loc7_:IRoomObjectVisualizationData = null;
         var _loc6_:AvatarVisualizationData = null;
         var _loc5_:AnimatedPetVisualizationData = null;
         var _loc9_:AvatarFurnitureVisualizationData = null;
         var _loc4_:IRoomObjectVisualizationData = null;
         _loc4_ = _SafeStr_5879.getValue(param1) as IRoomObjectVisualizationData;
         if(_loc4_ != null)
         {
            return _loc4_;
         }
         var _loc8_:Class = null;
         switch(param2)
         {
            case "furniture_static":
            case "furniture_gift_wrapped":
            case "furniture_bb":
            case "furniture_bg":
            case "furniture_stickie":
            case "furniture_builder_placeholder":
               _loc8_ = FurnitureVisualizationData;
               break;
            case "furniture_animated":
            case "furniture_furnichest":
            case "furniture_coinschest":
            case "furniture_resetting_animated":
            case "furniture_poster":
            case "furniture_habbowheel":
            case "furniture_val_randomizer":
            case "furniture_bottle":
            case "furniture_planet_system":
            case "furniture_queue_tile":
            case "furniture_party_beamer":
            case "furniture_counter_clock":
            case "furniture_water_area":
            case "furniture_score_board":
            case "furniture_fireworks":
            case "furniture_gift_wrapped_fireworks":
            case "furniture_guild_customized":
            case "furniture_guild_isometric_badge":
            case "furniture_vote_counter":
            case "furniture_vote_majority":
            case "furniture_soundblock":
            case "furniture_badge_display":
            case "furniture_external_image":
            case "furniture_youtube":
            case "tile_cursor":
               _loc8_ = AnimatedFurnitureVisualizationData;
               break;
            case "furniture_mannequin":
               _loc8_ = AvatarFurnitureVisualizationData;
               break;
            case "room":
               _loc8_ = RoomVisualizationData;
               break;
            case "user":
            case "bot":
            case "rentable_bot":
               _loc8_ = AvatarVisualizationData;
               break;
            case "pet_animated":
               _loc8_ = AnimatedPetVisualizationData;
               break;
            case "game_snowball":
            case "game_snowsplash":
               _loc8_ = _SafeCls_2245;
         }
         if(_loc8_ == null)
         {
            return null;
         }
         _loc4_ = new _loc8_();
         if(_loc4_ != null)
         {
            _loc7_ = null;
            _loc7_ = _loc4_ as IRoomObjectVisualizationData;
            if(!_loc7_.initialize(param3))
            {
               _loc7_.dispose();
               return null;
            }
            if(_loc7_ is AvatarVisualizationData)
            {
               _loc6_ = _loc4_ as AvatarVisualizationData;
               _loc6_.avatarRenderer = _habboAvatar;
            }
            else if(_loc7_ is AnimatedPetVisualizationData)
            {
               _loc5_ = _loc4_ as AnimatedPetVisualizationData;
               _loc5_.commonAssets = assets;
            }
            else if(_loc7_ is AvatarFurnitureVisualizationData)
            {
               _loc9_ = _loc4_ as AvatarFurnitureVisualizationData;
               _loc9_.avatarRenderer = _habboAvatar;
            }
            else if(_loc7_ is _SafeCls_2245)
            {
               _SafeCls_2245(_loc7_).assets = assets;
            }
            if(_SafeStr_8865)
            {
               _SafeStr_5879.add(param1,_loc7_);
            }
            return _loc7_;
         }
         return null;
      }
      
      public function createGraphicAssetCollection() : _SafeCls_2174
      {
         return new GraphicAssetCollection();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1724 = "_-Wv"
 * @identifier _SafeCls_1802 = "_-u0"
 * @identifier _SafeCls_1838 = "_-81O"
 * @identifier _SafeCls_1888 = "_-HM"
 * @identifier _SafeCls_1942 = "_-JE"
 * @identifier _SafeCls_2025 = "_-eQ"
 * @identifier _SafeCls_2068 = "_-Fv"
 * @identifier _SafeCls_2070 = "_-PK"
 * @identifier _SafeCls_2105 = "_-A2D"
 * @identifier _SafeCls_2141 = "_-P1o"
 * @identifier _SafeCls_2174 = "_-y1G"
 * @identifier _SafeCls_2245 = "_-S2E"
 * @identifier _SafeCls_2276 = "_-x1Y"
 * @identifier _SafeCls_2331 = "_-S1P"
 * @identifier _SafeStr_5879 = "_-k1w"
 * @identifier _SafeStr_8865 = "_-tn"
 */
