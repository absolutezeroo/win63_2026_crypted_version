package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarPostureUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_9858:String;
      
      private var _SafeStr_6705:String;
      
      public function RoomObjectAvatarPostureUpdateMessage(param1:String, param2:String = "")
      {
         super();
         _SafeStr_9858 = param1;
         _SafeStr_6705 = param2;
      }
      
      public function get postureType() : String
      {
         return _SafeStr_9858;
      }
      
      public function get parameter() : String
      {
         return _SafeStr_6705;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6705 = "_-yx"
 * @identifier _SafeStr_9858 = "_-W1G"
 */
