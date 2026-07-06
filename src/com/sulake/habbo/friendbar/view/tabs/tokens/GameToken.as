package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.habbo.friendbar.data._SafeCls_3113;
   import com.sulake.habbo.friendbar.data._SafeCls_2753;
   
   public class GameToken extends Token
   {
      
      public function GameToken(param1:_SafeCls_2753, param2:_SafeCls_3113)
      {
         super(param2);
         var _loc3_:String = param2.message;
         var _loc4_:String = "${gamecenter." + _loc3_ + ".name}";
         prepare("${friendbar.notify.game}",_loc4_,"message_piece_xml","game_center_snowball_notification_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_3113 = "_-67"
 */
