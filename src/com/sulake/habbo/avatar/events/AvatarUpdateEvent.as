package com.sulake.habbo.avatar.events
{
   import flash.events.Event;
   
   public class AvatarUpdateEvent extends Event
   {
      
      public static const AVATAR_FIGURE_UPDATED:String = "AVATAR_FIGURE_UPDATED";
      
      private var _SafeStr_5551:String;
      
      public function AvatarUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super("AVATAR_FIGURE_UPDATED",param2,param3);
         _SafeStr_5551 = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5551 = "_-F2b"
 */
