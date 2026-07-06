package com.sulake.habbo.room.object.visualization.furniture
{
   public class _SafeCls_2276 extends AnimatedFurnitureVisualization
   {
      
      private var _SafeStr_8396:int = 1;
      
      private var _SafeStr_6758:Number = 0;
      
      public function _SafeCls_2276()
      {
         super();
      }
      
      override protected function get frameIncrease() : int
      {
         return _SafeStr_8396;
      }
      
      override protected function updateAnimations(param1:Number) : int
      {
         _SafeStr_6758 += object.getModel().getNumber("furniture_soundblock_relative_animation_speed");
         _SafeStr_8396 = _SafeStr_6758;
         _SafeStr_6758 -= _SafeStr_8396;
         return super.updateAnimations(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2276 = "_-x1Y"
 * @identifier _SafeStr_6758 = "_-bQ"
 * @identifier _SafeStr_8396 = "_-T2X"
 */
