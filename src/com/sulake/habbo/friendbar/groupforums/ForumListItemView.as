package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3303;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class ForumListItemView implements _SafeCls_47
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
      
      private var _badgeWidget:_SafeCls_2654;
      
      private var _groupId:int;
      
      public function ForumListItemView(param1:_SafeCls_1828, param2:GroupForumView)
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
         _badgeWidget = _SafeCls_2270(_window.findChildByName("group_icon")).widget as _SafeCls_2654;
         _headerRegion.addEventListener("WME_CLICK",onOpenForum);
         _SafeStr_6305.addEventListener("WME_CLICK",onOpenForum);
      }
      
      public function bind(param1:GroupForumView) : void
      {
         _SafeStr_4684 = param1;
         _SafeStr_4593 = _SafeStr_4684.controller;
      }
      
      public function initialize(param1:_SafeCls_3303, param2:int) : void
      {
         var _loc3_:int = param1.unreadMessages;
         _groupId = param1.groupId;
         _window.name = "forum_" + param1.groupId;
         _window.color = (param2 + 1) % 2 ? 4293852927 : 4289914618;
         _SafeStr_6770.id = param1.groupId;
         _headerRegion.id = param1.groupId;
         _header.bold = _loc3_ > 0;
         _header.text = param1.name;
         _details.caption = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.forum_details","","rating",param1.leaderboardScore,"last_author_id",param1.lastMessageAuthorId,"last_author_name",param1.lastMessageAuthorName,"update_time",_SafeStr_4684.getAsDaysHoursMinutes(param1.lastMessageTimeAsSecondsAgo));
         _SafeStr_6601.id = param1.groupId;
         _SafeStr_6305.id = param1.groupId;
         _messages1.bold = _loc3_ > 0;
         _messages1.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.thread_details1","","total_messages",param1.totalMessages,"new_messages",_loc3_);
         _messages2.bold = _loc3_ > 0;
         _messages2.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("groupforum.view.thread_details2","","total_messages",param1.totalMessages,"new_messages",_loc3_);
         _badgeWidget.badgeId = param1.icon;
         _badgeWidget.groupId = param1.groupId;
         _badgeWidget.type = "group";
      }
      
      public function recycle() : void
      {
         _groupId = 0;
         _window.name = "";
         _SafeStr_6770.id = 0;
         _headerRegion.id = 0;
         _SafeStr_6601.id = 0;
         _SafeStr_6305.id = 0;
         _header.bold = false;
         _header.text = "";
         _details.caption = "";
         _messages1.bold = false;
         _messages1.text = "";
         _messages2.bold = false;
         _messages2.text = "";
      }
      
      private function onOpenForum(param1:WindowMouseEvent) : void
      {
         if(_groupId > 0)
         {
            _SafeStr_4593.openGroupForum(_groupId);
         }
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
         _headerRegion.removeEventListener("WME_CLICK",onOpenForum);
         _SafeStr_6305.removeEventListener("WME_CLICK",onOpenForum);
         _window.dispose();
         _window = null;
         _badgeWidget = null;
         _messages2 = null;
         _messages1 = null;
         _SafeStr_6305 = null;
         _SafeStr_6601 = null;
         _details = null;
         _headerRegion = null;
         _header = null;
         _SafeStr_6770 = null;
         _SafeStr_4593 = null;
         _SafeStr_4684 = null;
         _groupId = 0;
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
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_6305 = "_-F1k"
 * @identifier _SafeStr_6601 = "_-Y1C"
 * @identifier _SafeStr_6770 = "_-j4"
 */
