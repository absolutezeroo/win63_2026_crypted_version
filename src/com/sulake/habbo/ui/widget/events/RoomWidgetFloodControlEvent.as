package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetFloodControlEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10577:String = "RWFCE_FLOOD_CONTROL";
      
      private var _SafeStr_8115:int = 0;
      
      public function RoomWidgetFloodControlEvent(param1:int)
      {
         super("RWFCE_FLOOD_CONTROL",false,false);
         _SafeStr_8115 = param1;
      }
      
      public function get seconds() : int
      {
         return _SafeStr_8115;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8115 = "_-u1S"
 * @identifier _SafeStr_10577 = "_-gN"
 */
