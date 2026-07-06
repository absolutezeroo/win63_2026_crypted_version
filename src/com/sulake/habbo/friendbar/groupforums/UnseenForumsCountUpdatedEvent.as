package com.sulake.habbo.friendbar.groupforums
{
   import flash.events.Event;
   
   public class UnseenForumsCountUpdatedEvent extends Event
   {
      
      public static const TYPE:String = "UNSEEN_FORUMS_COUNT";
      
      private var _SafeStr_9005:int;
      
      public function UnseenForumsCountUpdatedEvent(param1:String, param2:int)
      {
         super(param1);
         _SafeStr_9005 = param2;
      }
      
      public function get unseenForumsCount() : int
      {
         return _SafeStr_9005;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9005 = "_-f1U"
 */
