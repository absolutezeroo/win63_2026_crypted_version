package com.sulake.habbo.avatar.pets
{
   public class PetCustomPart
   {
      
      private var _SafeStr_7655:int;
      
      private var _SafeStr_7794:int;
      
      private var _SafeStr_8335:int;
      
      public function PetCustomPart(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_7655 = param1;
         _SafeStr_7794 = param2;
         _SafeStr_8335 = param3;
      }
      
      public function get paletteId() : int
      {
         return _SafeStr_8335;
      }
      
      public function set paletteId(param1:int) : void
      {
         _SafeStr_8335 = param1;
      }
      
      public function get partId() : int
      {
         return _SafeStr_7794;
      }
      
      public function set partId(param1:int) : void
      {
         _SafeStr_7794 = param1;
      }
      
      public function get layerId() : int
      {
         return _SafeStr_7655;
      }
      
      public function set layerId(param1:int) : void
      {
         _SafeStr_7655 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7655 = "_-tj"
 * @identifier _SafeStr_7794 = "_-CG"
 * @identifier _SafeStr_8335 = "_-37"
 */
