package com.sulake.habbo.catalog.recycler
{
   public class FurniSlotItem
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4689:int = 0;
      
      private var _SafeStr_8605:int = 0;
      
      private var _SafeStr_9768:String = null;
      
      public function FurniSlotItem(param1:int, param2:int, param3:int = 0, param4:String = null)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4689 = param2;
         _SafeStr_8605 = param3;
         _SafeStr_9768 = param4;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
      
      public function get xxxExtra() : String
      {
         return _SafeStr_9768;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8605 = "_-mJ"
 * @identifier _SafeStr_9768 = "_-Z1X"
 */
