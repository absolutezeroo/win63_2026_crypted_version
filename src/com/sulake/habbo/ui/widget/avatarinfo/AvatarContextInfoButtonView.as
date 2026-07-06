package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.friendlist._SafeCls_2095;
   import com.sulake.habbo.ui.widget.contextmenu.ButtonMenuView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_1870;
   import flash.geom.Rectangle;
   
   public class AvatarContextInfoButtonView extends ButtonMenuView
   {
      
      protected var _SafeStr_5971:int;
      
      protected var _userName:String;
      
      protected var _SafeStr_8226:int;
      
      protected var _SafeStr_7952:Boolean;
      
      protected var _SafeStr_7722:int;
      
      protected var _SafeStr_5421:Boolean;
      
      public function AvatarContextInfoButtonView(param1:_SafeCls_1870)
      {
         super(param1);
      }
      
      public static function setup(param1:AvatarContextInfoButtonView, param2:int, param3:String, param4:int, param5:int, param6:Boolean = false, param7:Boolean = false, param8:Boolean = false) : void
      {
         param1._SafeStr_5971 = param2;
         param1._userName = param3;
         param1._SafeStr_8226 = param5;
         param1._SafeStr_7722 = param4;
         param1._SafeStr_7952 = param6;
         param1._SafeStr_4773 = param7;
         param1._SafeStr_5421 = param8;
         setupContext(param1);
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userType() : int
      {
         return _SafeStr_8226;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_7952;
      }
      
      public function get isBlocked() : Boolean
      {
         return isBlocked;
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         var _loc3_:_SafeCls_1728 = null;
         if(!_SafeStr_4549 || !_SafeStr_4549.assets || !_SafeStr_4549.windowManager)
         {
            return;
         }
         if(!_window)
         {
            _loc1_ = _SafeStr_4549.assets.getAssetByName("avatar_info_widget").content as XML;
            _window = _SafeStr_4549.windowManager.buildFromXML(_loc1_,0) as _SafeCls_1828;
            if(!_window)
            {
               return;
            }
         }
         var _loc2_:ITextWindow = _window.findChildByName("name") as ITextWindow;
         if(_SafeStr_5421)
         {
            _loc2_.italic = true;
            _loc2_.caption = "${infostand.blocked_user}";
         }
         else
         {
            _loc2_.italic = false;
            _window.findChildByName("name").caption = _userName;
         }
         updateRelationshipStatus();
         if(!_SafeStr_7952)
         {
            _window.findChildByName("change_name_container").visible = false;
            _window.height = 39;
         }
         else
         {
            _loc3_ = _window.findChildByName("change_name_container");
            _loc3_.visible = true;
            _window.height = 39 + _loc3_.height;
            addMouseClickListener(_window.findChildByName("change_name_container"),clickHandler);
         }
         activeView = _window;
      }
      
      override protected function getOffset(param1:Rectangle) : int
      {
         var _loc2_:int = -_SafeStr_4651.height;
         if(_SafeStr_8226 == 1 || _SafeStr_8226 == 3 || _SafeStr_8226 == 4)
         {
            _loc2_ += param1.height > 50 ? 25 : 0;
         }
         else
         {
            _loc2_ -= 4;
         }
         return _loc2_;
      }
      
      protected function updateRelationshipStatus() : void
      {
         var _loc1_:IStaticBitmapWrapperWindow = null;
         if(_SafeStr_4549 && _SafeStr_4549.friendList)
         {
            _loc1_ = IStaticBitmapWrapperWindow(_window.findChildByName("relationship_status"));
            _loc1_.assetUri = "relationship_status_" + _SafeCls_2095.statusAsString(_SafeStr_4549.friendList.getRelationshipStatus(userId));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1870 = "_-GU"
 * @identifier _SafeCls_2095 = "_-R6"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4651 = "_-IY"
 * @identifier _SafeStr_4773 = "_-Qw"
 * @identifier _SafeStr_5421 = "_-B2K"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7952 = "_-522"
 * @identifier _SafeStr_8226 = "_-v1w"
 */
