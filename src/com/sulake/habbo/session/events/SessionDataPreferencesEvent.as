package com.sulake.habbo.session.events
{
   import flash.events.Event;
   
   public class SessionDataPreferencesEvent extends Event
   {
      
      public static const _SafeStr_10306:String = "APUE_UPDATED";
      
      private var _SafeStr_5274:int;
      
      public function SessionDataPreferencesEvent(param1:int, param2:Boolean = false, param3:Boolean = false)
      {
         _SafeStr_5274 = param1;
         super("APUE_UPDATED",param2,param3);
      }
      
      public function get uiFlags() : int
      {
         return _SafeStr_5274;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5274 = "_-i1g"
 * @identifier _SafeStr_10306 = "_-L2j"
 */
