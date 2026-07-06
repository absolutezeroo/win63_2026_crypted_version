package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPresentEvent extends RoomSessionEvent
   {
      
      public static const ROOM_SESSION_PRESENT_OPENED:String = "RSPE_PRESENT_OPENED";
      
      private var _SafeStr_5613:int = 0;
      
      private var _SafeStr_5296:String = "";
      
      private var _productCode:String;
      
      private var _SafeStr_4731:int = 0;
      
      private var _SafeStr_5481:String = "";
      
      private var _placedInRoom:Boolean;
      
      private var _petFigureString:String;
      
      public function RoomSessionPresentEvent(param1:String, param2:IRoomSession, param3:int, param4:String, param5:String, param6:int, param7:String, param8:Boolean, param9:String, param10:Boolean = false, param11:Boolean = false)
      {
         super(param1,param2,param10,param11);
         _SafeStr_5613 = param3;
         _SafeStr_5296 = param4;
         _productCode = param5;
         _SafeStr_4731 = param6;
         _SafeStr_5481 = param7;
         _placedInRoom = param8;
         _petFigureString = param9;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_5296;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get placedItemId() : int
      {
         return _SafeStr_4731;
      }
      
      public function get placedInRoom() : Boolean
      {
         return _placedInRoom;
      }
      
      public function get placedItemType() : String
      {
         return _SafeStr_5481;
      }
      
      public function get petFigureString() : String
      {
         return _petFigureString;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4731 = "_-ks"
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_5481 = "_-71x"
 * @identifier _SafeStr_5613 = "_-P2z"
 */
