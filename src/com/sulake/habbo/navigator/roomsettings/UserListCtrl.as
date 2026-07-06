package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_1710._SafeCls_3246;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_2557._SafeCls_3965;
   import _SafePkg_2557._SafeCls_3872;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator._SafeCls_94;
   import com.sulake.habbo.utils._SafeCls_3877;
   
   public class UserListCtrl implements _SafeCls_47
   {
      
      private static const DISPLAY_LIMIT:int = 200;
      
      protected var _navigator:_SafeCls_94;
      
      private var _SafeStr_8696:Boolean;
      
      protected var _SafeStr_8154:int;
      
      public function UserListCtrl(param1:_SafeCls_94, param2:Boolean)
      {
         super();
         _navigator = param1;
         _SafeStr_8696 = param2;
      }
      
      public function dispose() : void
      {
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _navigator == null;
      }
      
      public function refresh(param1:IItemListWindow, param2:Array, param3:String, param4:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Boolean = false;
         var _loc8_:Array = [];
         for each(var _loc7_ in param2)
         {
            if(param3 == "" || _loc7_.userName.toLowerCase().indexOf(param3) > -1)
            {
               _loc8_.push(_loc7_);
            }
            if(_loc8_.length >= 200)
            {
               break;
            }
         }
         param1.autoArrangeItems = false;
         _loc6_ = 0;
         while(true)
         {
            _loc5_ = refreshEntry(param1,_loc6_,_loc8_[_loc6_],param4);
            if(_loc5_)
            {
               break;
            }
            _loc6_++;
         }
         param1.autoArrangeItems = true;
         param1.invalidate();
         _SafeStr_8154 = _loc8_.length;
      }
      
      private function getListEntry(param1:int) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1828 = getRowView();
         var _loc3_:IRegionWindow = IRegionWindow(_loc2_.findChildByName("bg_region"));
         _loc3_.addEventListener("WME_CLICK",onBgMouseClick);
         _loc3_.addEventListener("WME_OVER",onBgMouseOver);
         _loc3_.addEventListener("WME_OUT",onBgMouseOut);
         _SafeCls_3877.setup(_loc2_,onUserInfoMouseClick);
         _loc2_.id = param1;
         return _loc2_;
      }
      
      protected function getRowView() : _SafeCls_1828
      {
         return _SafeCls_1828(_navigator.getXmlWindow(_SafeStr_8696 ? "ros_friend" : "ros_flat_controller"));
      }
      
      protected function getBgColor(param1:int, param2:Boolean) : uint
      {
         return param2 ? 4290173439 : (param1 % 2 != 0 ? 4294967295 : 4293519841);
      }
      
      private function refreshEntry(param1:IItemListWindow, param2:int, param3:_SafeCls_3246, param4:int) : Boolean
      {
         var _loc5_:_SafeCls_1828 = _SafeCls_1828(param1.getListItemAt(param2));
         if(_loc5_ == null)
         {
            if(param3 == null)
            {
               return true;
            }
            _loc5_ = getListEntry(param2);
            param1.addListItem(_loc5_);
         }
         if(param3 != null)
         {
            _loc5_.color = this.getBgColor(param2,param3.userId == param4);
            refreshEntryDetails(_loc5_,param3);
            _loc5_.visible = true;
            _loc5_.height = 20;
         }
         else
         {
            _loc5_.height = 0;
            _loc5_.visible = false;
         }
         return false;
      }
      
      private function refreshEntryDetails(param1:_SafeCls_1828, param2:_SafeCls_3246) : void
      {
         param1.findChildByName("user_name_txt").caption = param2.userName;
         var _loc3_:IRegionWindow = IRegionWindow(param1.findChildByName("bg_region"));
         _loc3_.id = param2.userId;
         param1.findChildByName("user_info_region").id = param2.userId;
         _SafeCls_3877.setUserInfoState(false,param1);
      }
      
      protected function onBgMouseClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:Array = null;
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(param1.target);
         if(_SafeStr_8696)
         {
            _navigator.send(new _SafeCls_3965(_loc3_.id));
         }
         else
         {
            _loc2_ = [];
            _loc2_.push(_loc3_.id);
            _navigator.send(new _SafeCls_3872(_loc2_));
         }
      }
      
      private function onBgMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(param1.target.parent);
         _loc3_.color = getBgColor(-1,true);
         var _loc2_:_SafeCls_1728 = _loc3_.findChildByName("arrow_icon");
         if(_loc2_ != null)
         {
            _loc2_.visible = true;
         }
      }
      
      private function onBgMouseOut(param1:_SafeCls_1884) : void
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(param1.target.parent);
         _loc3_.color = getBgColor(_loc3_.id,false);
         var _loc2_:_SafeCls_1728 = _loc3_.findChildByName("arrow_icon");
         if(_loc2_ != null)
         {
            _loc2_.visible = false;
         }
      }
      
      public function get userCount() : int
      {
         return _SafeStr_8154;
      }
      
      private function onUserInfoMouseClick(param1:_SafeCls_1884) : void
      {
         _navigator.trackGoogle("extendedProfile","navigator_roomSettingsUsersList");
         _navigator.send(new _SafeCls_2154(param1.target.id));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_3246 = "_-S1U"
 * @identifier _SafeCls_3872 = "_-l1"
 * @identifier _SafeCls_3877 = "_-i1G"
 * @identifier _SafeCls_3965 = "_-jX"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafeStr_8154 = "_-91V"
 * @identifier _SafeStr_8696 = "_-c1h"
 */
