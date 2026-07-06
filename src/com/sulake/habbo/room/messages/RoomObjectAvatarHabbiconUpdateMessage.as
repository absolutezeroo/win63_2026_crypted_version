package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarHabbiconUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_6120:int;
      
      public function RoomObjectAvatarHabbiconUpdateMessage(param1:int)
      {
         super();
         _SafeStr_6120 = param1;
      }
      
      public function get habbiconId() : int
      {
         return _SafeStr_6120;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6120 = "_-75"
 */
