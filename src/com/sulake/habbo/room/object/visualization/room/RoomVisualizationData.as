package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.habbo.room.object.visualization.room.mask.PlaneMaskManager;
   import com.sulake.habbo.room.object.visualization.room.rasterizer._SafeCls_2422;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.animated.LandscapeRasterizer;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.FloorRasterizer;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.WallAdRasterizer;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.WallRasterizer;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.utils._SafeCls_2174;
   
   public class RoomVisualizationData implements IRoomObjectVisualizationData
   {
      
      private var _SafeStr_5506:WallRasterizer;
      
      private var _SafeStr_5518:FloorRasterizer;
      
      private var _SafeStr_6099:WallAdRasterizer;
      
      private var _SafeStr_5537:LandscapeRasterizer;
      
      private var _SafeStr_6110:PlaneMaskManager;
      
      private var _SafeStr_5267:Boolean = false;
      
      public function RoomVisualizationData()
      {
         super();
         _SafeStr_5506 = new WallRasterizer();
         _SafeStr_5518 = new FloorRasterizer();
         _SafeStr_6099 = new WallAdRasterizer();
         _SafeStr_5537 = new LandscapeRasterizer();
         _SafeStr_6110 = new PlaneMaskManager();
      }
      
      public function get initialized() : Boolean
      {
         return _SafeStr_5267;
      }
      
      public function get floorRasterizer() : _SafeCls_2422
      {
         return _SafeStr_5518;
      }
      
      public function get wallRasterizer() : _SafeCls_2422
      {
         return _SafeStr_5506;
      }
      
      public function get wallAdRasterizr() : WallAdRasterizer
      {
         return _SafeStr_6099;
      }
      
      public function get landscapeRasterizer() : _SafeCls_2422
      {
         return _SafeStr_5537;
      }
      
      public function get maskManager() : PlaneMaskManager
      {
         return _SafeStr_6110;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5506 != null)
         {
            _SafeStr_5506.dispose();
            _SafeStr_5506 = null;
         }
         if(_SafeStr_5518 != null)
         {
            _SafeStr_5518.dispose();
            _SafeStr_5518 = null;
         }
         if(_SafeStr_6099 != null)
         {
            _SafeStr_6099.dispose();
            _SafeStr_6099 = null;
         }
         if(_SafeStr_5537 != null)
         {
            _SafeStr_5537.dispose();
            _SafeStr_5537 = null;
         }
         if(_SafeStr_6110 != null)
         {
            _SafeStr_6110.dispose();
            _SafeStr_6110 = null;
         }
      }
      
      public function clearCache() : void
      {
         if(_SafeStr_5506 != null)
         {
            _SafeStr_5506.clearCache();
         }
         if(_SafeStr_5518 != null)
         {
            _SafeStr_5518.clearCache();
         }
         if(_SafeStr_5537 != null)
         {
            _SafeStr_5537.clearCache();
         }
      }
      
      public function initialize(param1:XML) : Boolean
      {
         var _loc4_:XML = null;
         var _loc3_:XML = null;
         var _loc7_:XML = null;
         var _loc11_:XML = null;
         var _loc6_:XML = null;
         reset();
         if(param1 == null)
         {
            return false;
         }
         var _loc5_:XMLList = param1.wallData;
         if(_loc5_.length() > 0)
         {
            _loc4_ = _loc5_[0];
            _SafeStr_5506.initialize(_loc4_);
         }
         var _loc2_:XMLList = param1.floorData;
         if(_loc2_.length() > 0)
         {
            _loc3_ = _loc2_[0];
            _SafeStr_5518.initialize(_loc3_);
         }
         var _loc10_:XMLList = param1.wallAdData;
         if(_loc10_.length() > 0)
         {
            _loc7_ = _loc10_[0];
            _SafeStr_6099.initialize(_loc7_);
         }
         var _loc8_:XMLList = param1.landscapeData;
         if(_loc8_.length() > 0)
         {
            _loc11_ = _loc8_[0];
            _SafeStr_5537.initialize(_loc11_);
         }
         var _loc9_:XMLList = param1.maskData;
         if(_loc9_.length() > 0)
         {
            _loc6_ = _loc9_[0];
            _SafeStr_6110.initialize(_loc6_);
         }
         return true;
      }
      
      public function initializeAssetCollection(param1:_SafeCls_2174) : void
      {
         if(_SafeStr_5267)
         {
            return;
         }
         _SafeStr_5506.initializeAssetCollection(param1);
         _SafeStr_5518.initializeAssetCollection(param1);
         _SafeStr_6099.initializeAssetCollection(param1);
         _SafeStr_5537.initializeAssetCollection(param1);
         _SafeStr_6110.initializeAssetCollection(param1);
         _SafeStr_5267 = true;
      }
      
      protected function reset() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2174 = "_-y1G"
 * @identifier _SafeCls_2422 = "_-X9"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5506 = "_-B2i"
 * @identifier _SafeStr_5518 = "_-11o"
 * @identifier _SafeStr_5537 = "_-k1K"
 * @identifier _SafeStr_6099 = "_-Y7"
 * @identifier _SafeStr_6110 = "_-z12"
 */
