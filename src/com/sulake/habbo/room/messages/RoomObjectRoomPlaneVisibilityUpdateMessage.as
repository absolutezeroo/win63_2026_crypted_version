package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomPlaneVisibilityUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const _SafeStr_10776:String = "RORPVUM_WALL_VISIBILITY";
      
      public static const _SafeStr_11629:String = "RORPVUM_FLOOR_VISIBILITY";
      
      private var _SafeStr_4778:String = "";
      
      private var _SafeStr_5208:Boolean = false;
      
      public function RoomObjectRoomPlaneVisibilityUpdateMessage(param1:String, param2:Boolean)
      {
         super(null,null);
         _SafeStr_4778 = param1;
         _SafeStr_5208 = param2;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_10776 = "_-xs"
 * @identifier _SafeStr_11629 = "_-r1t"
 */
