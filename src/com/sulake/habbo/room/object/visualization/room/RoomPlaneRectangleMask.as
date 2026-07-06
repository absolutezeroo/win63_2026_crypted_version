package com.sulake.habbo.room.object.visualization.room
{
   public class RoomPlaneRectangleMask
   {
      
      private var _SafeStr_9620:Number = 0;
      
      private var _SafeStr_8945:Number = 0;
      
      private var _leftSideLength:Number = 0;
      
      private var _rightSideLength:Number = 0;
      
      public function RoomPlaneRectangleMask(param1:Number, param2:Number, param3:Number, param4:Number)
      {
         super();
         _SafeStr_9620 = param1;
         _SafeStr_8945 = param2;
         _leftSideLength = param3;
         _rightSideLength = param4;
      }
      
      public function get leftSideLoc() : Number
      {
         return _SafeStr_9620;
      }
      
      public function get rightSideLoc() : Number
      {
         return _SafeStr_8945;
      }
      
      public function get leftSideLength() : Number
      {
         return _leftSideLength;
      }
      
      public function get rightSideLength() : Number
      {
         return _rightSideLength;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8945 = "_-U15"
 * @identifier _SafeStr_9620 = "_-k1o"
 */
