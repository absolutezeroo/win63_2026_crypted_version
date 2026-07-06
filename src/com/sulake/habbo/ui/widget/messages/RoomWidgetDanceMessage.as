package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetDanceMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10711:String = "RWCM_MESSAGE_DANCE";
      
      public static const _SafeStr_11412:int = 0;
      
      public static const _SafeStr_10129:Array = [2,3,4];
      
      private var _style:int = 0;
      
      public function RoomWidgetDanceMessage(param1:int)
      {
         super("RWCM_MESSAGE_DANCE");
         _style = param1;
      }
      
      public function get style() : int
      {
         return _style;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_10129 = "_-a2Q"
 * @identifier _SafeStr_10711 = "_-F2m"
 * @identifier _SafeStr_11412 = "_-c1"
 */
