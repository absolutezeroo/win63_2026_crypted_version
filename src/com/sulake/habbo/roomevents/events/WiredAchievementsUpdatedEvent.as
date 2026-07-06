package com.sulake.habbo.roomevents.events
{
   import flash.events.Event;
   
   public class WiredAchievementsUpdatedEvent extends Event
   {
      
      public static const WIRED_ACHIEVEMENTS_UPDATED:String = "WIRED_ACHIEVEMENTS_UPDATED";
      
      private var _SafeStr_6150:Vector.<String>;
      
      public function WiredAchievementsUpdatedEvent(param1:String, param2:Vector.<String>, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         _SafeStr_6150 = param2;
      }
      
      public function get achievements() : Vector.<String>
      {
         return _SafeStr_6150;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6150 = "_-C1c"
 */
