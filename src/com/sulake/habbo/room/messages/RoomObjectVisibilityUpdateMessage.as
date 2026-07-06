package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectVisibilityUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const _SafeStr_10361:String = "ROVUM_ENABLED";
      
      public static const _SafeStr_10272:String = "ROVUM_DISABLED";
      
      private var _SafeStr_4778:String;
      
      public function RoomObjectVisibilityUpdateMessage(param1:String)
      {
         super(null,null);
         _SafeStr_4778 = param1;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_10272 = "_-P2U"
 * @identifier _SafeStr_10361 = "_-81X"
 */
