package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   
   public class NewUserHelpView extends AvatarContextInfoButtonView
   {
      
      private var _caption:String = "";
      
      public function NewUserHelpView(param1:AvatarInfoWidget)
      {
         super(param1);
         _caption = param1.localization.getLocalization("room.enter.infostand.caption","");
         _SafeStr_8488 = param1.configuration.getInteger("room.enter.infostand.fade.start.delay",5000);
      }
      
      public static function setup(param1:AvatarContextInfoButtonView, param2:int, param3:String, param4:int, param5:int) : void
      {
         AvatarContextInfoButtonView.setup(param1,param2,param3,param4,param5,false);
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         var _loc2_:_SafeCls_1728 = null;
         if(!_SafeStr_4549 || !_SafeStr_4549.assets || !_SafeStr_4549.windowManager)
         {
            return;
         }
         if(!_window)
         {
            _loc1_ = _SafeStr_4549.assets.getAssetByName("new_user_help").content as XML;
            _window = _SafeStr_4549.windowManager.buildFromXML(_loc1_,0) as _SafeCls_1828;
            if(!_window)
            {
               return;
            }
            _loc2_ = _window.findChildByName("help");
            _loc2_.caption = _caption;
            _window.invalidate();
         }
         activeView = _window;
      }
      
      public function get widget() : AvatarInfoWidget
      {
         return _SafeStr_4549 as AvatarInfoWidget;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_8488 = "_-QA"
 */
