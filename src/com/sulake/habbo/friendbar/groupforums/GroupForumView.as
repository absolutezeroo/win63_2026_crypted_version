package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3561;
   import _SafePkg_2470._SafeCls_3303;
   import _SafePkg_2470._SafeCls_3304;
   import _SafePkg_2470._SafeCls_3284;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class GroupForumView
   {
      
      private static const _SafeStr_10809:int = 100;
      
      private var _SafeStr_4593:GroupForumController;
      
      private var _SafeStr_5333:ForumsListView;
      
      private var _SafeStr_5085:ThreadListView;
      
      private var _SafeStr_4980:MessageListView;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5946:IScrollableListWindow;
      
      private var _SafeStr_8476:_SafeCls_1728;
      
      private var _SafeStr_8615:_SafeCls_1728;
      
      private var _SafeStr_8567:_SafeCls_1728;
      
      private var _SafeStr_8783:_SafeCls_1728;
      
      private var _txtElement:_SafeCls_1728;
      
      private var _SafeStr_6197:_SafeCls_2168;
      
      private var _SafeStr_5379:_SafeCls_2168;
      
      private var _SafeStr_8948:_SafeCls_1728;
      
      private var _SafeStr_7999:_SafeCls_1728;
      
      private var _SafeStr_8628:ITextWindow;
      
      private var _SafeStr_4954:ForumsListData;
      
      private var _SafeStr_4633:_SafeCls_3304;
      
      private var _SafeStr_5145:ThreadsListData;
      
      private var _SafeStr_6135:MessagesListData;
      
      private var _SafeStr_4846:int = 1;
      
      private var _numOfPages:int = 1;
      
      private var _SafeStr_8389:int;
      
      public function GroupForumView(param1:GroupForumController)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_8389 = 20;
      }
      
      private static function enable(param1:_SafeCls_1728, param2:Boolean) : void
      {
         if(param2)
         {
            param1.enable();
         }
         else
         {
            param1.disable();
         }
      }
      
      internal static function initTopAreaForForum(param1:_SafeCls_2110, param2:_SafeCls_3303) : IRegionWindow
      {
         var _loc4_:_SafeCls_1828 = param1.findChildByName("top_part") as _SafeCls_1828;
         var _loc6_:_SafeCls_2270 = _SafeCls_2270(_loc4_.findChildByName("group_icon"));
         _loc6_.visible = true;
         var _loc3_:_SafeCls_2654 = _loc6_.widget as _SafeCls_2654;
         _loc3_.badgeId = param2.icon;
         _loc3_.groupId = param2.groupId;
         _loc3_.type = "group";
         var _loc8_:IStaticBitmapWrapperWindow = _loc4_.findChildByName("header_icon") as IStaticBitmapWrapperWindow;
         if(_loc8_ != null)
         {
            _loc8_.visible = false;
         }
         var _loc7_:ITextWindow = _loc4_.findChildByName("top_header_text") as ITextWindow;
         _loc7_.text = param2.name;
         var _loc5_:ITextWindow = _loc4_.findChildByName("top_text") as ITextWindow;
         _loc5_.text = param2.description;
         return _loc4_.findChildByName("top_click_area") as IRegionWindow;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4593)
         {
            _SafeStr_4593.closeMainView();
         }
         if(_window != null)
         {
            disposeListViews();
            _window.removeEventListener("click",onClickButton);
            _window.dispose();
            _window = null;
            _SafeStr_5946 = null;
            _SafeStr_4593 = null;
         }
      }
      
      private function initCommonControls() : void
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName("settings_button");
         if(_SafeStr_4633 != null && _SafeStr_4633.canChangeSettings)
         {
            _loc2_.removeEventListener("WME_CLICK",onSettingsButtonClick);
            _loc2_.addEventListener("WME_CLICK",onSettingsButtonClick);
            _loc2_.visible = true;
         }
         else
         {
            _loc2_.visible = false;
         }
         var _loc1_:ILabelWindow = _SafeStr_6197.findChildByName("back_button_label") as ILabelWindow;
         if(_SafeStr_5085 != null)
         {
            _SafeStr_6197.visible = true;
            _loc1_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.mark_read");
         }
         else if(_SafeStr_4980 != null)
         {
            _SafeStr_6197.visible = true;
            _loc1_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.back");
         }
         else if(_SafeStr_5333 != null)
         {
            _SafeStr_6197.visible = true;
            _loc1_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.mark_read");
         }
         else
         {
            _SafeStr_6197.visible = false;
         }
         var _loc3_:ILabelWindow = _SafeStr_5379.findChildByName("post_button_label") as ILabelWindow;
         if(_SafeStr_5085 != null)
         {
            _SafeStr_5379.visible = true;
            _loc3_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.start_thread");
         }
         else if(_SafeStr_4980 != null)
         {
            _SafeStr_5379.visible = true;
            _loc3_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.reply");
         }
         else
         {
            _SafeStr_5379.visible = false;
         }
         var _loc4_:int = _SafeStr_4846 + 1;
         _txtElement.caption = _loc4_ + " / " + _numOfPages;
         _window.scaler.enable();
         _window.scaler.visible = true;
         enable(_SafeStr_8567,_SafeStr_4846 > 0);
         enable(_SafeStr_8476,_SafeStr_4846 > 0);
         enable(_SafeStr_8615,_SafeStr_4846 < _numOfPages - 1);
         enable(_SafeStr_8783,_SafeStr_4846 < _numOfPages - 1);
         updateUnreadForumsCount(_SafeStr_4593.unreadForumsCount);
      }
      
      private function resetWindow() : void
      {
         if(_window != null)
         {
            disposeListViews();
            _SafeStr_5946.scrollV = 0;
         }
         else
         {
            _window = _SafeStr_4593.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_main_view_xml())) as _SafeCls_2110;
            _SafeStr_5946 = _window.findChildByName("scrollable_message_list") as IScrollableListWindow;
            _SafeStr_5946.scrollableWindow.addEventListener("WE_RESIZED",onResized,100);
            _window.center();
            _window.y = 100;
            _txtElement = _window.findChildByName("page_info");
            _SafeStr_8476 = _window.findChildByName("show_previous");
            _SafeStr_8476.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_8615 = _window.findChildByName("show_next");
            _SafeStr_8615.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_8783 = _window.findChildByName("show_last");
            _SafeStr_8783.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_8567 = _window.findChildByName("show_first");
            _SafeStr_8567.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_6197 = _SafeCls_2168(_window.findChildByName("back_button"));
            _SafeStr_6197.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_5379 = _SafeCls_2168(_window.findChildByName("post_button"));
            _SafeStr_5379.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_8948 = _window.findChildByTag("close");
            _SafeStr_8948.addEventListener("WME_CLICK",onClickButton);
            _SafeStr_7999 = _window.findChildByName("list_header");
            _SafeStr_8628 = ITextWindow(IItemListWindow(_window.findChildByName("shortcuts")).getListItemByName("my"));
         }
      }
      
      private function disposeListViews() : void
      {
         if(_SafeStr_5333 != null)
         {
            _SafeStr_5333.dispose();
            _SafeStr_5333 = null;
         }
         if(_SafeStr_5085 != null)
         {
            _SafeStr_5085.dispose();
            _SafeStr_5085 = null;
         }
         if(_SafeStr_4980 != null)
         {
            _SafeStr_4980.dispose();
            _SafeStr_4980 = null;
         }
      }
      
      private function setStatusTextError(param1:String, param2:String) : void
      {
         var _loc3_:ITextWindow = ITextWindow(_window.findChildByName("status"));
         if(param2 == null || param2.length == 0)
         {
            _loc3_.caption = "";
         }
         else
         {
            param1 = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.error.operation_" + param1);
            _loc3_.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.error." + param2,"","operation",param1);
         }
      }
      
      private function onSettingsButtonClick(param1:WindowMouseEvent) : void
      {
         openForumSettingsView();
      }
      
      private function onTopAreaClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4633 != null)
         {
            _SafeStr_4593.context.createLinkEvent("group/" + _SafeStr_4633.groupId);
         }
      }
      
      public function openForumsList(param1:ForumsListData) : void
      {
         resetWindow();
         _SafeStr_4954 = param1;
         _SafeStr_4633 = null;
         _SafeStr_5145 = null;
         _SafeStr_6135 = null;
         _numOfPages = calculateNumOfPagesAvailable(_SafeStr_4954.totalAmount);
         _SafeStr_4846 = Math.ceil(_SafeStr_4954.startIndex / 20);
         _SafeStr_5333 = new ForumsListView(this,_SafeStr_5946,_SafeStr_4954.forums);
         _SafeStr_5333.update();
         _SafeStr_7999.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.forums_list." + _SafeStr_4954.listCode);
         var _loc3_:_SafeCls_1828 = _window.findChildByName("top_part") as _SafeCls_1828;
         var _loc6_:_SafeCls_2270 = _SafeCls_2270(_loc3_.findChildByName("group_icon"));
         _loc6_.visible = false;
         var _loc8_:IStaticBitmapWrapperWindow = _loc3_.findChildByName("header_icon") as IStaticBitmapWrapperWindow;
         _loc8_.visible = true;
         _loc8_.assetUri = "forum_forum_list" + _SafeStr_4954.listCode;
         var _loc7_:ITextWindow = _loc3_.findChildByName("top_header_text") as ITextWindow;
         _loc7_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.forums_header." + _SafeStr_4954.listCode);
         var _loc4_:ITextWindow = _loc3_.findChildByName("top_text") as ITextWindow;
         _loc4_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.forums_description." + _SafeStr_4954.listCode);
         var _loc2_:IRegionWindow = _loc3_.findChildByName("top_click_area") as IRegionWindow;
         _loc2_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc2_.disable();
         initCommonControls();
         var _loc5_:ITextWindow = ITextWindow(_window.findChildByName("status"));
         _loc5_.text = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.forums_list.status");
      }
      
      public function get isForumsListOpened() : Boolean
      {
         return _SafeStr_5333 != null;
      }
      
      public function openThreadList(param1:ForumsListData, param2:_SafeCls_3304, param3:ThreadsListData) : void
      {
         resetWindow();
         _SafeStr_4954 = param1;
         _SafeStr_4633 = param2;
         _SafeStr_5145 = param3;
         _SafeStr_6135 = null;
         _numOfPages = calculateNumOfPagesAvailable(_SafeStr_5145.totalThreads);
         _SafeStr_4846 = Math.ceil(_SafeStr_5145.startIndex / 20);
         _SafeStr_5085 = new ThreadListView(this,_SafeStr_5946,_SafeStr_4633,_SafeStr_5145);
         _SafeStr_5085.update();
         _SafeStr_7999.caption = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.all_threads");
         if(_SafeStr_4633.canPostThread)
         {
            _SafeStr_5379.enable();
            setStatusTextError("post_thread",null);
         }
         else
         {
            _SafeStr_5379.disable();
            setStatusTextError("post_thread",_SafeStr_4633.postThreadPermissionError);
         }
         var _loc4_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_4633);
         _loc4_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc4_.addEventListener("WME_CLICK",onTopAreaClick);
         _loc4_.enable();
         initCommonControls();
      }
      
      public function updateThread(param1:_SafeCls_3284) : void
      {
         if(_SafeStr_5085 != null)
         {
            _SafeStr_5085.updateElement(param1);
         }
      }
      
      public function updateMessage(param1:_SafeCls_3561) : void
      {
         if(_SafeStr_4980 != null)
         {
            _SafeStr_4980.updateElement(param1);
         }
      }
      
      public function openMessagesList(param1:ForumsListData, param2:_SafeCls_3304, param3:ThreadsListData, param4:MessagesListData) : void
      {
         resetWindow();
         _SafeStr_4954 = param1;
         _SafeStr_4633 = param2;
         _SafeStr_5145 = param3;
         _SafeStr_6135 = param4;
         var _loc7_:int = param4.threadId;
         var _loc5_:_SafeCls_3284 = _SafeStr_5145.threadsById[_loc7_];
         _numOfPages = calculateNumOfPagesAvailable(param4.totalMessages);
         var _loc8_:int = param4.startIndex;
         _SafeStr_4846 = Math.ceil(_loc8_ / 20);
         _SafeStr_7999.caption = _loc5_.header;
         _SafeStr_4980 = new MessageListView(this,_SafeStr_5946,_SafeStr_4633,_loc5_,param4);
         _SafeStr_4980.update();
         if(_SafeStr_4593.getGoToMessageIndex() > 0 && _SafeStr_4593.getGoToThreadId() == _loc7_)
         {
            _SafeStr_4980.scrollToSpecificElement(_SafeStr_4593.getGoToMessageIndex(),true);
            _SafeStr_4593.resetGoTo();
         }
         if(_SafeStr_4633.canPostMessage)
         {
            if(_SafeStr_4633.canModerate || !_loc5_.isLocked)
            {
               _SafeStr_5379.enable();
               setStatusTextError("post_message",null);
            }
            else
            {
               _SafeStr_5379.disable();
               setStatusTextError("post_in_locked",_SafeStr_4633.moderatePermissionError);
            }
         }
         else
         {
            _SafeStr_5379.disable();
            setStatusTextError("post_message",_SafeStr_4633.postMessagePermissionError);
         }
         var _loc6_:IRegionWindow = GroupForumView.initTopAreaForForum(_window,_SafeStr_4633);
         _loc6_.removeEventListener("WME_CLICK",onTopAreaClick);
         _loc6_.addEventListener("WME_CLICK",onTopAreaClick);
         _loc6_.enable();
         initCommonControls();
      }
      
      public function get controller() : GroupForumController
      {
         return _SafeStr_4593;
      }
      
      private function calculateNumOfPagesAvailable(param1:int) : int
      {
         return Math.ceil(param1 / _SafeStr_8389);
      }
      
      private function getPreviousPageData() : void
      {
         var _loc1_:int = _SafeStr_4846 - 1;
         if(_loc1_ >= 0)
         {
            requestNewPageData(_loc1_);
         }
      }
      
      private function getNextPageData() : void
      {
         var _loc1_:int = _SafeStr_4846 + 1;
         if(_loc1_ <= _numOfPages)
         {
            requestNewPageData(_loc1_);
         }
      }
      
      private function getFirstPageData() : void
      {
         if(_SafeStr_4846 == 0)
         {
            return;
         }
         requestNewPageData(0);
      }
      
      private function getLastPageData() : void
      {
         if(_SafeStr_4846 >= _numOfPages)
         {
            return;
         }
         requestNewPageData(_numOfPages - 1);
      }
      
      private function requestNewPageData(param1:int) : void
      {
         var _loc2_:int = param1 * _SafeStr_8389;
         if(_SafeStr_5333 != null)
         {
            _SafeStr_4593.openForumsList(_SafeStr_4954.listCode,_loc2_);
         }
         else if(_SafeStr_5085 != null)
         {
            _SafeStr_4593.requestThreadList(_SafeStr_4633.groupId,_loc2_);
         }
         else if(_SafeStr_4980 != null)
         {
            _SafeStr_4593.requestThreadMessageList(_SafeStr_4633.groupId,_SafeStr_6135.threadId,_loc2_);
         }
         _SafeStr_4846 = param1;
      }
      
      public function getAsDaysHoursMinutes(param1:int) : String
      {
         return FriendlyTime.getFriendlyTime(_SafeStr_4593.localizationManager,param1,".ago",1);
      }
      
      private function onResized(param1:_SafeCls_1884 = null) : void
      {
         if(_SafeStr_5333 != null)
         {
            _SafeStr_5333.updateItemWidths();
         }
         if(_SafeStr_5085 != null)
         {
            _SafeStr_5085.updateItemWidths();
         }
         if(_SafeStr_4980 != null)
         {
            _SafeStr_4980.updateItemSizes();
         }
      }
      
      private function onClickButton(param1:WindowMouseEvent) : void
      {
         switch(param1.target.name)
         {
            case "back_button":
               if(_SafeStr_4980 != null)
               {
                  _SafeStr_4593.requestThreadList(_SafeStr_4633.groupId,_SafeStr_5145.startIndex);
                  break;
               }
               if(_SafeStr_5085 != null)
               {
                  _SafeStr_4593.markForumAsRead(true);
                  if(_SafeStr_4954 != null)
                  {
                     _SafeStr_4593.openForumsList(_SafeStr_4954.listCode,_SafeStr_4954.startIndex);
                     break;
                  }
                  dispose();
                  break;
               }
               if(_SafeStr_5333 != null)
               {
                  _SafeStr_4593.markForumsAsRead();
                  dispose();
               }
               break;
            case "show_previous":
               getPreviousPageData();
               break;
            case "show_next":
               getNextPageData();
               break;
            case "show_last":
               getLastPageData();
               break;
            case "show_first":
               getFirstPageData();
               break;
            case "header_button_close":
               _window.visible = false;
               dispose();
               break;
            case "post_button":
               openComposeMessageView(_SafeStr_6135 != null ? _SafeStr_5145.threadsById[_SafeStr_6135.threadId] : null);
         }
      }
      
      public function openComposeMessageView(param1:_SafeCls_3284, param2:_SafeCls_3561 = null) : void
      {
         if(_SafeStr_4593.composeMessageView != null)
         {
            _SafeStr_4593.composeMessageView.focus(_SafeStr_4633,param1,param2);
         }
         else
         {
            _SafeStr_4593.composeMessageView = new ComposeMessageView(this,_window.x + _window.width,_window.y,_SafeStr_4633,param1,param2);
         }
      }
      
      public function openForumSettingsView() : void
      {
         if(_SafeStr_4593.forumSettingsView != null)
         {
            _SafeStr_4593.forumSettingsView.focus(_SafeStr_4633);
         }
         else
         {
            _SafeStr_4593.forumSettingsView = new ForumSettingsView(this,_window.x + _window.width,_window.y,_SafeStr_4633);
         }
      }
      
      public function updateUnreadForumsCount(param1:int) : void
      {
         if(param1 > 0)
         {
            _SafeStr_8628.htmlText = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.shortcuts.my.unread","","unread_count",param1);
         }
         else
         {
            _SafeStr_8628.htmlText = _SafeStr_4593.localizationManager.getLocalization("groupforum.view.shortcuts.my","");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4633 = "_-Gu"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_4954 = "_-mT"
 * @identifier _SafeStr_4980 = "_-c0"
 * @identifier _SafeStr_5085 = "_-XC"
 * @identifier _SafeStr_5145 = "_-c1b"
 * @identifier _SafeStr_5333 = "_-01F"
 * @identifier _SafeStr_5379 = "_-j1S"
 * @identifier _SafeStr_5946 = "_-7f"
 * @identifier _SafeStr_6135 = "_-eA"
 * @identifier _SafeStr_6197 = "_-32K"
 * @identifier _SafeStr_7999 = "_-41D"
 * @identifier _SafeStr_8389 = "_-79"
 * @identifier _SafeStr_8476 = "_-4V"
 * @identifier _SafeStr_8567 = "_-22h"
 * @identifier _SafeStr_8615 = "_-C2h"
 * @identifier _SafeStr_8628 = "_-D1b"
 * @identifier _SafeStr_8783 = "_-jp"
 * @identifier _SafeStr_8948 = "_-Gd"
 * @identifier _SafeStr_10809 = "_-TW"
 */
