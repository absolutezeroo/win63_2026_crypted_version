package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import _SafePkg_2008._SafeCls_3308;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events.*;
   import com.sulake.habbo.navigator.HabboNavigator;
   
   public class RoomsTabPageDecorator implements ITabPageDecorator
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_4691:_SafeCls_2308;
      
      private var _SafeStr_7023:Boolean = false;
      
      public function RoomsTabPageDecorator(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function refreshCustomContent(param1:_SafeCls_1828) : void
      {
         var _loc3_:_SafeCls_1828 = param1.getChildByName("rooms_header") as _SafeCls_1828;
         if(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed))
         {
            _SafeStr_4691 = _SafeCls_2308(_loc3_.findChildByName("roomCtgFilter"));
            prepareRoomCategories();
            _SafeStr_4691.addEventListener("WE_SELECTED",onFilterSelected);
         }
         _loc3_.visible = true;
      }
      
      public function prepareRoomCategories() : void
      {
         if(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed))
         {
            return;
         }
         var _loc1_:Array = [_navigator.getText("navigator.navisel.popularrooms"),_navigator.getText("navigator.navisel.highestscore")];
         _SafeStr_7023 = _navigator.context.configuration.getBoolean("navigator.2014.personalized.navigator");
         if(_SafeStr_7023)
         {
            _loc1_.push(_navigator.getText("navigator.navisel.recommendedrooms"));
         }
         for each(var _loc2_ in _navigator.data.visibleCategories)
         {
            _loc1_.push(_loc2_.nodeName);
         }
         _SafeStr_4691.populate(_loc1_);
         _SafeStr_4691.selection = defaultSelection;
      }
      
      private function get defaultSelection() : int
      {
         return _SafeStr_7023 ? 2 : 0;
      }
      
      public function tabSelected() : void
      {
         if(_SafeStr_4691 != null && !_SafeStr_4691.disposed)
         {
            _SafeStr_4691.removeEventListener("WE_SELECTED",onFilterSelected);
            _SafeStr_4691.selection = defaultSelection;
            _SafeStr_4691.addEventListener("WE_SELECTED",onFilterSelected);
         }
      }
      
      public function refreshFooter(param1:_SafeCls_1828) : void
      {
         _navigator.officialRoomEntryManager.refreshAdFooter(param1);
      }
      
      public function navigatorOpenedWhileInTab() : void
      {
         startSearch();
      }
      
      private function onFilterSelected(param1:_SafeCls_1884) : void
      {
         startSearch();
      }
      
      private function startSearch() : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_3308 = null;
         var _loc1_:int = 0;
         var _loc2_:int = _SafeStr_4691 && !_SafeStr_4691.disposed ? _SafeStr_4691.selection : defaultSelection;
         _SafeCls_51.log("Room filter changed: " + _loc2_);
         if(_loc2_ == 0)
         {
            _navigator.mainViewCtrl.startSearch(2,1);
         }
         else if(_loc2_ == 1)
         {
            _navigator.mainViewCtrl.startSearch(2,2);
         }
         else if(_loc2_ == 2 && _SafeStr_7023)
         {
            _navigator.mainViewCtrl.startSearch(2,22);
         }
         else
         {
            _loc3_ = 2;
            if(_SafeStr_7023)
            {
               _loc3_++;
            }
            _loc4_ = _navigator.data.visibleCategories[_loc2_ - _loc3_];
            if(_loc4_ == null)
            {
               _SafeCls_51.log("No fc found: " + _loc2_ + ", " + _navigator.data.visibleCategories.length);
               return;
            }
            _loc1_ = _loc4_.nodeId;
            _SafeCls_51.log("Searching with catId: " + _loc1_);
            _navigator.mainViewCtrl.startSearch(2,1,"" + _loc1_);
         }
         if(_SafeStr_4691 && !_SafeStr_4691.disposed)
         {
            _navigator.trackNavigationDataPoint(_SafeStr_4691.enumerateSelection()[_SafeStr_4691.selection],"category.view");
         }
      }
      
      public function get filterCategory() : String
      {
         return _SafeStr_4691 && !_SafeStr_4691.disposed ? _SafeStr_4691.enumerateSelection()[_SafeStr_4691.selection] : null;
      }
      
      public function setSubSelection(param1:int) : void
      {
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
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_3308 = "_-P2p"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4691 = "_-bS"
 * @identifier _SafeStr_7023 = "_-92E"
 */
