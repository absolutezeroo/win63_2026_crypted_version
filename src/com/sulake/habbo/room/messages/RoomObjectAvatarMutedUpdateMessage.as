package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarMutedUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_9347:Boolean;
      
      public function RoomObjectAvatarMutedUpdateMessage(param1:Boolean = false)
      {
         super();
         _SafeStr_9347 = param1;
      }
      
      public function get isMuted() : Boolean
      {
         return _SafeStr_9347;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9347 = "_-LX"
 */
