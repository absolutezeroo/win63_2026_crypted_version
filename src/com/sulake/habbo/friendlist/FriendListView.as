package com.sulake.habbo.friendlist
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class FriendListView
   {
      
      private static const MIN_LEFT_MARGIN:int = 110;
      
      private static const _SafeStr_10667:int = 1;
      
      private static const DEFAULT_LOCATION:Point = new Point(110,50);
      
      private var _friendList:HabboFriendList;
      
      private var _SafeStr_8719:FriendListTabsView;
      
      private var _SafeStr_4565:_SafeCls_2110;
      
      private var _SafeStr_10012:_SafeCls_1828;
      
      private var _SafeStr_5068:_SafeCls_1828;
      
      private var _SafeStr_8059:ITextWindow;
      
      private var _SafeStr_6155:int = -1;
      
      private var _lastWindowWidth:int = -1;
      
      private var _ignoreResizeEvents:Boolean;
      
      public function FriendListView(param1:HabboFriendList)
      {
         super();
         _friendList = param1;
         _SafeStr_8719 = new FriendListTabsView(_friendList);
      }
      
      public function openFriendList() : void
      {
         if(_SafeStr_4565 == null)
         {
            prepare();
            _SafeStr_4565.position = DEFAULT_LOCATION;
         }
         else
         {
            _SafeStr_4565.visible = true;
            _SafeStr_4565.activate();
         }
      }
      
      public function showInfo(param1:_SafeCls_1884, param2:String) : void
      {
         var _loc3_:WindowMouseEvent = param1 as WindowMouseEvent;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.type == "WME_OUT")
         {
            _SafeStr_8059.text = "";
         }
         else if(_loc3_.type == "WME_OVER")
         {
            _SafeStr_8059.text = param2;
         }
      }
      
      public function refresh(param1:String) : void
      {
         if(this._SafeStr_4565 == null)
         {
            return;
         }
         _SafeStr_8719.refresh(param1);
         refreshWindowSize();
      }
      
      public function close() : void
      {
         if(this._SafeStr_4565 != null)
         {
            this._SafeStr_4565.visible = false;
         }
      }
      
      public function isOpen() : Boolean
      {
         return _SafeStr_4565 && _SafeStr_4565.visible;
      }
      
      private function prepare() : void
      {
         _SafeStr_4565 = _SafeCls_2110(_friendList.getXmlWindow("main_window"));
         _SafeStr_4565.findChildByTag("close").procedure = onWindowClose;
         _SafeStr_10012 = _SafeCls_1828(_SafeStr_4565.content.findChildByName("main_content"));
         _SafeStr_5068 = _SafeCls_1828(_SafeStr_4565.content.findChildByName("footer"));
         _SafeStr_8719.prepare(_SafeStr_10012);
         _SafeStr_4565.procedure = onWindow;
         _SafeStr_4565.content.setParamFlag(3072,false);
         _SafeStr_4565.content.setParamFlag(0,true);
         _SafeStr_4565.header.setParamFlag(192,false);
         _SafeStr_4565.header.setParamFlag(0,true);
         _SafeStr_4565.content.setParamFlag(192,false);
         _SafeStr_4565.content.setParamFlag(0,true);
         var _loc1_:Boolean = _friendList.getBoolean("friendship.category.management.enabled");
         if(_loc1_ && _friendList.getInteger("spaweb",0) != 1)
         {
            _SafeStr_4565.findChildByName("open_edit_ctgs_but").procedure = onEditCategoriesButtonClick;
         }
         else
         {
            _SafeStr_4565.findChildByName("open_edit_ctgs_but").visible = false;
         }
         _SafeStr_8059 = ITextWindow(_SafeStr_4565.findChildByName("info_text"));
         _SafeStr_8059.text = "";
         _friendList.refreshButton(_SafeStr_4565,"open_edit_ctgs",true,null,0);
         refresh("prepare");
         _SafeStr_4565.height = 350;
         _SafeStr_4565.width = 230;
      }
      
      private function onWindowClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_51.log("Close window");
         _SafeStr_4565.visible = false;
         _friendList.trackFriendListEvent("HABBO_FRIENDLIST_TRACKING_EVENT_CLOSED");
         _friendList.categories.view.refreshed();
      }
      
      private function onWindow(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_RELOCATE" || param1.type == "WE_RESIZED")
         {
            _friendList.categories.view.refreshed();
         }
         if(param1.type != "WE_RESIZED" || param2 != _SafeStr_4565)
         {
            return;
         }
         if(this._ignoreResizeEvents)
         {
            return;
         }
         var _loc3_:int = _SafeStr_6155 == -1 ? 0 : _SafeStr_4565.height - _SafeStr_6155;
         var _loc4_:int = _lastWindowWidth == -1 ? 0 : _SafeStr_4565.width - _lastWindowWidth;
         _friendList.tabs.tabContentHeight = Math.max(100,_friendList.tabs.tabContentHeight + _loc3_);
         _friendList.tabs.windowWidth = Math.max(147,_friendList.tabs.windowWidth + _loc4_);
         refresh("resize: " + _loc3_);
      }
      
      private function refreshWindowSize() : void
      {
         this._ignoreResizeEvents = true;
         _SafeStr_5068.visible = false;
         _SafeStr_5068.y = Util.getLowestPoint(_SafeStr_4565.content);
         _SafeStr_5068.width = _friendList.tabs.windowWidth;
         _SafeStr_5068.visible = true;
         _SafeStr_4565.content.height = Util.getLowestPoint(_SafeStr_4565.content);
         _SafeStr_4565.content.width = _friendList.tabs.windowWidth - 10;
         _SafeStr_4565.header.width = _friendList.tabs.windowWidth - 10;
         _SafeStr_4565.height = _SafeStr_4565.content.height + 30;
         _SafeStr_4565.width = _friendList.tabs.windowWidth;
         this._ignoreResizeEvents = false;
         _SafeStr_4565.scaler.setParamFlag(12288,false);
         _SafeStr_4565.scaler.setParamFlag(12288,this._friendList.tabs.findSelectedTab() != null);
         _SafeStr_4565.scaler.setParamFlag(192,false);
         _SafeStr_4565.scaler.setParamFlag(3072,false);
         _SafeStr_4565.scaler.x = _SafeStr_4565.width - _SafeStr_4565.scaler.width;
         _SafeStr_4565.scaler.y = _SafeStr_4565.height - _SafeStr_4565.scaler.height;
         _SafeStr_6155 = _SafeStr_4565.height;
         _lastWindowWidth = _SafeStr_4565.width;
         _SafeCls_51.log("RESIZED: " + _friendList.tabs.windowWidth);
      }
      
      private function onEditCategoriesButtonClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         _friendList.view.showInfo(param1,"${friendlist.tip.preferences}");
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_51.log("Edit categories clicked");
         var _loc3_:WindowMouseEvent = param1 as WindowMouseEvent;
         _friendList.openHabboWebPage("link.format.friendlist.pref",new Dictionary(),_loc3_.stageX,_loc3_.stageY);
      }
      
      public function get mainWindow() : _SafeCls_1828
      {
         return _SafeStr_4565;
      }
      
      public function alignBottomLeftTo(param1:Point) : void
      {
         var _loc2_:Point = param1.clone();
         _loc2_.y -= _SafeStr_4565.height;
         var _loc3_:int = int(_friendList.windowManager.getWindowContext(1).getDesktopWindow().width);
         _loc2_.x = Math.min(_loc3_ - _SafeStr_4565.width,_loc2_.x);
         _loc2_.x = Math.max(110,_loc2_.x);
         _SafeStr_4565.position = _loc2_;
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
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4565 = "_-42B"
 * @identifier _SafeStr_5068 = "_-J2V"
 * @identifier _SafeStr_6155 = "_-g1N"
 * @identifier _SafeStr_8059 = "_-hC"
 * @identifier _SafeStr_8719 = "_-Y1O"
 * @identifier _SafeStr_10012 = "_-A1s"
 * @identifier _SafeStr_10667 = "_-H1I"
 */
