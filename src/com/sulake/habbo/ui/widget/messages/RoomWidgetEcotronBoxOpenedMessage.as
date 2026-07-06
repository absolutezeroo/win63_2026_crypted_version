package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetEcotronBoxOpenedMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_11231:String = "RWEBOM_ECOTRONBOX_OPENED";
      
      private var _SafeStr_5296:String;
      
      private var _SafeStr_5613:int;
      
      public function RoomWidgetEcotronBoxOpenedMessage(param1:String, param2:String, param3:int)
      {
         super(param1);
         _SafeStr_5296 = param2;
         _SafeStr_5613 = param3;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_5296;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_5613 = "_-P2z"
 * @identifier _SafeStr_11231 = "_-aV"
 */
