package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarChatUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_9447:int;
      
      public function RoomObjectAvatarChatUpdateMessage(param1:int)
      {
         super();
         _SafeStr_9447 = param1;
      }
      
      public function get numberOfWords() : int
      {
         return _SafeStr_9447;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9447 = "_-G11"
 */
