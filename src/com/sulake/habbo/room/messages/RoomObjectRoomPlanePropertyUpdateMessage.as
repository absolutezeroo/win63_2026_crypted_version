package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomPlanePropertyUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const WALL_THICKNESS:String = "RORPPUM_WALL_THICKNESS";
      
      public static const FLOOR_THICKNESS:String = "RORPVUM_FLOOR_THICKNESS";
      
      private var _SafeStr_4778:String = "";
      
      private var _SafeStr_4717:Number = 0;
      
      public function RoomObjectRoomPlanePropertyUpdateMessage(param1:String, param2:Number)
      {
         super(null,null);
         _SafeStr_4778 = param1;
         _SafeStr_4717 = param2;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get value() : Number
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
