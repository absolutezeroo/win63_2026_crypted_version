package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetFurniActionMessage extends RoomWidgetMessage
   {
      
      public static const ROTATE:String = "RWFUAM_ROTATE";
      
      public static const MOVE:String = "RWFAM_MOVE";
      
      public static const _SafeStr_11220:String = "RWFAM_PICKUP";
      
      public static const _SafeStr_11744:String = "RWFAM_EJECT";
      
      public static const USE:String = "RWFAM_USE";
      
      public static const SAVE_STUFF_DATA:String = "RWFAM_SAVE_STUFF_DATA";
      
      public static const _SafeStr_10432:String = "RWFAM_WIRED_INSPECT";
      
      private var _SafeStr_6628:int = 0;
      
      private var _SafeStr_9486:int = 0;
      
      private var _offerId:int;
      
      private var _SafeStr_9305:String;
      
      public function RoomWidgetFurniActionMessage(param1:String, param2:int, param3:int, param4:int = -1, param5:String = null)
      {
         super(param1);
         _SafeStr_6628 = param2;
         _SafeStr_9486 = param3;
         _offerId = param4;
         _SafeStr_9305 = param5;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_6628;
      }
      
      public function get furniCategory() : int
      {
         return _SafeStr_9486;
      }
      
      public function get objectData() : String
      {
         return _SafeStr_9305;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_9305 = "_-Q2i"
 * @identifier _SafeStr_9486 = "_-Th"
 * @identifier _SafeStr_10432 = "_-H2M"
 * @identifier _SafeStr_11220 = "_-o1Z"
 * @identifier _SafeStr_11744 = "_-913"
 */
