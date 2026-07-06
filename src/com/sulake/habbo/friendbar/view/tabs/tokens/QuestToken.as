package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_3113;
   import com.sulake.habbo.friendbar.data._SafeCls_2753;
   
   public class QuestToken extends Token
   {
      
      public function QuestToken(param1:_SafeCls_2753, param2:_SafeCls_3113)
      {
         super(param2);
         var _loc3_:String = "${quests." + param2.message + ".name}";
         prepare("${friendbar.notify.quest}",_loc3_,"message_piece_xml","friend_bar_event_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_3113 = "_-67"
 */
