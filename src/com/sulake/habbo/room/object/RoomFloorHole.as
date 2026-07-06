package com.sulake.habbo.room.object
{
   public class RoomFloorHole
   {
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _width:int;
      
      private var _SafeStr_4970:int;
      
      public function RoomFloorHole(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         _SafeStr_4555 = param1;
         _SafeStr_4557 = param2;
         _width = param3;
         _SafeStr_4970 = param4;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4970 = "_-12n"
 */
