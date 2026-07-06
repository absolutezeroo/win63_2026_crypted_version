package com.sulake.habbo.room.object.visualization.furniture
{
   public class _SafeCls_1801 extends AnimatedFurnitureVisualization
   {
      
      private static const WIRED_EMBLEM_SPRITE_TAG:String = "wired_emblem";
      
      private var _SafeStr_8630:Boolean = false;
      
      public function _SafeCls_1801()
      {
         super();
      }
      
      override protected function updateModel(param1:Number) : Boolean
      {
         var _loc2_:Boolean = super.updateModel(param1);
         var _loc3_:Boolean = object.getModel().getNumber("furniture_chest_is_wired_enabled") == 1;
         if(_loc3_ != _SafeStr_8630)
         {
            _SafeStr_8630 = _loc3_;
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      override protected function getSpriteAlpha(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:String = getSpriteTag(param1,param2,param3);
         if(!_SafeStr_8630 && _loc4_ == "wired_emblem")
         {
            return 0;
         }
         return super.getSpriteAlpha(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1801 = "_-a1b"
 * @identifier _SafeStr_8630 = "_-fQ"
 */
