package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetUpdateEffectsUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_11165:String = "RWUEUE_UPDATE_EFFECTS";
      
      private var _SafeStr_5175:Array;
      
      public function RoomWidgetUpdateEffectsUpdateEvent(param1:Array = null, param2:Boolean = false, param3:Boolean = false)
      {
         super("RWUEUE_UPDATE_EFFECTS",param2,param3);
         _SafeStr_5175 = param1;
      }
      
      public function get effects() : Array
      {
         return _SafeStr_5175;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5175 = "_-Z4"
 * @identifier _SafeStr_11165 = "_-U3"
 */
