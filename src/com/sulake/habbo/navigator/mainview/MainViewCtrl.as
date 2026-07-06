package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_2008._SafeCls_2307;
   import _SafePkg_1804._SafeCls_3148;
   import _SafePkg_1804._SafeCls_3389;
   import _SafePkg_1804._SafeCls_2495;
   import _SafePkg_1804._SafeCls_3318;
   import _SafePkg_1804._SafeCls_3282;
   import _SafePkg_1804._SafeCls_3123;
   import _SafePkg_1804._SafeCls_3530;
   import _SafePkg_1804._SafeCls_3322;
   import _SafePkg_1804._SafeCls_2594;
   import _SafePkg_1804._SafeCls_3351;
   import _SafePkg_1804._SafeCls_3554;
   import _SafePkg_1804._SafeCls_2445;
   import _SafePkg_1804._SafeCls_3994;
   import _SafePkg_1804._SafeCls_3142;
   import _SafePkg_1804._SafeCls_2804;
   import _SafePkg_1804._SafeCls_3751;
   import _SafePkg_1804._SafeCls_3513;
   import _SafePkg_1804._SafeCls_3386;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.IViewCtrl;
   import com.sulake.habbo.navigator.TextSearchInputs;
   import com.sulake.habbo.navigator.Util;
   import com.sulake.habbo.navigator.domain.Tab;
   import com.sulake.habbo.utils.WindowToggle;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class MainViewCtrl implements ITransitionalMainViewCtrl, _SafeCls_64, _SafeCls_47
   {
      
      public static const SEARCHMSG_SEARCH:int = 1;
      
      public static const _SafeStr_11125:int = 2;
      
      public static const SEARCHMSG_OFFICIALROOMS:int = 4;
      
      public static const _SafeStr_10702:int = 5;
      
      private static const BLEND_STAGE_BLENDING_OUT:int = 1;
      
      private static const BLEND_STAGE_LOADING:int = 2;
      
      private static const BLEND_STAGE_REFRESHING:int = 3;
      
      private static const BLEND_STAGE_BLENDING_IN:int = 4;
      
      private static const SCROLLBAR_WIDTH:int = 22;
      
      private static const PANIC_BUTTON_HEIGHT:int = 60;
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_4565:_SafeCls_2110;
      
      private var _content:_SafeCls_1828;
      
      private var _SafeStr_4955:_SafeCls_1828;
      
      private var _SafeStr_5068:_SafeCls_1828;
      
      private var _SafeStr_4912:_SafeCls_1828;
      
      private var _SafeStr_6087:PopularTagsListCtrl;
      
      private var _guestRooms:GuestRoomListCtrl;
      
      private var _officialRooms:OfficialRoomListCtrl;
      
      private var _SafeStr_5993:RoomAdListCtrl;
      
      private var _SafeStr_8760:CategoryListCtrl;
      
      private var _tabContext:ITabContextWindow;
      
      private var _SafeStr_7818:Boolean;
      
      private var _SafeStr_5596:int;
      
      private var _SafeStr_7749:Boolean = true;
      
      private var _SafeStr_7721:int = 0;
      
      private var _loadingText:_SafeCls_1728;
      
      private var _SafeStr_8261:int = 0;
      
      private var _SafeStr_4880:TextSearchInputs;
      
      private var _SafeStr_5526:Timer;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5307:WindowToggle;
      
      private var _SafeStr_8640:Boolean = false;
      
      private const DEFAULT_VIEW_LOCATION:Point = new Point(100,10);
      
      public function MainViewCtrl(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         _SafeStr_6087 = new PopularTagsListCtrl(_navigator);
         _guestRooms = new GuestRoomListCtrl(_navigator,0,false);
         _officialRooms = new OfficialRoomListCtrl(_navigator);
         _SafeStr_5993 = new RoomAdListCtrl(_navigator,0,false);
         _SafeStr_8760 = new CategoryListCtrl(_navigator);
         _SafeStr_5526 = new Timer(300,1);
         _SafeStr_5526.addEventListener("timer",onResizeTimer);
      }
      
      private static function refreshScrollbar(param1:IViewCtrl, param2:Boolean) : void
      {
         var _loc4_:IItemListWindow = null;
         var _loc5_:_SafeCls_1728 = null;
         if(param1.content == null || !param1.content.visible)
         {
            return;
         }
         _loc4_ = IItemListWindow(param1.content.findChildByName("item_list"));
         _loc5_ = param1.content.findChildByName("scroller");
         var _loc3_:Boolean = _loc4_.scrollableRegion.height > _loc4_.height;
         if(_loc5_.visible)
         {
            if(!_loc3_)
            {
               _loc5_.visible = false;
               _loc4_.width += 22;
            }
         }
         else if(_loc3_)
         {
            _loc5_.visible = true;
            _loc4_.width -= 22;
         }
      }
      
      public static function stretchNewEntryIfNeeded(param1:IViewCtrl, param2:_SafeCls_1828) : void
      {
         var _loc3_:_SafeCls_1728 = param1.content.findChildByName("scroller");
         if(_loc3_ == null || _loc3_.visible)
         {
            return;
         }
         param2.width += 22;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function onNavigatorToolBarIconClick() : void
      {
         if(!_SafeStr_4565)
         {
            reloadData();
            return;
         }
         if(!_SafeStr_5307 || _SafeStr_5307.disposed)
         {
            _SafeStr_5307 = new WindowToggle(_SafeStr_4565,_SafeStr_4565.desktop,reloadData,close);
         }
         _SafeStr_5307.toggle();
      }
      
      private function reloadData() : void
      {
         var _loc1_:Tab = _navigator.tabs.getSelected();
         _loc1_.tabPageDecorator.navigatorOpenedWhileInTab();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _navigator = null;
            if(_SafeStr_4565)
            {
               _SafeStr_4565.dispose();
               _SafeStr_4565 = null;
            }
            if(_SafeStr_5307)
            {
               _SafeStr_5307.dispose();
               _SafeStr_5307 = null;
            }
            if(_content)
            {
               _content.dispose();
               _content = null;
            }
            if(_SafeStr_5526)
            {
               _SafeStr_5526.removeEventListener("timer",onResizeTimer);
               _SafeStr_5526.reset();
               _SafeStr_5526 = null;
            }
            if(_SafeStr_6087)
            {
               _SafeStr_6087.dispose();
               _SafeStr_6087 = null;
            }
            if(_guestRooms)
            {
               _guestRooms.dispose();
               _guestRooms = null;
            }
            if(_officialRooms)
            {
               _officialRooms.dispose();
               _officialRooms = null;
            }
            if(_SafeStr_5993)
            {
               _SafeStr_5993.dispose();
               _SafeStr_5993 = null;
            }
            if(_SafeStr_4880)
            {
               _SafeStr_4880.dispose();
               _SafeStr_4880 = null;
            }
         }
      }
      
      public function open() : void
      {
         if(_SafeStr_4565 == null)
         {
            prepare();
         }
         refresh();
         _SafeStr_4565.visible = true;
         _SafeStr_4565.y = Math.max(_SafeStr_4565.y,60);
         _SafeStr_4565.activate();
      }
      
      public function isOpen() : Boolean
      {
         return _SafeStr_4565 != null && Boolean(_SafeStr_4565.visible);
      }
      
      public function close() : void
      {
         if(_SafeStr_4565 != null)
         {
            if(_SafeStr_4880)
            {
               _SafeStr_4880.dispose();
               _SafeStr_4880 = null;
            }
            if(_SafeStr_5307)
            {
               _SafeStr_5307.dispose();
               _SafeStr_5307 = null;
            }
            _SafeStr_4565.dispose();
            _SafeStr_4565 = null;
            _tabContext = null;
            _content = null;
            _SafeStr_4955 = null;
            _SafeStr_4912 = null;
            _SafeStr_5068 = null;
            _loadingText = null;
            _SafeStr_6087.content = null;
            _guestRooms.content = null;
            _officialRooms.content = null;
            _SafeStr_8760.content = null;
            _SafeStr_5993.content = null;
            _SafeStr_8261 = 0;
         }
      }
      
      public function get mainWindow() : _SafeCls_2110
      {
         return _SafeStr_4565;
      }
      
      private function prepare() : void
      {
         var _loc4_:Array = null;
         var _loc7_:ITabButtonWindow = null;
         var _loc5_:ITabButtonWindow = null;
         var _loc2_:Boolean = _navigator.getBoolean("eventinfo.enabled");
         _SafeStr_4565 = _SafeCls_2110(_navigator.getXmlWindow("grs_main_window_new"));
         _tabContext = ITabContextWindow(_SafeStr_4565.findChildByName("tab_context"));
         _content = _SafeCls_1828(_SafeStr_4565.findChildByName("tab_content"));
         _SafeStr_4955 = _SafeCls_1828(_SafeStr_4565.findChildByName("custom_content"));
         _SafeStr_4912 = _SafeCls_1828(_SafeStr_4565.findChildByName("list_content"));
         _SafeStr_5068 = _SafeCls_1828(_SafeStr_4565.findChildByName("custom_footer"));
         _loadingText = _SafeStr_4565.findChildByName("loading_text");
         var _loc3_:_SafeCls_1728 = _SafeStr_4565.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onWindowClose);
         }
         _SafeStr_4565.addEventListener("WE_RESIZED",onWindowResized);
         if(!_loc2_ || !_SafeStr_8640)
         {
            _loc4_ = [];
            while(_tabContext.numTabItems > 0)
            {
               _loc7_ = _tabContext.getTabItemAt(0);
               _loc4_.push(_loc7_);
               _tabContext.removeTabItem(_loc7_);
            }
            for each(_loc7_ in _loc4_)
            {
               if(!(_loc7_.id == 1 && !_loc2_ || _loc7_.id == 6))
               {
                  _tabContext.addTabItem(_loc7_);
               }
            }
         }
         for each(var _loc1_ in _navigator.tabs.tabs)
         {
            _loc5_ = _tabContext.getTabItemByID(_loc1_.id);
            if(_loc5_ != null)
            {
               _loc5_.addEventListener("WE_SELECTED",onTabSelected);
               _loc1_.button = _loc5_;
            }
         }
         _SafeStr_4565.scaler.setParamFlag(12288,false);
         _SafeStr_4565.scaler.setParamFlag(8192,true);
         _SafeStr_4565.position = DEFAULT_VIEW_LOCATION;
         createSearchInput();
      }
      
      private function createSearchInput() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         if(_SafeStr_4880 == null)
         {
            _loc1_ = _SafeStr_4565.findChildByName("search_header") as _SafeCls_1828;
            _SafeStr_4880 = new TextSearchInputs(_navigator,_loc1_);
         }
         var _loc3_:_SafeCls_1828 = _SafeStr_4565.findChildByName("search_header") as _SafeCls_1828;
         _loc3_.visible = true;
      }
      
      public function refresh() : void
      {
         if(_SafeStr_4565 == null)
         {
            return;
         }
         refreshTab();
         refreshCustomContent();
         refreshListContent(true);
         refreshFooter();
         _SafeStr_4955.height = Util.getLowestPoint(_SafeStr_4955);
         _SafeStr_5068.height = Util.getLowestPoint(_SafeStr_5068);
         var _loc1_:int = int(_SafeStr_4912.y);
         Util.moveChildrenToColumn(_content,["custom_content","list_content"],_SafeStr_4955.y,8);
         _SafeStr_4912.height = _SafeStr_4912.height + _loc1_ - _SafeStr_4912.y - _SafeStr_5068.height + _SafeStr_8261;
         Util.moveChildrenToColumn(_content,["list_content","custom_footer"],_SafeStr_4912.y,0);
         _SafeStr_8261 = _SafeStr_5068.height;
         onResizeTimer(null);
      }
      
      private function refreshTab() : void
      {
         var _loc2_:Tab = _navigator.tabs.getSelected();
         var _loc1_:ISelectableWindow = _tabContext.selector.getSelected();
         if(_loc2_.button != _loc1_)
         {
            _SafeStr_7818 = true;
            _tabContext.selector.setSelected(_loc2_.button);
         }
      }
      
      private function refreshCustomContent() : void
      {
         Util.hideChildren(_SafeStr_4955);
         var _loc1_:Tab = _navigator.tabs.getSelected();
         _loc1_.tabPageDecorator.refreshCustomContent(_SafeStr_4955);
         if(Util.hasVisibleChildren(_SafeStr_4955))
         {
            _SafeStr_4955.visible = true;
         }
         else
         {
            _SafeStr_4955.visible = false;
            _SafeStr_4955.blend = 1;
         }
      }
      
      private function refreshFooter() : void
      {
         Util.hideChildren(_SafeStr_5068);
         var _loc1_:Tab = _navigator.tabs.getSelected();
         _loc1_.tabPageDecorator.refreshFooter(_SafeStr_5068);
         _SafeStr_5068.visible = Util.hasVisibleChildren(_SafeStr_5068);
      }
      
      private function refreshListContent(param1:Boolean) : void
      {
         Util.hideChildren(_SafeStr_4912);
         var _loc2_:Tab = _navigator.tabs.getSelected();
         var _loc3_:Boolean = _navigator.data.guestRoomSearchArrived && _loc2_.defaultSearchType == 16;
         refreshRoomAds(param1,_loc3_);
         refreshGuestRooms(param1,!_loc3_);
         refreshPopularTags(param1,_navigator.data.popularTagsArrived);
         refreshOfficialRooms(param1,_navigator.data.officialRoomsArrived);
      }
      
      private function refreshGuestRooms(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_guestRooms,"guest_rooms");
      }
      
      private function refreshPopularTags(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_SafeStr_6087,"popular_tags");
      }
      
      private function refreshOfficialRooms(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_officialRooms,"official_rooms");
      }
      
      private function refreshRoomAds(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_SafeStr_5993,"room_ads");
      }
      
      private function refreshCategoryList(param1:Boolean, param2:Boolean) : void
      {
         refreshList(param1,param2,_SafeStr_8760,"categories_container");
      }
      
      private function refreshList(param1:Boolean, param2:Boolean, param3:IViewCtrl, param4:String) : void
      {
         var _loc5_:_SafeCls_1728 = null;
         if(param2)
         {
            if(param3.content == null)
            {
               _loc5_ = _SafeStr_4912.findChildByName(param4);
               param3.content = _SafeCls_1828(_loc5_);
            }
            if(param1)
            {
               param3.refresh();
            }
            param3.content.visible = true;
         }
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         _SafeCls_51.log("Close navigator window");
         this.close();
      }
      
      private function onTabSelected(param1:_SafeCls_1884) : void
      {
         var _loc4_:_SafeCls_1728 = param1.target;
         var _loc2_:int = _loc4_.id;
         if(_SafeStr_7818)
         {
            _SafeStr_7818 = false;
            return;
         }
         var _loc3_:Tab = _navigator.tabs.getTab(_loc2_);
         _loc3_.sendSearchRequest();
         switch(_loc3_.id - 1)
         {
            case 0:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_EVENTS"));
               _navigator.send(new _SafeCls_2594());
               break;
            case 1:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_ROOMS"));
               break;
            case 2:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_ME"));
               break;
            case 3:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_OFFICIAL"));
               break;
            case 4:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCH"));
               break;
            case 5:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_CATEGORIES"));
         }
      }
      
      public function reloadRoomList(param1:int) : Boolean
      {
         ErrorReportStorage.addDebugData("MainViewCtrl","Reloading RoomList");
         if(this.isOpen() && this._navigator.data.guestRoomSearchResults != null && this._navigator.data.guestRoomSearchResults.searchType == param1)
         {
            startSearch(_navigator.tabs.getSelected().id,param1,"");
            return true;
         }
         return false;
      }
      
      public function startSearch(param1:int, param2:int, param3:String = "-1", param4:int = 1) : void
      {
         var _loc5_:Tab = _navigator.tabs.getSelected();
         _navigator.tabs.setSelectedTab(param1);
         var _loc6_:Tab = _navigator.tabs.getSelected();
         ErrorReportStorage.addDebugData("StartSearch","Start search " + _loc5_.id + " => " + _loc6_.id);
         if(_SafeStr_8640)
         {
            if(param3.substr(0,1) == "#")
            {
               param2 = 9;
               param3 = param3.substr(1,param3.length - 1);
            }
         }
         this._SafeStr_7749 = _loc5_ != _loc6_;
         if(_loc5_ != _loc6_)
         {
            _loc6_.tabPageDecorator.tabSelected();
         }
         _navigator.data.startLoading();
         if(param4 == 1)
         {
            _navigator.send(getSearchMsg(param2,param3));
         }
         else if(param4 == 2)
         {
            _navigator.send(new _SafeCls_3142());
         }
         else if(param4 != 5)
         {
            _navigator.send(new _SafeCls_3282(_navigator.data.adIndex));
         }
         if(!isOpen())
         {
            open();
            this._SafeStr_5596 = 2;
            this._SafeStr_4912.blend = 0;
            if(this._SafeStr_4955.visible)
            {
               this._SafeStr_4955.blend = 0;
               this._SafeStr_5068.blend = 0;
            }
         }
         else
         {
            this._SafeStr_5596 = 1;
         }
         this._SafeStr_7721 = 0;
         _navigator.registerUpdateReceiver(this,2);
         sendTrackingEvent(param2);
         _navigator.data.competitionRoomsData = null;
         if(_SafeStr_8640)
         {
            if(searchInput != null && param3 != "-1")
            {
               if(param2 != 1)
               {
                  searchInput.setText(param3,param2);
               }
            }
         }
      }
      
      private function sendTrackingEvent(param1:int) : void
      {
         switch(param1)
         {
            case 6:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FAVOURITES"));
               break;
            case 3:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FRIENDS_ROOMS"));
               break;
            case 7:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_HISTORY"));
               break;
            case 5:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_ROOMS"));
               break;
            case 11:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_OFFICIALROOMS"));
               break;
            case 1:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_POPULAR_ROOMS"));
               break;
            case 4:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WHERE_MY_FRIENDS_ARE"));
               break;
            case 2:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_ROOMS_WITH_HIGHEST_SCORE"));
               break;
            case 9:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TAG_SEARCH"));
               break;
            case 8:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_TEXT_SEARCH"));
               break;
            case 23:
               _navigator.events.dispatchEvent(new Event("HABBO_NAVIGATOR_TRACKING_EVENT_SEARCHTYPE_MY_FREQUENT_HISTORY"));
         }
      }
      
      private function getSearchMsg(param1:int, param2:String) : IMessageComposer
      {
         var _loc3_:_SafeCls_2307 = null;
         switch(param1)
         {
            case 6:
               return new _SafeCls_3554();
            case 3:
               return new _SafeCls_3123();
            case 7:
               return new _SafeCls_3530();
            case 5:
               return new _SafeCls_3513();
            case 1:
               return new _SafeCls_3751(param2,_navigator.data.adIndex);
            case 4:
               return new _SafeCls_3322();
            case 2:
               return new _SafeCls_3389(_navigator.data.adIndex);
            case 9:
               return new _SafeCls_2445("tag:" + param2);
            case 8:
               return new _SafeCls_2445(param2);
            case 13:
               return new _SafeCls_2445("group:" + param2);
            case 10:
               return new _SafeCls_2445("roomname:" + param2);
            case 14:
               return new _SafeCls_3994(_navigator.data.adIndex);
            case 15:
               _loc3_ = _navigator.data.competitionRoomsData;
               return new _SafeCls_3148(_loc3_.goalId,_loc3_.pageIndex);
            case 16:
            case 17:
               return new _SafeCls_3386(_navigator.data.adIndex,param1);
            case 18:
               return new _SafeCls_3318();
            case 19:
               return new _SafeCls_2495();
            case 20:
               return new _SafeCls_2445("owner:" + param2);
            case 22:
               return new _SafeCls_3351();
            case 23:
               return new _SafeCls_2804();
            default:
               _SafeCls_51.log("No message for searchType: " + param1);
               return null;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         if(this._SafeStr_4912 == null)
         {
            return;
         }
         var _loc2_:Number = param1 / 150;
         if(_SafeStr_5596 == 1)
         {
            _loc3_ = Math.min(1,Math.max(0,this._SafeStr_4912.blend - _loc2_));
            this._SafeStr_4912.blend = _loc3_;
            this._SafeStr_4955.blend = _SafeStr_7749 ? _loc3_ : 1;
            this._SafeStr_5068.blend = _SafeStr_7749 ? _loc3_ : 1;
            if(_loc3_ == 0)
            {
               _SafeStr_5596 = 2;
            }
         }
         else if(_SafeStr_5596 == 2)
         {
            if(_SafeStr_7721 % 10 == 1)
            {
               _loadingText.visible = !_loadingText.visible;
            }
            _SafeStr_7721 = _SafeStr_7721 + 1;
            if(!_navigator.data.isLoading())
            {
               _SafeStr_5596 = 3;
            }
         }
         else if(_SafeStr_5596 == 3)
         {
            this.refresh();
            _SafeStr_5596 = 4;
         }
         else
         {
            _loadingText.visible = false;
            _loc3_ = Math.min(1,Math.max(0,this._SafeStr_4912.blend + _loc2_));
            this._SafeStr_4912.blend = _loc3_;
            this._SafeStr_4955.blend = _SafeStr_7749 ? _loc3_ : 1;
            this._SafeStr_5068.blend = _SafeStr_7749 ? _loc3_ : 1;
            if(_SafeStr_4912.blend >= 1)
            {
               _navigator.removeUpdateReceiver(this);
            }
         }
      }
      
      private function onWindowResized(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1728 = param1.target;
         if(_loc2_ != _SafeStr_4565)
         {
            return;
         }
         if(!this._SafeStr_5526.running)
         {
            this._SafeStr_5526.reset();
            this._SafeStr_5526.start();
         }
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         refreshScrollbar(_SafeStr_6087,false);
         refreshScrollbar(_guestRooms,false);
         refreshScrollbar(_SafeStr_5993,false);
         if(_navigator.isPerkAllowed("NAVIGATOR_PHASE_ONE_2014"))
         {
         }
      }
      
      public function get searchInput() : TextSearchInputs
      {
         return _SafeStr_4880;
      }
      
      public function openAtPosition(param1:Point) : void
      {
         reloadData();
         if(param1 != null)
         {
            _SafeStr_4565.position = param1;
         }
         else if(_SafeStr_4565.position.x == 0)
         {
            _SafeStr_4565.position = DEFAULT_VIEW_LOCATION;
         }
      }
      
      public function get isPhaseOneNavigator() : Boolean
      {
         return _SafeStr_8640;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2307 = "_-G2W"
 * @identifier _SafeCls_2445 = "_-U25"
 * @identifier _SafeCls_2495 = "_-52L"
 * @identifier _SafeCls_2594 = "_-I1L"
 * @identifier _SafeCls_2804 = "_-hl"
 * @identifier _SafeCls_3123 = "_-E1A"
 * @identifier _SafeCls_3142 = "_-f16"
 * @identifier _SafeCls_3148 = "_-01A"
 * @identifier _SafeCls_3282 = "_-DZ"
 * @identifier _SafeCls_3318 = "_-8Y"
 * @identifier _SafeCls_3322 = "_-H1c"
 * @identifier _SafeCls_3351 = "_-Ri"
 * @identifier _SafeCls_3386 = "_-zt"
 * @identifier _SafeCls_3389 = "_-41y"
 * @identifier _SafeCls_3513 = "_-jT"
 * @identifier _SafeCls_3530 = "_-E1z"
 * @identifier _SafeCls_3554 = "_-Tg"
 * @identifier _SafeCls_3751 = "_-jJ"
 * @identifier _SafeCls_3994 = "_-X2K"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_4880 = "_-4b"
 * @identifier _SafeStr_4912 = "_-HO"
 * @identifier _SafeStr_4955 = "_-yz"
 * @identifier _SafeStr_5068 = "_-J2V"
 * @identifier _SafeStr_5307 = "_-M14"
 * @identifier _SafeStr_5526 = "_-P2N"
 * @identifier _SafeStr_5596 = "_-Du"
 * @identifier _SafeStr_5993 = "_-W2L"
 * @identifier _SafeStr_6087 = "_-ET"
 * @identifier _SafeStr_7721 = "_-q1M"
 * @identifier _SafeStr_7749 = "_-oc"
 * @identifier _SafeStr_7818 = "_-01d"
 * @identifier _SafeStr_8261 = "_-Y4"
 * @identifier _SafeStr_8640 = "_-w6"
 * @identifier _SafeStr_8760 = "_-P2A"
 * @identifier _SafeStr_10702 = "_-cr"
 * @identifier _SafeStr_11125 = "_-U26"
 */
