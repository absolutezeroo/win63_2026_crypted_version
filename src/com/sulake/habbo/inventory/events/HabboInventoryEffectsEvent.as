package com.sulake.habbo.inventory.events
{
   import flash.events.Event;
   
   public class HabboInventoryEffectsEvent extends Event
   {
      
      public static const _SafeStr_11580:String = "HIEE_EFFECTS_CHANGED";
      
      private var _SafeStr_5175:Array;
      
      public function HabboInventoryEffectsEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5175 = "_-Z4"
 * @identifier _SafeStr_11580 = "_-L1m"
 */
