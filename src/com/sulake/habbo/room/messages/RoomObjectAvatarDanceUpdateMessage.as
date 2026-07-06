package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarDanceUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_7914:int;
      
      public function RoomObjectAvatarDanceUpdateMessage(param1:int = 0)
      {
         super();
         _SafeStr_7914 = param1;
      }
      
      public function get danceStyle() : int
      {
         return _SafeStr_7914;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7914 = "_-E2n"
 */
