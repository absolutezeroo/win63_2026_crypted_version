package com.sulake.habbo.roomevents.wired_setup.addons.levelupper
{
   public class ExponentialLevelUpper extends AbstractLevelUpConfig
   {
      
      private var _SafeStr_8977:int;
      
      private var _strength:Number;
      
      private var _SafeStr_8797:int;
      
      public function ExponentialLevelUpper(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_8977 = param1;
         _strength = param2 / 100;
         _SafeStr_8797 = param3;
      }
      
      override public function get maxLevel() : int
      {
         return _SafeStr_8797;
      }
      
      override public function xpForLevel(param1:int) : Number
      {
         if(param1 < 1)
         {
            return 0;
         }
         return _SafeStr_8977 * ((Math.pow(1 + _strength,param1 - 1) - 1 + 1e-9) / _strength);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8797 = "_-r12"
 * @identifier _SafeStr_8977 = "_-Do"
 */
