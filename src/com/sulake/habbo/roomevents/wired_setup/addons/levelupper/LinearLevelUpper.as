package com.sulake.habbo.roomevents.wired_setup.addons.levelupper
{
   public class LinearLevelUpper extends AbstractLevelUpConfig
   {
      
      private var _SafeStr_10199:int;
      
      private var _SafeStr_8797:int;
      
      public function LinearLevelUpper(param1:int, param2:int)
      {
         super();
         this._SafeStr_10199 = param1;
         this._SafeStr_8797 = param2;
      }
      
      override public function get maxLevel() : int
      {
         return _SafeStr_8797;
      }
      
      override public function xpForLevel(param1:int) : Number
      {
         if(param1 <= 1)
         {
            return 0;
         }
         return _SafeStr_10199 * (param1 - 1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8797 = "_-r12"
 * @identifier _SafeStr_10199 = "_-gR"
 */
