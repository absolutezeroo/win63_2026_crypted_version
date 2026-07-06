package com.sulake.habbo.ui.widget.avatarinfo
{
   public class UserNameView extends AvatarContextInfoView
   {
      
      public static const DEFAULT_BG_COLOR:uint = 4288528218;
      
      public static const DEFAULT_FADE_DELAY_MS:int = 8000;
      
      private var _SafeStr_4841:int;
      
      private var _isGameRoomMode:Boolean;
      
      public function UserNameView(param1:AvatarInfoWidget, param2:Boolean = false)
      {
         super(param1);
         _isGameRoomMode = param2;
      }
      
      public static function setup(param1:UserNameView, param2:int, param3:String, param4:int, param5:int, param6:int, param7:uint = 4288528218, param8:int = 8000, param9:Boolean = false) : void
      {
         param1._SafeStr_4841 = param6;
         param1._SafeStr_8488 = param8;
         AvatarContextInfoView.setup(param1,param2,param3,param4,param5,false,param9);
         param1._window.color = param7;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get isGameRoomMode() : Boolean
      {
         return _isGameRoomMode;
      }
      
      override public function get maximumBlend() : Number
      {
         if(_isGameRoomMode)
         {
            return 0.75;
         }
         return super.maximumBlend;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_8488 = "_-QA"
 */
