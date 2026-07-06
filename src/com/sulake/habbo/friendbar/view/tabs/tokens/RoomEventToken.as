package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_3113;
   import com.sulake.habbo.friendbar.data._SafeCls_2753;
   
   public class RoomEventToken extends Token
   {
      
      public function RoomEventToken(param1:_SafeCls_2753, param2:_SafeCls_3113)
      {
         super(param2);
         prepare("${friendbar.notify.event}",param2.message,"message_piece_xml","friend_bar_event_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_3113 = "_-67"
 */
