package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3304;
   import _SafePkg_2470._SafeCls_3284;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class ThreadListItemView implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4684:GroupForumView;
      
      private var _SafeStr_4593:GroupForumController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6770:_SafeCls_1728;
      
      private var _header:ITextWindow;
      
      private var _headerRegion:_SafeCls_1728;
      
      private var _details:_SafeCls_1728;
      
      private var _SafeStr_6601:_SafeCls_1728;
      
      private var _SafeStr_6305:_SafeCls_1728;
      
      private var _messages1:ITextWindow;
      
      private var _messages2:ITextWindow;
      
      private var _buttonContainer:_SafeCls_1828;
      
      private var _SafeStr_5113:IRegionWindow;
      
      private var _SafeStr_6495:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5384:IRegionWindow;
      
      private var _SafeStr_6113:_SafeCls_1828;
      
      private var _SafeStr_5269:IRegionWindow;
      
      private var _SafeStr_8270:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5317:IRegionWindow;
      
      private var _SafeStr_7523:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_4633:_SafeCls_3304;
      
      private var _SafeStr_5145:ThreadsListData;
      
      private var _SafeStr_4866:int;
      
      public function ThreadListItemView(param1:_SafeCls_1828, param2:GroupForumView)
      {
         super();
         bind(param2);
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_6770 = _window.findChildByName("texts_container");
         _header = _window.findChildByName("header") as ITextWindow;
         _headerRegion = _window.findChildByName("header_region");
         _details = _window.findChildByName("details");
         _SafeStr_6601 = _window.findChildByName("unread_texts_container");
         _SafeStr_6305 = _window.findChildByName("unread_region");
         _messages1 = _window.findChildByName("messages1") as ITextWindow;
         _messages2 = _window.findChildByName("messages2") as ITextWindow;
         _buttonContainer = _window.findChildByName("button_container") as _SafeCls_1828;
         var _loc3_:IItemListWindow = _buttonContainer.findChildByName("mod_buttons") as IItemListWindow;
         _SafeStr_5113 = _loc3_.getListItemAt(0) as IRegionWindow;
         _SafeStr_6495 = _SafeStr_5113.getChildByName("icon") as IStaticBitmapWrapperWindow;
         _SafeStr_5384 = _loc3_.getListItemAt(1) as IRegionWindow;
         _SafeStr_6113 = _window.findChildByName("left_button_container") as _SafeCls_1828;
         var _loc4_:IItemListWindow = _SafeStr_6113.findChildByName("info_buttons") as IItemListWindow;
         _SafeStr_5269 = _loc4_.getListItemByName("thread_lock") as IRegionWindow;
         _SafeStr_8270 = _SafeStr_5269.getChildByName("icon") as IStaticBitmapWrapperWindow;
         _SafeStr_5317 = _loc4_.getListItemByName("thread_pin") as IRegionWindow;
         _SafeStr_7523 = _SafeStr_5317.getChildByName("icon") as IStaticBitmapWrapperWindow;
         _headerRegion.addEventListener("WME_CLICK",onGoToFirstUnread);
         _SafeStr_6305.addEventListener("WME_CLICK",onGoToFirstUnread);
         _SafeStr_5113.addEventListener("WME_CLICK",onDeleteOrUndelete);
         _SafeStr_5384.addEventListener("WME_CLICK",onReport);
         _SafeStr_5269.addEventListener("WME_CLICK",onToggleLock);
         _SafeStr_5317.addEventListener("WME_CLICK",onToggleSticky);
      }
      
      private static function getThreadColor(param1:int, param2:int) : uint
      {
         switch(param1)
         {
            case 10:
               return 4289374890;
            case 20:
               return 4294946981;
            case 0:
            case 1:
            default:
               return (param2 + 1) % 2 ? 4293852927 : 4289914618;
         }
      }
      
      public function bind(param1:GroupForumView) : void
      {
         _SafeStr_4684 = param1;
         _SafeStr_4593 = _SafeStr_4684.controller;
      }
      
      public function initialize(param1:_SafeCls_3304, param2:ThreadsListData, param3:_SafeCls_3284, param4:int) : void
      {
         _SafeStr_4633 = param1;
         _SafeStr_5145 = param2;
         _SafeStr_4866 = param3.threadId;
         _window.name = "thread_" + param3.threadId;
         var _loc10_:int = param3.state;
         var _loc8_:Boolean = _SafeStr_4633.canModerate;
         var _loc6_:Boolean = _SafeStr_4633.isStaff;
         var _loc7_:int = param3.nMessages - _SafeStr_4593.getThreadLastReadMessageIndex(param3.threadId) - 1;
         var _loc5_:uint = getThreadColor(_loc10_,param4);
         _SafeStr_6770.id = param3.threadId;
         _SafeStr_6770.color = _loc5_;
         var _loc9_:String = param3.header;
         if(_loc9_ == "")
         {
            _loc9_ = "(No Subject)";
         }
         if(_loc10_ > 1 && !_loc8_ && !_loc6_)
         {
            _loc9_ = getModerationMessage(param3);
         }
         _header.bold = _loc7_ > 0;
         _header.text = _loc9_;
         _headerRegion.id = param3.threadId;
         _details.caption = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.thread_details","","thread_author_id",param3.threadAuthorId,"thread_author_name",param3.threadAuthorName,"last_author_id",param3.lastMessageAuthorId,"last_author_name",param3.lastMessageAuthorName,"creation_time",_SafeStr_4684.getAsDaysHoursMinutes(param3.creationTimeAsSecondsAgo),"update_time",_SafeStr_4684.getAsDaysHoursMinutes(param3.lastMessageTimeAsSecondsAgo));
         _SafeStr_6601.id = param3.threadId;
         _SafeStr_6601.color = _loc5_;
         _SafeStr_6305.id = param3.threadId;
         _messages1.bold = _loc7_ > 0;
         _messages1.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.thread_details1","","total_messages",param3.nMessages,"new_messages",_loc7_);
         _messages2.bold = _loc7_ > 0;
         _messages2.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.thread_details2","","total_messages",param3.nMessages,"new_messages",_loc7_);
         _buttonContainer.id = param3.threadId;
         _buttonContainer.color = _loc5_;
         handleButtonVisibility(param3,_loc10_);
         _buttonContainer.color = _loc5_;
         _SafeStr_6113.id = param3.threadId;
         _SafeStr_6113.color = _loc5_;
         handleLeftButtonsVisibility(param3);
         _SafeStr_6113.color = _loc5_;
      }
      
      private function handleButtonVisibility(param1:_SafeCls_3284, param2:int) : void
      {
         var _loc5_:Boolean = _SafeStr_4633.canModerate;
         var _loc4_:Boolean = _SafeStr_4633.isStaff;
         var _loc3_:Boolean = _SafeStr_4633.canReport;
         _SafeStr_5113.visible = true;
         _SafeStr_5113.enable();
         _SafeStr_6495.assetUri = "forum_forum_hide";
         if(_loc5_ || _loc4_)
         {
            switch(param2 - 10)
            {
               case 0:
                  _SafeStr_6495.assetUri = "forum_forum_unhide";
                  break;
               case 10:
                  if(_loc4_)
                  {
                     _SafeStr_6495.assetUri = "forum_forum_unhide";
                     break;
                  }
                  _SafeStr_5113.visible = false;
                  _SafeStr_5113.disable();
            }
         }
         else
         {
            _SafeStr_5113.visible = false;
            _SafeStr_5113.disable();
         }
         _SafeStr_5384.visible = _loc5_ || _loc4_ || _loc3_;
         if(_SafeStr_5384.visible)
         {
            _SafeStr_5384.enable();
         }
         else
         {
            _SafeStr_5384.disable();
         }
      }
      
      private function handleLeftButtonsVisibility(param1:_SafeCls_3284) : void
      {
         var _loc3_:Boolean = _SafeStr_4633.canModerate;
         var _loc2_:Boolean = _SafeStr_4633.isStaff;
         _SafeStr_8270.assetUri = param1.isLocked ? "forum_forum_locked" : "forum_forum_unlocked";
         if(_loc3_ || _loc2_)
         {
            _SafeStr_5269.visible = true;
            _SafeStr_5269.enable();
         }
         else
         {
            _SafeStr_5269.visible = param1.isLocked;
            _SafeStr_5269.disable();
         }
         _SafeStr_7523.assetUri = param1.isSticky ? "forum_forum_pinned" : "forum_forum_unpinned";
         if(_loc3_ || _loc2_)
         {
            _SafeStr_5317.visible = true;
            _SafeStr_5317.enable();
         }
         else
         {
            _SafeStr_5317.visible = param1.isSticky;
            _SafeStr_5317.disable();
         }
      }
      
      private function getModerationMessage(param1:_SafeCls_3284) : String
      {
         switch(param1.state - 10)
         {
            case 0:
               return _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.thread_hidden_by_admin","","admin_name",param1.adminName);
            case 10:
               return _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.thread_hidden_by_staff","","admin_name",param1.adminName);
            default:
               return null;
         }
      }
      
      private function onToggleLock(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_3284 = _SafeStr_5145 == null ? null : _SafeStr_5145.threadsById[_SafeStr_4866];
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_4593.lockThread(_SafeStr_4633,_SafeStr_4866,!_loc2_.isLocked,_loc2_.isSticky);
      }
      
      private function onToggleSticky(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_3284 = _SafeStr_5145 == null ? null : _SafeStr_5145.threadsById[_SafeStr_4866];
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_4593.stickThread(_SafeStr_4633,_SafeStr_4866,_loc2_.isLocked,!_loc2_.isSticky);
      }
      
      private function onReport(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4866 > 0)
         {
            _SafeStr_4593.reportThread(_SafeStr_4633,_SafeStr_4866);
         }
      }
      
      private function onDeleteOrUndelete(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_3284 = _SafeStr_5145 == null ? null : _SafeStr_5145.threadsById[_SafeStr_4866];
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.state == 10 || _loc2_.state == 20 && _SafeStr_4633.isStaff)
         {
            _SafeStr_4593.unDeleteThread(_SafeStr_4633,_SafeStr_4866);
         }
         else
         {
            _SafeStr_4593.deleteThread(_SafeStr_4633,_SafeStr_4866);
         }
      }
      
      private function onGoToFirstUnread(param1:WindowMouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_3284 = _SafeStr_5145 == null ? null : _SafeStr_5145.threadsById[_SafeStr_4866];
         if(_loc3_ != null)
         {
            _loc2_ = Math.min(_SafeStr_4593.getThreadLastReadMessageIndex(_SafeStr_4866) + 1,_loc3_.nMessages - 1);
            _SafeStr_4593.goToMessageIndex(_SafeStr_4633.groupId,_SafeStr_4866,_loc2_);
         }
      }
      
      public function recycle() : void
      {
         _SafeStr_4633 = null;
         _SafeStr_5145 = null;
         _SafeStr_4866 = 0;
         _window.name = "";
         _SafeStr_6770.id = 0;
         _headerRegion.id = 0;
         _SafeStr_6601.id = 0;
         _SafeStr_6305.id = 0;
         _buttonContainer.id = 0;
         _SafeStr_6113.id = 0;
         _header.bold = false;
         _header.text = "";
         _details.caption = "";
         _messages1.bold = false;
         _messages1.text = "";
         _messages2.bold = false;
         _messages2.text = "";
         _SafeStr_5113.visible = true;
         _SafeStr_5113.enable();
         _SafeStr_5384.visible = true;
         _SafeStr_5384.enable();
         _SafeStr_5269.visible = true;
         _SafeStr_5269.enable();
         _SafeStr_5317.visible = true;
         _SafeStr_5317.enable();
      }
      
      public function get threadId() : int
      {
         return _SafeStr_4866;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _headerRegion.removeEventListener("WME_CLICK",onGoToFirstUnread);
         _SafeStr_6305.removeEventListener("WME_CLICK",onGoToFirstUnread);
         _SafeStr_5113.removeEventListener("WME_CLICK",onDeleteOrUndelete);
         _SafeStr_5384.removeEventListener("WME_CLICK",onReport);
         _SafeStr_5269.removeEventListener("WME_CLICK",onToggleLock);
         _SafeStr_5317.removeEventListener("WME_CLICK",onToggleSticky);
         _window.dispose();
         _window = null;
         _SafeStr_7523 = null;
         _SafeStr_5317 = null;
         _SafeStr_8270 = null;
         _SafeStr_5269 = null;
         _SafeStr_6113 = null;
         _SafeStr_5384 = null;
         _SafeStr_6495 = null;
         _SafeStr_5113 = null;
         _buttonContainer = null;
         _messages2 = null;
         _messages1 = null;
         _SafeStr_6305 = null;
         _SafeStr_6601 = null;
         _details = null;
         _headerRegion = null;
         _header = null;
         _SafeStr_6770 = null;
         _SafeStr_5145 = null;
         _SafeStr_4633 = null;
         _SafeStr_4593 = null;
         _SafeStr_4684 = null;
         _SafeStr_4866 = 0;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4633 = "_-Gu"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_5113 = "_-62X"
 * @identifier _SafeStr_5145 = "_-c1b"
 * @identifier _SafeStr_5269 = "_-rp"
 * @identifier _SafeStr_5317 = "_-V1x"
 * @identifier _SafeStr_5384 = "_-7R"
 * @identifier _SafeStr_6113 = "_-Yj"
 * @identifier _SafeStr_6305 = "_-F1k"
 * @identifier _SafeStr_6495 = "_-627"
 * @identifier _SafeStr_6601 = "_-Y1C"
 * @identifier _SafeStr_6770 = "_-j4"
 * @identifier _SafeStr_7523 = "_-5G"
 * @identifier _SafeStr_8270 = "_-w1x"
 */
