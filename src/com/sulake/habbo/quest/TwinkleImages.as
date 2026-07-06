package com.sulake.habbo.quest
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_50;
   import flash.display.BitmapData;
   
   public class TwinkleImages implements _SafeCls_47
   {
      
      private static const IMAGE_COUNT:int = 6;
      
      private var _questEngine:HabboQuestEngine;
      
      public function TwinkleImages(param1:HabboQuestEngine)
      {
         var _loc2_:int = 0;
         super();
         _questEngine = param1;
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _questEngine.windowManager.resourceManager.retrieveAsset(getImageUri(_loc2_),null);
            _loc2_++;
         }
      }
      
      private static function getImageUri(param1:int) : String
      {
         return "${image.library.questing.url}ach_twinkle" + param1 + ".png";
      }
      
      public function getImage(param1:int) : BitmapData
      {
         var _loc2_:_SafeCls_1742 = null;
         if(_questEngine != null)
         {
            _loc2_ = _SafeCls_50(_questEngine.windowManager).assets.getAssetByName(_questEngine.interpolate(getImageUri(param1)));
            if(_loc2_ != null && _loc2_ is BitmapDataAsset)
            {
               return _loc2_.content as BitmapData;
            }
         }
         return null;
      }
      
      public function dispose() : void
      {
         _questEngine = null;
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_1742 = "_-L2R"
 */
