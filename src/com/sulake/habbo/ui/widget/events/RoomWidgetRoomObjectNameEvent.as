package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomObjectNameEvent extends RoomWidgetUpdateEvent
   {
      
      public static const OBJECT_NAME:String = "RWONE_TYPE";
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_4689:int;
      
      private var _userName:String;
      
      private var _SafeStr_8226:int;
      
      private var _SafeStr_7722:int;
      
      public function RoomWidgetRoomObjectNameEvent(param1:int, param2:int, param3:String, param4:int, param5:int)
      {
         _SafeStr_5971 = param1;
         _SafeStr_4689 = param2;
         _userName = param3;
         _SafeStr_8226 = param4;
         _SafeStr_7722 = param5;
         super("RWONE_TYPE",false,false);
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get userType() : int
      {
         return _SafeStr_8226;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_8226 = "_-v1w"
 */
