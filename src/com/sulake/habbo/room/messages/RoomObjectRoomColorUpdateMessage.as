package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomColorUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const BACKGROUND_COLOR:String = "RORCUM_BACKGROUND_COLOR";
      
      private var _SafeStr_4778:String = "";
      
      private var _color:uint = 0;
      
      private var _SafeStr_6311:int = 0;
      
      private var _SafeStr_9193:Boolean = true;
      
      public function RoomObjectRoomColorUpdateMessage(param1:String, param2:uint, param3:int, param4:Boolean)
      {
         super(null,null);
         _SafeStr_4778 = param1;
         _color = param2;
         _SafeStr_6311 = param3;
         _SafeStr_9193 = param4;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get light() : uint
      {
         return _SafeStr_6311;
      }
      
      public function get bgOnly() : Boolean
      {
         return _SafeStr_9193;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6311 = "_-N1q"
 * @identifier _SafeStr_9193 = "_-c6"
 */
