package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarSignUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_7572:int;
      
      public function RoomObjectAvatarSignUpdateMessage(param1:int)
      {
         super();
         _SafeStr_7572 = param1;
      }
      
      public function get signType() : int
      {
         return _SafeStr_7572;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7572 = "_-T2S"
 */
