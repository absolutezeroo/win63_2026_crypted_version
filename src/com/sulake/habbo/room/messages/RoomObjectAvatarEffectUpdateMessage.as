package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarEffectUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_4739:int;
      
      private var _SafeStr_9640:int;
      
      public function RoomObjectAvatarEffectUpdateMessage(param1:int = 0, param2:int = 0)
      {
         super();
         _SafeStr_4739 = param1;
         _SafeStr_9640 = param2;
      }
      
      public function get effect() : int
      {
         return _SafeStr_4739;
      }
      
      public function get delayMilliSeconds() : int
      {
         return _SafeStr_9640;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4739 = "_-N1U"
 * @identifier _SafeStr_9640 = "_-F1N"
 */
