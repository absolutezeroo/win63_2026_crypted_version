package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetEcotronBoxOpenMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_11668:String = "RWEBOM_OPEN_ECOTRONBOX";
      
      private var _SafeStr_4841:int;
      
      public function RoomWidgetEcotronBoxOpenMessage(param1:String, param2:int)
      {
         super(param1);
         _SafeStr_4841 = param2;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_11668 = "_-71X"
 */
