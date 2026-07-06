package com.sulake.habbo.friendbar.events
{
   import flash.events.Event;
   
   public class FindFriendsNotificationEvent extends Event
   {
      
      public static const TYPE:String = "FIND_FRIENDS_RESULT";
      
      private var _SafeStr_7256:Boolean;
      
      public function FindFriendsNotificationEvent(param1:Boolean)
      {
         _SafeStr_7256 = param1;
         super("FIND_FRIENDS_RESULT");
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7256 = "_-xp"
 */
