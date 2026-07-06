package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarExperienceUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_9880:int;
      
      public function RoomObjectAvatarExperienceUpdateMessage(param1:int)
      {
         super();
         _SafeStr_9880 = param1;
      }
      
      public function get gainedExperience() : int
      {
         return _SafeStr_9880;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9880 = "_-E2O"
 */
