package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarBlockedUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_5421:Boolean = false;
      
      public function RoomObjectAvatarBlockedUpdateMessage(param1:Boolean)
      {
         super();
         _SafeStr_5421 = param1;
      }
      
      public function get isBlocked() : Boolean
      {
         return _SafeStr_5421;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5421 = "_-B2K"
 */
