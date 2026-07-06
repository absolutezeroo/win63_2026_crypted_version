package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetStickieSendUpdateMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10719:String = "RWSUM_STICKIE_SEND_UPDATE";
      
      public static const _SafeStr_11078:String = "RWSUM_STICKIE_SEND_DELETE";
      
      private var _SafeStr_4841:int;
      
      private var _text:String;
      
      private var _SafeStr_5209:String;
      
      public function RoomWidgetStickieSendUpdateMessage(param1:String, param2:int, param3:String = "", param4:String = "")
      {
         super(param1);
         _SafeStr_4841 = param2;
         _text = param3;
         _SafeStr_5209 = param4;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get colorHex() : String
      {
         return _SafeStr_5209;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5209 = "_-OM"
 * @identifier _SafeStr_10719 = "_-Q1q"
 * @identifier _SafeStr_11078 = "_-W2a"
 */
