package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetPresentOpenMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_11709:String = "RWPOM_OPEN_PRESENT";
      
      private var _SafeStr_4841:int;
      
      public function RoomWidgetPresentOpenMessage(param1:String, param2:int)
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
 * @identifier _SafeStr_11709 = "_-J1e"
 */
