package com.sulake.habbo.friendbar.events
{
   import com.sulake.habbo.friendbar.data._SafeCls_3113;
   import flash.events.Event;
   
   public class NotificationEvent extends Event
   {
      
      public static const FRIEND_NOTIFICATION_EVENT:String = "FBE_NOTIFICATION_EVENT";
      
      public var friendId:int;
      
      public var notification:_SafeCls_3113;
      
      public function NotificationEvent(param1:int, param2:_SafeCls_3113)
      {
         super("FBE_NOTIFICATION_EVENT");
         this.friendId = param1;
         this.notification = param2;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3113 = "_-67"
 */
