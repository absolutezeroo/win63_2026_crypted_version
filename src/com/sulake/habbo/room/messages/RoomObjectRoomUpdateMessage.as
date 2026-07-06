package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ROOM_WALL_UPDATE:String = "RORUM_ROOM_WALL_UPDATE";
      
      public static const ROOM_FLOOR_UPDATE:String = "RORUM_ROOM_FLOOR_UPDATE";
      
      public static const ROOM_LANDSCAPE_UPDATE:String = "RORUM_ROOM_LANDSCAPE_UPDATE";
      
      private var _SafeStr_4778:String = "";
      
      private var _SafeStr_4717:String = "";
      
      public function RoomObjectRoomUpdateMessage(param1:String, param2:String)
      {
         super(null,null);
         _SafeStr_4778 = param1;
         _SafeStr_4717 = param2;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get value() : String
      {
         return _SafeStr_4717;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
