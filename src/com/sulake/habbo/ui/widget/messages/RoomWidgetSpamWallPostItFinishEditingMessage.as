package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetSpamWallPostItFinishEditingMessage extends RoomWidgetMessage
   {
      
      public static const SEND_POSTIT_DATA:String = "RWSWPFEE_SEND_POSTIT_DATA";
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_5184:String;
      
      private var _text:String;
      
      private var _SafeStr_5209:String;
      
      public function RoomWidgetSpamWallPostItFinishEditingMessage(param1:String, param2:int, param3:String, param4:String, param5:String)
      {
         super(param1);
         _SafeStr_4841 = param2;
         _SafeStr_5184 = param3;
         _text = param4;
         _SafeStr_5209 = param5;
      }
      
      public function get location() : String
      {
         return _SafeStr_5184;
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
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_5209 = "_-OM"
 */
