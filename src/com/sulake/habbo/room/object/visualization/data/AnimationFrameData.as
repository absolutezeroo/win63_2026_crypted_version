package com.sulake.habbo.room.object.visualization.data
{
   public class AnimationFrameData
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4555:int = 0;
      
      private var _SafeStr_4557:int = 0;
      
      private var _SafeStr_9623:int = 0;
      
      private var _SafeStr_9697:int = 0;
      
      private var _SafeStr_7854:int = 1;
      
      public function AnimationFrameData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4555 = param2;
         _SafeStr_4557 = param3;
         _SafeStr_9623 = param4;
         _SafeStr_9697 = param5;
         _SafeStr_7854 = param6;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function hasDirectionalOffsets() : Boolean
      {
         return false;
      }
      
      public function getX(param1:int) : int
      {
         return _SafeStr_4555;
      }
      
      public function getY(param1:int) : int
      {
         return _SafeStr_4557;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4555;
      }
      
      public function get randomX() : int
      {
         return _SafeStr_9623;
      }
      
      public function get randomY() : int
      {
         return _SafeStr_9697;
      }
      
      public function get repeats() : int
      {
         return _SafeStr_7854;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7854 = "_-jm"
 * @identifier _SafeStr_9623 = "_-Z2P"
 * @identifier _SafeStr_9697 = "_-N6"
 */
