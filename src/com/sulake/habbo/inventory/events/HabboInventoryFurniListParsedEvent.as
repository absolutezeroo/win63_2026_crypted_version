package com.sulake.habbo.inventory.events
{
   import flash.events.Event;
   
   public class HabboInventoryFurniListParsedEvent extends Event
   {
      
      public static const _SafeStr_10649:String = "HFLPE_FURNI_LIST_PARSED";
      
      private var _SafeStr_4689:String;
      
      public function HabboInventoryFurniListParsedEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super("HFLPE_FURNI_LIST_PARSED");
         _SafeStr_4689 = param1;
      }
      
      public function get category() : String
      {
         return _SafeStr_4689;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_10649 = "_-T1z"
 */
