package com.sulake.habbo.ui.widget.messages
{
   import com.sulake.habbo.ui.widget.enums.AvatarExpressionEnum;
   
   public class RoomWidgetAvatarExpressionMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10686:String = "RWCM_MESSAGE_AVATAR_EXPRESSION";
      
      private var _SafeStr_6725:AvatarExpressionEnum;
      
      public function RoomWidgetAvatarExpressionMessage(param1:AvatarExpressionEnum)
      {
         super("RWCM_MESSAGE_AVATAR_EXPRESSION");
         _SafeStr_6725 = param1;
      }
      
      public function get animation() : AvatarExpressionEnum
      {
         return _SafeStr_6725;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6725 = "_-T2m"
 * @identifier _SafeStr_10686 = "_-81D"
 */
