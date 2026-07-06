package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarCarryObjectUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_5296:int;
      
      private var _itemName:String;
      
      public function RoomObjectAvatarCarryObjectUpdateMessage(param1:int, param2:String)
      {
         super();
         _SafeStr_5296 = param1;
         _itemName = param2;
      }
      
      public function get itemType() : int
      {
         return _SafeStr_5296;
      }
      
      public function get itemName() : String
      {
         return _itemName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5296 = "_-W19"
 */
