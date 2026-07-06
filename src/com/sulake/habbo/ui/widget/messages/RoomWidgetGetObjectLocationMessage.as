package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetGetObjectLocationMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10568:String = "RWGOI_MESSAGE_GET_OBJECT_LOCATION";
      
      public static const _SafeStr_11363:String = "RWGOI_MESSAGE_GET_GAME_OBJECT_LOCATION";
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_6938:int;
      
      public function RoomWidgetGetObjectLocationMessage(param1:String, param2:int, param3:int)
      {
         super(param1);
         _SafeStr_4841 = param2;
         _SafeStr_6938 = param3;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get objectType() : int
      {
         return _SafeStr_6938;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_6938 = "_-a1k"
 * @identifier _SafeStr_10568 = "_-nz"
 * @identifier _SafeStr_11363 = "_-Bs"
 */
