package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetChangeMottoMessage extends RoomWidgetMessage
   {
      
      public static const CHANGE_MOTTO:String = "RWVM_CHANGE_MOTTO_MESSAGE";
      
      private var _SafeStr_7860:String;
      
      public function RoomWidgetChangeMottoMessage(param1:String)
      {
         super("RWVM_CHANGE_MOTTO_MESSAGE");
         _SafeStr_7860 = param1;
      }
      
      public function get motto() : String
      {
         return _SafeStr_7860;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7860 = "_-i6"
 */
