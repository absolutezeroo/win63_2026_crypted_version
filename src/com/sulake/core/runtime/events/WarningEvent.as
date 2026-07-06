package com.sulake.core.runtime.events
{
   import flash.events.Event;
   
   public class WarningEvent extends Event
   {
      
      protected var _SafeStr_5626:String;
      
      public function WarningEvent(param1:String, param2:String)
      {
         _SafeStr_5626 = param2 == null ? "undefined" : param2;
         super(param1);
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5626 = "_-oI"
 */
