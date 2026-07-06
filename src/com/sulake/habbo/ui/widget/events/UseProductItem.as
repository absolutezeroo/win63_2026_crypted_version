package com.sulake.habbo.ui.widget.events
{
   public class UseProductItem
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4689:int;
      
      private var _name:String;
      
      private var _SafeStr_7499:int;
      
      private var _SafeStr_6863:int;
      
      private var _SafeStr_9849:int;
      
      private var _SafeStr_9295:Boolean;
      
      public function UseProductItem(param1:int, param2:int, param3:String, param4:int, param5:int, param6:int = -1, param7:Boolean = false)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4689 = param2;
         _name = param3;
         _SafeStr_7499 = param4;
         _SafeStr_6863 = param5;
         _SafeStr_9849 = param6;
         _SafeStr_9295 = param7;
      }
      
      public function dispose() : void
      {
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get requestRoomObjectId() : int
      {
         return _SafeStr_7499;
      }
      
      public function get targetRoomObjectId() : int
      {
         return _SafeStr_6863;
      }
      
      public function get requestInventoryStripId() : int
      {
         return _SafeStr_9849;
      }
      
      public function get replace() : Boolean
      {
         return _SafeStr_9295;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6863 = "_-l16"
 * @identifier _SafeStr_7499 = "_-Q2V"
 * @identifier _SafeStr_9295 = "_-A2n"
 * @identifier _SafeStr_9849 = "_-1V"
 */
