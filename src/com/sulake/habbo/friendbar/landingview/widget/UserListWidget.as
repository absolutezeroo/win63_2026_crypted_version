package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_1976._SafeCls_4503;
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class UserListWidget implements ILandingViewWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_1828;
      
      private var _popup:_SafeCls_1828;
      
      private var _SafeStr_10033:int = 150;
      
      private var _SafeStr_6335:Array = [0,10,5,0,5,10,0,10,5,10];
      
      private var _SafeStr_6973:Array = [];
      
      private var _SafeStr_9444:Array = [2,4,2,2,4,2,2,2,4,2];
      
      public function UserListWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function get container() : _SafeCls_1728
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
         if(_popup != null)
         {
            _popup.dispose();
            _popup = null;
         }
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_1828(_landingView.getXmlWindow("user_list"));
         registerMessageListeners();
      }
      
      public function refresh() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function refreshContent() : void
      {
         if(users == null)
         {
            _container.visible = false;
            return;
         }
         _container.visible = true;
         refreshList();
         backToDefaultPopup();
      }
      
      private function refreshList() : void
      {
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_1828 = null;
         var _loc1_:_SafeCls_4503 = null;
         var _loc3_:_SafeCls_2270 = null;
         var _loc4_:_SafeCls_2592 = null;
         var _loc2_:int = _SafeStr_10033;
         _loc5_ = 0;
         while(_loc5_ < 10)
         {
            _loc6_ = getAvatarContainer(_loc5_);
            if(_loc6_ == null)
            {
               _loc6_ = createAvatarContainer(_loc5_);
               _container.addChild(_loc6_);
               _loc6_.x = _loc2_;
               _loc2_ += _loc6_.width;
            }
            _loc1_ = users[_loc5_];
            _loc6_.visible = _loc1_ != null;
            if(_loc1_)
            {
               _loc3_ = _SafeCls_2270(_loc6_.findChildByName("avatar_image_widget"));
               _loc4_ = _SafeCls_2592(_loc3_.widget);
               _loc4_.figure = _loc1_.figure;
            }
            _loc5_++;
         }
      }
      
      private function getAvatarContainer(param1:int) : _SafeCls_1828
      {
         return _SafeCls_1828(_container.getChildByID(param1));
      }
      
      private function createAvatarContainer(param1:int) : _SafeCls_1828
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_landingView.getXmlWindow("user_entry"));
         setupVariation(_loc3_,param1);
         _loc3_.procedure = onEntry;
         _loc3_.id = param1;
         if(_SafeStr_6973.length > param1)
         {
            _loc3_.width = _SafeStr_6973[param1];
         }
         var _loc2_:_SafeCls_1728 = _loc3_.findChildByName("extra_link_region");
         _loc2_.visible = hasExtraLink();
         _loc2_.procedure = onExtraLink;
         _loc2_.id = param1;
         return _loc3_;
      }
      
      private function setupVariation(param1:_SafeCls_1828, param2:int) : void
      {
         var _loc3_:_SafeCls_2270 = _SafeCls_2270(param1.findChildByName("avatar_image_widget"));
         var _loc4_:_SafeCls_2592 = _SafeCls_2592(_loc3_.widget);
         param1.y += _SafeStr_6335[param2] + 70;
         if(_SafeStr_6335[param2] < 0)
         {
            param1.height += -_SafeStr_6335[param2];
         }
         _loc4_.direction = _SafeStr_9444[param2];
         param1.findChildByName("extra_link_region").y = param1.findChildByName("extra_link_region").y - _SafeStr_6335[param2];
      }
      
      private function getEntry(param1:_SafeCls_1728) : _SafeCls_4503
      {
         var _loc2_:int = param1.id;
         return users[_loc2_];
      }
      
      private function onEntry(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_4503 = getEntry(param2);
         if(_loc3_ == null)
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            _landingView.send(new _SafeCls_2154(_loc3_.userId));
         }
         else if(param1.type == "WME_OVER")
         {
            showPopup(_loc3_,param2);
         }
         else if(param1.type == "WME_OUT")
         {
            backToDefaultPopup();
         }
      }
      
      private function onExtraLink(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_4503 = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = getEntry(param2);
            if(_loc3_ == null)
            {
               return;
            }
            extraLinkClicked(_loc3_);
         }
         else
         {
            onEntry(param1,param2.parent);
         }
      }
      
      private function showPopup(param1:_SafeCls_4503, param2:_SafeCls_1728) : void
      {
         if(_popup == null)
         {
            _popup = _SafeCls_1828(_landingView.getXmlWindow(getPopupXml()));
            _container.addChild(_popup);
         }
         refreshPopup(param1,_popup);
         _popup.y = Math.max(0,79 - _popup.height);
         _popup.x = param2.x + (param2.width - _popup.width) / 2;
         _popup.visible = true;
      }
      
      private function backToDefaultPopup() : void
      {
         if(users.length > 0)
         {
            showPopup(users[0],_container.getChildByID(0));
         }
         else if(_popup != null)
         {
            _popup.visible = false;
         }
      }
      
      protected function get landingView() : HabboLandingView
      {
         return _landingView;
      }
      
      protected function getText(param1:String) : String
      {
         return "${" + param1 + "}";
      }
      
      protected function registerMessageListeners() : void
      {
      }
      
      protected function get users() : Array
      {
         return null;
      }
      
      protected function refreshPopup(param1:_SafeCls_4503, param2:_SafeCls_1828) : void
      {
      }
      
      protected function getPopupXml() : String
      {
         return null;
      }
      
      protected function hasExtraLink() : Boolean
      {
         return false;
      }
      
      protected function extraLinkClicked(param1:_SafeCls_4503) : void
      {
      }
      
      protected function set avatarOffsetsY(param1:Array) : void
      {
         _SafeStr_6335 = param1;
      }
      
      protected function set avatarContainerWidths(param1:Array) : void
      {
         _SafeStr_6973 = param1;
      }
      
      public function set startOffset(param1:int) : void
      {
         _SafeStr_10033 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_4503 = "_-c1R"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_6335 = "_-x1H"
 * @identifier _SafeStr_6973 = "_-L1b"
 * @identifier _SafeStr_9444 = "_-d1n"
 * @identifier _SafeStr_10033 = "_-rY"
 */
