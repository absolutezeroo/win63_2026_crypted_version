package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRentableBotForceOpenContextMenuEvent extends RoomWidgetUpdateEvent
   {
      
      public static const OPEN:String = "RWRBFOCME_OPEN";
      
      private var _SafeStr_6226:int;
      
      public function RoomWidgetRentableBotForceOpenContextMenuEvent(param1:int)
      {
         _SafeStr_6226 = param1;
         super("RWRBFOCME_OPEN");
      }
      
      public function get botId() : int
      {
         return _SafeStr_6226;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6226 = "_-E1N"
 */
