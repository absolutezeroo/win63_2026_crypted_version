package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_3113;
   import com.sulake.habbo.friendbar.data._SafeCls_2753;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public class AchievementToken extends Token
   {
      
      public function AchievementToken(param1:_SafeCls_2753, param2:_SafeCls_3113, param3:_SafeCls_85)
      {
         super(param2);
         var _loc4_:String = param3.getBadgeName(param2.message);
         prepare("${friendbar.notify.achievement}",_loc4_,"message_piece_xml","friend_bar_event_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_3113 = "_-67"
 */
