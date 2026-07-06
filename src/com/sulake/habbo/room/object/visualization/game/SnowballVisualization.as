package com.sulake.habbo.room.object.visualization.game
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.furniture._SafeCls_2245;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.display.BitmapData;
   
   public class SnowballVisualization extends RoomObjectSpriteVisualization
   {
      
      private static const SNOWBALL_ASSET_NAME:String = "snowball_small_png";
      
      private static const SNOWBALL_SHADOW_ASSET_NAME:String = "snowball_small_shadow_png";
      
      private static const _SafeStr_10967:int = 16;
      
      private var _SafeStr_4556:_SafeCls_2245;
      
      private var _SafeStr_5746:IRoomObjectSprite;
      
      public function SnowballVisualization()
      {
         super();
      }
      
      override public function dispose() : void
      {
         _SafeStr_5746 = null;
         super.dispose();
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         var _loc2_:BitmapDataAsset = null;
         _SafeStr_4556 = param1 as _SafeCls_2245;
         createSprites(2);
         _loc2_ = _SafeStr_4556.assets.getAssetByName("snowball_small_png") as BitmapDataAsset;
         getSprite(0).asset = _loc2_.content as BitmapData;
         _loc2_ = _SafeStr_4556.assets.getAssetByName("snowball_small_shadow_png") as BitmapDataAsset;
         _SafeStr_5746 = getSprite(1);
         _SafeStr_5746.asset = _loc2_.content as BitmapData;
         _SafeStr_5746.alpha = 100;
         _SafeStr_5746.relativeDepth = 1;
         return true;
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         _SafeStr_5746.offsetY = object.getLocation().z * 16;
         _SafeStr_5746.alpha = Math.max(0,100 - _SafeStr_5746.offsetY / 10);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2245 = "_-S2E"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_5746 = "_-Y12"
 * @identifier _SafeStr_10967 = "_-T2D"
 */
