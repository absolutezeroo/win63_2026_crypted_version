package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import _SafePkg_1804._SafeCls_3350;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.navigator.HabboNavigator;
   
   public class MyRoomsTabPageDecorator implements ITabPageDecorator
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_4691:_SafeCls_2308;
      
      private const SUB_ITEMS:Array = [[5,"navigator.navisel.myrooms"],[4,"navigator.navisel.wherearemyfriends"],[3,"navigator.navisel.myfriendsrooms"],[18,"navigator.navisel.roomswithrights"],[19,"navigator.navisel.mygroups"],[6,"navigator.navisel.myfavourites"],[7,"navigator.navisel.visitedrooms"],[23,""]];
      
      public function MyRoomsTabPageDecorator(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function refreshCustomContent(param1:_SafeCls_1828) : void
      {
         var _loc3_:_SafeCls_1828 = param1.getChildByName("me_header") as _SafeCls_1828;
         if(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed))
         {
            _SafeStr_4691 = _SafeCls_2308(_loc3_.findChildByName("meSubNavi"));
            prepareSubNavi();
            _SafeStr_4691.addEventListener("WE_SELECTED",onFilterSelected);
         }
         _loc3_.visible = true;
      }
      
      public function tabSelected() : void
      {
         if(_SafeStr_4691 != null && !_SafeStr_4691.disposed)
         {
            _SafeStr_4691.removeEventListener("WE_SELECTED",onFilterSelected);
            _SafeStr_4691.selection = 0;
            _SafeStr_4691.addEventListener("WE_SELECTED",onFilterSelected);
         }
      }
      
      public function refreshFooter(param1:_SafeCls_1828) : void
      {
         var _loc2_:_SafeCls_1828 = param1.getChildByName("me_footer") as _SafeCls_1828;
         var _loc3_:_SafeCls_1728 = _loc2_.findChildByName("create_room_but");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onCreateRoomClick);
         }
         _navigator.refreshButton(_loc2_,"create_room",true,null,0);
         _loc2_.visible = true;
      }
      
      public function navigatorOpenedWhileInTab() : void
      {
         startSearch();
      }
      
      private function onCreateRoomClick(param1:_SafeCls_1884) : void
      {
         _navigator.send(new _SafeCls_3350());
      }
      
      private function prepareSubNavi() : void
      {
         if(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed))
         {
            return;
         }
         var _loc2_:Array = [];
         for each(var _loc1_ in SUB_ITEMS)
         {
            _loc2_.push(_navigator.getText(_loc1_[1]));
         }
         _SafeStr_4691.populate(_loc2_);
         _SafeStr_4691.selection = 0;
      }
      
      private function onFilterSelected(param1:_SafeCls_1884) : void
      {
         startSearch();
         var _loc2_:_SafeCls_1728 = param1.target;
         if(_loc2_ is _SafeCls_2308)
         {
            _navigator.trackNavigationDataPoint(_SafeCls_2308(_loc2_).enumerateSelection()[_SafeCls_2308(_loc2_).selection],"category.view");
         }
      }
      
      private function startSearch() : void
      {
         var _loc1_:int = int(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed) ? 0 : _SafeStr_4691.selection);
         _navigator.mainViewCtrl.startSearch(3,getSearchTypeForIndex(_loc1_));
      }
      
      private function getSearchTypeForIndex(param1:int) : int
      {
         if(param1 <= SUB_ITEMS.length)
         {
            return SUB_ITEMS[param1][0];
         }
         return SUB_ITEMS[0][0];
      }
      
      public function get filterCategory() : String
      {
         return _SafeStr_4691 && !_SafeStr_4691.disposed ? _SafeStr_4691.enumerateSelection()[_SafeStr_4691.selection] : null;
      }
      
      public function setSubSelection(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         if(!_SafeStr_4691 || Boolean(_SafeStr_4691.disposed))
         {
            return;
         }
         var _loc4_:int = _SafeStr_4691.numMenuItems;
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = SUB_ITEMS[_loc3_];
            if(_loc2_[0] == param1)
            {
               _SafeStr_4691.selection = _loc3_;
               return;
            }
            _loc3_++;
         }
         _SafeStr_4691.selection = 0;
      }
      
      public function processSearchParam(param1:String) : String
      {
         return param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_3350 = "_-129"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafeStr_4691 = "_-bS"
 */
