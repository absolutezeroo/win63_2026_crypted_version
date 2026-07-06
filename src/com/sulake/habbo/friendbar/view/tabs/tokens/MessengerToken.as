package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_3113;
   import com.sulake.habbo.friendbar.data._SafeCls_2753;
   
   public class MessengerToken extends Token
   {
      
      public function MessengerToken(param1:_SafeCls_2753, param2:_SafeCls_3113)
      {
         super(param2);
         prepare("${friendbar.notify.messenger}",param2.message,"message_piece_xml","messenger_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_3113 = "_-67"
 */
