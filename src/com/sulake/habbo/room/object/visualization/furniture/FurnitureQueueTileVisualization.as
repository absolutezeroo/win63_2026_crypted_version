package com.sulake.habbo.room.object.visualization.furniture
{
   public class FurnitureQueueTileVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const _SafeStr_10509:int = 3;
      
      private static const _SafeStr_11340:int = 2;
      
      private static const ANIMATION_ID_NORMAL:int = 1;
      
      private static const _SafeStr_11692:int = 15;
      
      private var _SafeStr_5100:Array = [];
      
      private var _SafeStr_5230:int;
      
      public function FurnitureQueueTileVisualization()
      {
         super();
      }
      
      override protected function setAnimation(param1:int) : void
      {
         if(param1 == 2)
         {
            _SafeStr_5100 = [];
            _SafeStr_5100.push(1);
            _SafeStr_5230 = 15;
         }
         super.setAnimation(param1);
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         if(_SafeStr_5230 > 0)
         {
            _SafeStr_5230 = _SafeStr_5230 - 1;
         }
         if(_SafeStr_5230 == 0)
         {
            if(_SafeStr_5100.length > 0)
            {
               super.setAnimation(_SafeStr_5100.shift());
            }
         }
         return super.updateAnimation(param1);
      }
      
      override protected function usesAnimationResetting() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5100 = "_-G1g"
 * @identifier _SafeStr_5230 = "_-J2v"
 * @identifier _SafeStr_10509 = "_-7x"
 * @identifier _SafeStr_11340 = "_-G2E"
 * @identifier _SafeStr_11692 = "_-91z"
 */
