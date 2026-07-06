package com.sulake.habbo.room.object.visualization.furniture
{
   public class FurnitureValRandomizerVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const ANIMATION_ID_OFFSET_SLOW1:int = 20;
      
      private static const ANIMATION_ID_OFFSET_SLOW2:int = 10;
      
      private static const _SafeStr_11345:int = 31;
      
      private static const _SafeStr_10509:int = 32;
      
      private static const _SafeStr_11077:int = 30;
      
      private var _SafeStr_5100:Array = [];
      
      private var _SafeStr_5444:Boolean = false;
      
      public function FurnitureValRandomizerVisualization()
      {
         super();
         super.setAnimation(30);
      }
      
      override protected function setAnimation(param1:int) : void
      {
         if(param1 == 0)
         {
            if(!_SafeStr_5444)
            {
               _SafeStr_5444 = true;
               _SafeStr_5100 = [];
               _SafeStr_5100.push(31);
               _SafeStr_5100.push(32);
               return;
            }
         }
         if(param1 > 0 && param1 <= 10)
         {
            if(_SafeStr_5444)
            {
               _SafeStr_5444 = false;
               _SafeStr_5100 = [];
               if(direction == 2)
               {
                  _SafeStr_5100.push(20 + 5 - param1);
                  _SafeStr_5100.push(10 + 5 - param1);
               }
               else
               {
                  _SafeStr_5100.push(20 + param1);
                  _SafeStr_5100.push(10 + param1);
               }
               _SafeStr_5100.push(30);
               return;
            }
            super.setAnimation(30);
         }
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         if(super.getLastFramePlayed(11))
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
 * @identifier _SafeStr_11077 = "_-c1w"
 * @identifier _SafeStr_11345 = "_-hm"
 */
