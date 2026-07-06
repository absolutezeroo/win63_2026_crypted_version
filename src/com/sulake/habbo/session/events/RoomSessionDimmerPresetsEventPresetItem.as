package com.sulake.habbo.session.events
{
   public class RoomSessionDimmerPresetsEventPresetItem
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4778:int = 0;
      
      private var _color:uint = 0;
      
      private var _SafeStr_6311:uint = 0;
      
      public function RoomSessionDimmerPresetsEventPresetItem(param1:int, param2:int, param3:uint, param4:uint)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4778 = param2;
         _color = param3;
         _SafeStr_6311 = param4;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get light() : int
      {
         return _SafeStr_6311;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6311 = "_-N1q"
 */
