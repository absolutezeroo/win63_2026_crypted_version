package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class RoomObjectRoomFloorHoleUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ADD_HOLE:String = "RORPFHUM_ADD";
      
      public static const REMOVE_HOLE:String = "RORPFHUM_REMOVE";
      
      private var _SafeStr_4778:String = "";
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _width:int;
      
      private var _SafeStr_4970:int;
      
      private var _SafeStr_8861:Boolean;
      
      public function RoomObjectRoomFloorHoleUpdateMessage(param1:String, param2:int, param3:int = 0, param4:int = 0, param5:int = 0, param6:int = 0, param7:Boolean = false)
      {
         super(null,null);
         _SafeStr_4778 = param1;
         _SafeStr_4872 = param2;
         _SafeStr_4555 = param3;
         _SafeStr_4557 = param4;
         _width = param5;
         _SafeStr_4970 = param6;
         _SafeStr_8861 = param7;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get width() : int
      {
         return _width;
      }
      
      public function get height() : int
      {
         return _SafeStr_4970;
      }
      
      public function get invert() : Boolean
      {
         return _SafeStr_8861;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_8861 = "_-Pu"
 */
