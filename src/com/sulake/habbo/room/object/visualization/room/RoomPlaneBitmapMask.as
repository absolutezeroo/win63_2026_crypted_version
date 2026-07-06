package com.sulake.habbo.room.object.visualization.room
{
   public class RoomPlaneBitmapMask
   {
      
      private var _SafeStr_4778:String = null;
      
      private var _SafeStr_9620:Number = 0;
      
      private var _SafeStr_8945:Number = 0;
      
      public function RoomPlaneBitmapMask(param1:String, param2:Number, param3:Number)
      {
         super();
         _SafeStr_4778 = param1;
         _SafeStr_9620 = param2;
         _SafeStr_8945 = param3;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get leftSideLoc() : Number
      {
         return _SafeStr_9620;
      }
      
      public function get rightSideLoc() : Number
      {
         return _SafeStr_8945;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_8945 = "_-U15"
 * @identifier _SafeStr_9620 = "_-k1o"
 */
