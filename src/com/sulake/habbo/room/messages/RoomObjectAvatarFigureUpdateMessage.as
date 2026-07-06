package com.sulake.habbo.room.messages
{
   public class RoomObjectAvatarFigureUpdateMessage extends RoomObjectUpdateStateMessage
   {
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_8937:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_8830:Boolean;
      
      public function RoomObjectAvatarFigureUpdateMessage(param1:String, param2:String = null, param3:String = null, param4:Boolean = false)
      {
         super();
         _SafeStr_5551 = param1;
         _SafeStr_4645 = param2;
         _SafeStr_8937 = param3;
         _SafeStr_8830 = param4;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get race() : String
      {
         return _SafeStr_8937;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_8830;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_8830 = "_-V1L"
 * @identifier _SafeStr_8937 = "_-Q2G"
 */
