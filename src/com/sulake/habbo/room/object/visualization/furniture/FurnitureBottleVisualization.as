package com.sulake.habbo.room.object.visualization.furniture
{
   public class FurnitureBottleVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const ANIMATION_ID_OFFSET_SLOW1:int = 20;
      
      private static const ANIMATION_ID_OFFSET_SLOW2:int = 9;
      
      private static const _SafeStr_10509:int = -1;
      
      private var _SafeStr_5100:Array = [];
      
      private var _SafeStr_5444:Boolean = false;
      
      public function FurnitureBottleVisualization()
      {
         super();
      }
      
      override protected function setAnimation(param1:int) : void
      {
         if(param1 == -1)
         {
            if(!_SafeStr_5444)
            {
               _SafeStr_5444 = true;
               _SafeStr_5100 = [];
               _SafeStr_5100.push(-1);
               return;
            }
         }
         if(param1 >= 0 && param1 <= 7)
         {
            if(_SafeStr_5444)
            {
               _SafeStr_5444 = false;
               _SafeStr_5100 = [];
               _SafeStr_5100.push(20);
               _SafeStr_5100.push(9 + param1);
               _SafeStr_5100.push(param1);
               return;
            }
            super.setAnimation(param1);
         }
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         if(super.getLastFramePlayed(0))
         {
            if(_SafeStr_5100.length > 0)
            {
               super.setAnimation(_SafeStr_5100.shift());
            }
         }
         return super.updateAnimation(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5100 = "_-G1g"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_10509 = "_-7x"
 */
