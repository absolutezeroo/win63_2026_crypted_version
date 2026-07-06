package com.sulake.habbo.navigator.mainview.tabpagedecorators
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNavigator;
   
   public class EventsTabPageDecorator implements ITabPageDecorator
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_4691:_SafeCls_2308;
      
      public function EventsTabPageDecorator(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function refreshCustomContent(param1:_SafeCls_1828) : void
      {
         var _loc2_:_SafeCls_1828 = param1.getChildByName("room_ad_header") as _SafeCls_1828;
         if(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed))
         {
            _SafeStr_4691 = _loc2_.getChildByName("roomAdFilter") as _SafeCls_2308;
            prepareFilter();
            _SafeStr_4691.addEventListener("WE_SELECTED",onFilterSelected);
         }
         _loc2_.visible = true;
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
         var _loc2_:_SafeCls_1828 = param1.getChildByName("room_ads_footer") as _SafeCls_1828;
         var _loc3_:_SafeCls_1728 = _loc2_.findChildByName("get_event_but");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onGetEventClick);
         }
         _loc2_.visible = true;
      }
      
      public function navigatorOpenedWhileInTab() : void
      {
         startSearch();
      }
      
      private function prepareFilter() : void
      {
         if(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed))
         {
            return;
         }
         var _loc1_:Array = [];
         _loc1_.push(_navigator.getText("navigator.roomad.topads"));
         _loc1_.push(_navigator.getText("navigator.roomad.newads"));
         _SafeStr_4691.populate(_loc1_);
         _SafeStr_4691.selection = 0;
      }
      
      private function onFilterSelected(param1:_SafeCls_1884) : void
      {
         startSearch();
      }
      
      private function onGetEventClick(param1:_SafeCls_1884) : void
      {
         _navigator.openCatalogRoomAdsPage();
      }
      
      private function startSearch() : void
      {
         var _loc1_:int = 16;
         if(_SafeStr_4691 != null && !_SafeStr_4691.disposed)
         {
            _loc1_ = getSearchType(_SafeStr_4691.selection);
         }
         _navigator.mainViewCtrl.startSearch(1,_loc1_);
      }
      
      private function getSearchType(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return 16;
            case 1:
               return 17;
            default:
               _SafeCls_51.log("Invalid index when searching Room ad search type: " + param1);
               return 0;
         }
      }
      
      public function get filterCategory() : String
      {
         if(_SafeStr_4691 == null || Boolean(_SafeStr_4691.disposed))
         {
            return null;
         }
         return _SafeStr_4691.enumerateSelection()[_SafeStr_4691.selection];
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
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeStr_4691 = "_-bS"
 */
