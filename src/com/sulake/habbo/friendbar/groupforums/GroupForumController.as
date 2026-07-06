package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2810._SafeCls_3652;
   import _SafePkg_2810._SafeCls_3665;
   import _SafePkg_2810._SafeCls_3251;
   import _SafePkg_2810._SafeCls_3133;
   import _SafePkg_2810._SafeCls_3961;
   import _SafePkg_2810._SafeCls_3248;
   import _SafePkg_2810._SafeCls_2809;
   import _SafePkg_2810._SafeCls_3087;
   import _SafePkg_2810._SafeCls_2906;
   import _SafePkg_2439._SafeCls_3529;
   import _SafePkg_2439._SafeCls_2948;
   import _SafePkg_2439._SafeCls_3919;
   import _SafePkg_2439._SafeCls_2791;
   import _SafePkg_2439._SafeCls_3231;
   import _SafePkg_2439._SafeCls_2438;
   import _SafePkg_2439._SafeCls_2984;
   import _SafePkg_2439._SafeCls_2730;
   import _SafePkg_2439._SafeCls_3696;
   import _SafePkg_2439._SafeCls_3100;
   import _SafePkg_2439._SafeCls_2586;
   import _SafePkg_2439._SafeCls_2662;
   import _SafePkg_2470._SafeCls_3561;
   import _SafePkg_2470._SafeCls_2745;
   import _SafePkg_2470._SafeCls_3180;
   import _SafePkg_2470._SafeCls_3813;
   import _SafePkg_2470._SafeCls_2774;
   import _SafePkg_2470._SafeCls_2934;
   import _SafePkg_2470._SafeCls_3303;
   import _SafePkg_2470._SafeCls_3304;
   import _SafePkg_2470._SafeCls_3284;
   import _SafePkg_2470._SafeCls_3347;
   import _SafePkg_2470._SafeCls_2469;
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class GroupForumController extends _SafeCls_50 implements _SafeCls_2182, ILinkEventTracker
   {
      
      public static const FORUMS_LIST_CODE_ACTIVE:int = 0;
      
      public static const FORUMS_LIST_CODE_POPULAR:int = 1;
      
      public static const FORUMS_LIST_CODE_MY_FORUMS:int = 2;
      
      public static const NO_ID:int = -1;
      
      private var _configurationManager:_SafeCls_49;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _windowManager:_SafeCls_63;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _help:IHabboHelp;
      
      private var _notifications:_SafeCls_180;
      
      private var _soundManager:_SafeCls_95;
      
      private var _habboTracking:_SafeCls_72;
      
      private var _SafeStr_4684:GroupForumView;
      
      private var _SafeStr_6564:ComposeMessageView;
      
      private var _SafeStr_10136:ForumSettingsView;
      
      private var _requestedForumsListCode:int = -1;
      
      private var _SafeStr_5919:int = -1;
      
      private var _SafeStr_4633:_SafeCls_3304;
      
      private var _SafeStr_6631:int;
      
      private var _SafeStr_5092:int = 0;
      
      private var _SafeStr_4954:ForumsListData;
      
      private var _SafeStr_5145:ThreadsListData;
      
      private var _SafeStr_6135:MessagesListData;
      
      private var _lastReadMessageIndexByThread:Dictionary = new Dictionary();
      
      private var _SafeStr_7745:int = -1;
      
      private var _SafeStr_7586:int;
      
      private var _lastPostTime:int = -30000;
      
      private var _SafeStr_8107:int = 0;
      
      private var _SafeStr_6173:Timer;
      
      public function GroupForumController(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      public function get composeMessageView() : ComposeMessageView
      {
         return _SafeStr_6564;
      }
      
      public function set composeMessageView(param1:ComposeMessageView) : void
      {
         _SafeStr_6564 = param1;
      }
      
      public function get forumSettingsView() : ForumSettingsView
      {
         return _SafeStr_10136;
      }
      
      public function set forumSettingsView(param1:ForumSettingsView) : void
      {
         _SafeStr_10136 = param1;
      }
      
      public function get notifications() : _SafeCls_180
      {
         return _notifications;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get lastPostTime() : int
      {
         return _lastPostTime;
      }
      
      public function get unreadForumsCount() : int
      {
         return _SafeStr_8107;
      }
      
      public function get tracking() : _SafeCls_72
      {
         return _habboTracking;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboConfigurationManager(),function(param1:_SafeCls_49):void
         {
            _configurationManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _help = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_95):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _habboTracking = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),null)]);
      }
      
      override protected function initComponent() : void
      {
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3961(onForumsList));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3652(onThreadList));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2809(onForumData));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3665(onUnreadForumsCountMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3133(onPostMessageMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3087(onPostThreadMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3248(onUpdateThread));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3251(onUpdateMessage));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2906(onThreadMessageList));
         context.addLinkEventTracker(this);
         startPollingForUnreadForumsCount();
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_6173 != null)
         {
            _SafeStr_6173.stop();
            _SafeStr_6173 = null;
         }
         super.dispose();
      }
      
      private function startPollingForUnreadForumsCount() : void
      {
         var _loc1_:int = _configurationManager.getInteger("groupforum.poll.period",300);
         _SafeStr_6173 = new Timer(_loc1_ * 1000,0);
         _SafeStr_6173.addEventListener("timer",onUnreadForumsCountUpdateTimerEvent);
         _SafeStr_6173.start();
         onUnreadForumsCountUpdateTimerEvent(null);
      }
      
      public function openGroupForum(param1:int) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         initForum(param1);
         requestThreadList(param1,0);
      }
      
      public function get linkPattern() : String
      {
         return "groupforum/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(!_communicationManager)
         {
            return;
         }
         var _loc3_:Array = param1.split("/");
         if(_loc3_.length < 2)
         {
            return;
         }
         if(_loc3_[1] == "list")
         {
            if(_loc3_.length == 3)
            {
               switch(_loc3_[2])
               {
                  case "active":
                     _loc5_ = 0;
                     break;
                  case "popular":
                     _loc5_ = 1;
                     break;
                  case "my":
                     _loc5_ = 2;
                     break;
                  default:
                     return;
               }
               openForumsList(_loc5_);
            }
         }
         else
         {
            _loc6_ = int(_loc3_[1]);
            if(_loc6_ == 0)
            {
               return;
            }
            _SafeStr_4954 = null;
            if(_loc3_.length == 2)
            {
               openGroupForum(_loc6_);
            }
            else
            {
               _loc2_ = int(_loc3_[2]);
               _loc4_ = 0;
               if(_loc3_.length > 3)
               {
                  _loc4_ = int(_loc3_[3]);
               }
               initForum(_loc6_);
               _communicationManager.connection.send(new _SafeCls_2586(_loc6_,_loc2_));
               goToMessageIndex(_loc6_,_loc2_,_loc4_);
            }
         }
      }
      
      public function openForumsList(param1:int, param2:int = 0) : void
      {
         markForumAsRead();
         _requestedForumsListCode = param1;
         _SafeStr_5919 = -1;
         _communicationManager.connection.send(new _SafeCls_2791(param1,param2,20));
      }
      
      private function onForumsList(param1:_SafeCls_3961) : void
      {
         var _loc3_:_SafeCls_2745 = param1.getParser();
         var _loc2_:ForumsListData = new ForumsListData(_loc3_);
         if(_SafeStr_4633 != null && _SafeStr_5092 > 0)
         {
            _loc2_.updateUnreadMessages(_SafeStr_4633,_SafeStr_5092);
         }
         if(_loc2_.listCode == 2)
         {
            updateUnreadForumsCount(_loc2_.unreadForumsCount);
         }
         if(_requestedForumsListCode != _loc2_.listCode)
         {
            return;
         }
         _SafeStr_4954 = _loc2_;
         if(!_SafeStr_4684)
         {
            _SafeStr_4684 = new GroupForumView(this);
         }
         _SafeStr_4684.openForumsList(_SafeStr_4954);
      }
      
      private function initForum(param1:int) : void
      {
         markForumAsRead();
         _requestedForumsListCode = -1;
         _SafeStr_5919 = param1;
         _SafeStr_5092 = 0;
         _communicationManager.connection.send(new _SafeCls_3529(param1));
      }
      
      private function onForumData(param1:_SafeCls_2809) : void
      {
         var _loc2_:_SafeCls_481 = null;
         var _loc3_:String = null;
         var _loc4_:_SafeCls_3304 = param1.getParser().forumData;
         if(_SafeStr_5919 != _loc4_.groupId)
         {
            return;
         }
         if(!_loc4_.canRead)
         {
            if(_SafeStr_4684 != null)
            {
               _SafeStr_4684.dispose();
            }
            _SafeStr_4633 = null;
            _SafeStr_5919 = 0;
            _loc2_ = new _SafeCls_481();
            _loc3_ = localizationManager.getLocalization("groupforum.view.error.operation_read");
            _loc2_.add("message",localizationManager.getLocalizationWithParams("groupforum.view.error." + _loc4_.readPermissionError,"","operation",_loc3_));
            notifications.showNotification("forums.error.access_denied",_loc2_);
            return;
         }
         _SafeStr_4633 = _loc4_;
         _SafeStr_5092 = _loc4_.lastReadMessageId;
      }
      
      public function requestThreadList(param1:int, param2:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_2948(param1,param2,20));
         }
      }
      
      private function onThreadList(param1:_SafeCls_3652) : void
      {
         var _loc2_:_SafeCls_2774 = param1.getParser();
         if(_SafeStr_4633 == null || _SafeStr_4633.groupId != _loc2_.groupId)
         {
            return;
         }
         _SafeStr_5145 = new ThreadsListData(_SafeStr_4633.totalThreads,_loc2_.startIndex,_loc2_.threads);
         if(!_SafeStr_4684)
         {
            _SafeStr_4684 = new GroupForumView(this);
         }
         _SafeStr_4684.openThreadList(_SafeStr_4954,_SafeStr_4633,_SafeStr_5145);
      }
      
      public function requestThreadMessageList(param1:int, param2:int, param3:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_2438(param1,param2,param3,20));
         }
      }
      
      private function onThreadMessageList(param1:_SafeCls_2906) : void
      {
         var _loc6_:_SafeCls_3561 = null;
         var _loc3_:_SafeCls_2469 = param1.getParser();
         if(_SafeStr_4633 == null || _SafeStr_4633.groupId != _loc3_.groupId || _SafeStr_5145 == null)
         {
            return;
         }
         _SafeStr_6631 = _loc3_.threadId;
         var _loc2_:_SafeCls_3284 = _SafeStr_5145.threadsById[_SafeStr_6631];
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = _loc3_.startIndex;
         var _loc5_:int = _loc2_.nMessages;
         _SafeStr_6135 = new MessagesListData(_SafeStr_6631,_loc5_,_loc4_,_loc3_.messages);
         if(!_SafeStr_4684)
         {
            _SafeStr_4684 = new GroupForumView(this);
         }
         _SafeStr_4684.openMessagesList(_SafeStr_4954,_SafeStr_4633,_SafeStr_5145,_SafeStr_6135);
         if(_loc3_.messages.length > 0)
         {
            _loc6_ = _SafeCls_3561(_loc3_.messages[_loc3_.messages.length - 1]);
            if(_loc6_)
            {
               updateUnreadMessageCounts(_loc6_.messageId,_loc6_.threadId,_loc6_.messageIndex);
            }
         }
      }
      
      public function updateForumSettings(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_2662(param1,param2,param3,param4,param5));
         }
      }
      
      public function postNewThread(param1:int, param2:String, param3:String) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_3231(param1,0,param2,param3));
            _lastPostTime = getTimer();
         }
      }
      
      private function onPostThreadMessage(param1:_SafeCls_3087) : void
      {
         var _loc3_:_SafeCls_3303 = null;
         var _loc2_:_SafeCls_3347 = _SafeCls_3347(param1.getParser());
         if(_SafeStr_6564)
         {
            _SafeStr_6564.dispose();
         }
         if(_SafeStr_4633 != null && _SafeStr_4633.groupId == _loc2_.groupId)
         {
            updateUnreadMessageCounts(_loc2_.thread.lastMessageId,_loc2_.thread.threadId,_loc2_.thread.nMessages - 1);
         }
         if(_SafeStr_4954 != null)
         {
            _loc3_ = _SafeStr_4954.getForumData(_loc2_.groupId);
            if(_loc3_ != null)
            {
               _loc3_.addNewThread(_loc2_.thread);
            }
         }
         if(_SafeStr_4684 == null)
         {
            return;
         }
         if(_SafeStr_4633 == null || _loc2_.groupId != _SafeStr_4633.groupId)
         {
            return;
         }
         requestThreadList(_SafeStr_4633.groupId,0);
      }
      
      public function postNewMessage(param1:int, param2:int, param3:String) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_3231(param1,param2,"",param3));
            _lastPostTime = getTimer();
         }
      }
      
      private function onPostMessageMessage(param1:_SafeCls_3133) : void
      {
         if(_SafeStr_6564)
         {
            _SafeStr_6564.dispose();
         }
         if(_SafeStr_4684 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3180 = _SafeCls_3180(param1.getParser());
         if(_SafeStr_4633 == null || _loc2_.groupId != _SafeStr_4633.groupId || _loc2_.threadId != _SafeStr_6631)
         {
            return;
         }
         var _loc3_:int = _loc2_.message.messageIndex - _loc2_.message.messageIndex % 20;
         requestThreadMessageList(_SafeStr_4633.groupId,_SafeStr_6631,_loc3_);
      }
      
      public function deleteThread(param1:_SafeCls_3304, param2:int) : void
      {
         var _loc3_:int = 0;
         if(_communicationManager)
         {
            if(param1.canModerate)
            {
               _loc3_ = 10;
            }
            if(param1.isStaff)
            {
               _loc3_ = 20;
            }
            _communicationManager.connection.send(new _SafeCls_2730(param1.groupId,param2,_loc3_));
         }
      }
      
      public function unDeleteThread(param1:_SafeCls_3303, param2:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_2730(param1.groupId,param2,1));
         }
      }
      
      public function lockThread(param1:_SafeCls_3303, param2:int, param3:Boolean, param4:Boolean) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_3919(param1.groupId,param2,param3,param4));
         }
      }
      
      public function stickThread(param1:_SafeCls_3303, param2:int, param3:Boolean, param4:Boolean) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_3919(param1.groupId,param2,param3,param4));
         }
      }
      
      public function reportThread(param1:_SafeCls_3303, param2:int) : void
      {
         if(_help)
         {
            _help.reportThread(param1.groupId,param2);
         }
      }
      
      private function onUpdateThread(param1:_SafeCls_3248) : void
      {
         var _loc2_:_SafeCls_3813 = param1.getParser();
         if(_SafeStr_4633 == null || _SafeStr_4633.groupId != _loc2_.groupId)
         {
            return;
         }
         var _loc3_:_SafeCls_3284 = _loc2_.thread;
         if(_SafeStr_5145 && _SafeStr_4684)
         {
            if(_SafeStr_5145.updateThread(_loc3_))
            {
               _SafeStr_4684.updateThread(_loc3_);
               return;
            }
         }
         _SafeStr_5145 = new ThreadsListData(1,0,[_loc3_]);
      }
      
      public function deleteMessage(param1:_SafeCls_3304, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         if(_communicationManager)
         {
            _loc4_ = 10;
            if(param1.isStaff)
            {
               _loc4_ = 20;
            }
            _communicationManager.connection.send(new _SafeCls_2984(_SafeStr_4633.groupId,param2,param3,_loc4_));
         }
      }
      
      public function unDeleteMessage(param1:_SafeCls_3303, param2:int, param3:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_2984(param1.groupId,param2,param3,1));
         }
      }
      
      public function reportMessage(param1:_SafeCls_3303, param2:int, param3:int) : void
      {
         if(_help)
         {
            _help.reportMessage(param1.groupId,param2,param3);
         }
      }
      
      private function onUpdateMessage(param1:_SafeCls_3251) : void
      {
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_3561 = null;
         var _loc3_:_SafeCls_2934 = param1.getParser();
         if(_SafeStr_4633 == null || _SafeStr_4633.groupId != _loc3_.groupId || _SafeStr_6631 != _loc3_.threadId)
         {
            return;
         }
         var _loc2_:_SafeCls_3561 = _loc3_.message;
         var _loc4_:Array = _SafeStr_6135["messages"];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc5_];
            if(_loc6_.messageId == _loc2_.messageId)
            {
               _loc4_[_loc5_] = _loc2_;
               if(_SafeStr_4684)
               {
                  _SafeStr_4684.updateMessage(_loc2_);
               }
               return;
            }
            _loc5_++;
         }
      }
      
      public function goToMessageIndex(param1:int, param2:int, param3:int) : void
      {
         _SafeStr_7745 = param2;
         var _loc4_:int = Math.floor(param3 / 20);
         _SafeStr_7586 = param3 % 20;
         requestThreadMessageList(param1,param2,_loc4_ * 20);
      }
      
      public function getUserInfo(param1:int) : void
      {
         if(_communicationManager)
         {
            _communicationManager.connection.send(new _SafeCls_2154(param1));
         }
      }
      
      public function closeMainView() : void
      {
         markForumAsRead();
         _SafeStr_4684 = null;
         _SafeStr_4633 = null;
         _requestedForumsListCode = -1;
         _SafeStr_5919 = -1;
      }
      
      public function markForumAsRead(param1:Boolean = false) : void
      {
         var _loc2_:_SafeCls_3696 = null;
         if(_communicationManager && _SafeStr_4633)
         {
            if(param1 || _SafeStr_5092 > _SafeStr_4633.lastReadMessageId)
            {
               _loc2_ = new _SafeCls_3696();
               if(param1)
               {
                  _loc2_.add(_SafeStr_4633.groupId,Math.max(_SafeStr_4633.totalMessages,_SafeStr_5092),_SafeStr_5092 == 0);
               }
               else
               {
                  _loc2_.add(_SafeStr_4633.groupId,_SafeStr_5092,false);
               }
               _communicationManager.connection.send(_loc2_);
            }
         }
         _SafeStr_5092 = 0;
         _lastReadMessageIndexByThread = new Dictionary();
      }
      
      public function markForumsAsRead() : void
      {
         var _loc1_:_SafeCls_3696 = null;
         if(_communicationManager && _SafeStr_4954)
         {
            _loc1_ = new _SafeCls_3696();
            for each(var _loc2_ in _SafeStr_4954.forums)
            {
               if(_loc2_.unreadMessages > 0)
               {
                  _loc1_.add(_loc2_.groupId,_loc2_.totalMessages,true);
               }
            }
            if(_loc1_.size > 0)
            {
               _communicationManager.connection.send(_loc1_);
               updateUnreadForumsCount(0);
            }
         }
      }
      
      public function getThreadLastReadMessageIndex(param1:int) : int
      {
         var _loc3_:_SafeCls_3284 = null;
         var _loc2_:* = _lastReadMessageIndexByThread[param1];
         if(_loc2_ != null)
         {
            return int(_loc2_);
         }
         if(_SafeStr_5145)
         {
            _loc3_ = _SafeStr_5145.threadsById[param1];
            if(_loc3_)
            {
               return _loc3_.nMessages - _loc3_.nUnreadMessages - 1;
            }
         }
         return -1;
      }
      
      public function updateUnreadMessageCounts(param1:int, param2:int, param3:int) : void
      {
         if(param1 > _SafeStr_5092)
         {
            _SafeStr_5092 = param1;
            if(_SafeStr_4954)
            {
               _SafeStr_4954.updateUnreadMessages(_SafeStr_4633,param1);
               if(_SafeStr_4954.listCode == 2)
               {
                  updateUnreadForumsCount(_SafeStr_4954.unreadForumsCount);
               }
            }
         }
         _lastReadMessageIndexByThread[param2] = param3;
      }
      
      public function getGoToMessageIndex() : int
      {
         return _SafeStr_7586;
      }
      
      public function getGoToThreadId() : int
      {
         return _SafeStr_7745;
      }
      
      public function resetGoTo() : void
      {
         _SafeStr_7745 = -1;
         _SafeStr_7586 = -1;
      }
      
      public function updateUnreadForumsCount(param1:int) : void
      {
         if(_SafeStr_8107 == param1)
         {
            return;
         }
         if(param1 > _SafeStr_8107)
         {
            if(_soundManager != null)
            {
            }
         }
         _SafeStr_8107 = param1;
         events.dispatchEvent(new UnseenForumsCountUpdatedEvent("UNSEEN_FORUMS_COUNT",param1));
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.updateUnreadForumsCount(param1);
         }
      }
      
      private function onUnreadForumsCountUpdateTimerEvent(param1:TimerEvent) : void
      {
         if(_SafeStr_4684 != null)
         {
            _communicationManager.connection.send(new _SafeCls_2791(2,0,20));
         }
         else
         {
            _communicationManager.connection.send(new _SafeCls_3100());
         }
      }
      
      private function onUnreadForumsCountMessage(param1:_SafeCls_3665) : void
      {
         updateUnreadForumsCount(param1.getParser().unreadForumsCount);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2182 = "_-Y2A"
 * @identifier _SafeCls_2438 = "_-5u"
 * @identifier _SafeCls_2469 = "_-r1i"
 * @identifier _SafeCls_2586 = "_-Ux"
 * @identifier _SafeCls_2662 = "_-Vc"
 * @identifier _SafeCls_2730 = "_-AZ"
 * @identifier _SafeCls_2745 = "_-H4"
 * @identifier _SafeCls_2774 = "_-Q1X"
 * @identifier _SafeCls_2791 = "_-32s"
 * @identifier _SafeCls_2809 = "_-Y2i"
 * @identifier _SafeCls_2906 = "_-s14"
 * @identifier _SafeCls_2934 = "_-Q21"
 * @identifier _SafeCls_2948 = "_-21T"
 * @identifier _SafeCls_2984 = "_-61I"
 * @identifier _SafeCls_3087 = "_-bu"
 * @identifier _SafeCls_3100 = "_-HF"
 * @identifier _SafeCls_3133 = "_-IR"
 * @identifier _SafeCls_3180 = "_-I2l"
 * @identifier _SafeCls_3231 = "_-4M"
 * @identifier _SafeCls_3248 = "_-S2f"
 * @identifier _SafeCls_3251 = "_-I1u"
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafeCls_3347 = "_-pq"
 * @identifier _SafeCls_3529 = "_-21A"
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafeCls_3652 = "_-3n"
 * @identifier _SafeCls_3665 = "_-41Q"
 * @identifier _SafeCls_3696 = "_-H2X"
 * @identifier _SafeCls_3813 = "_-L2d"
 * @identifier _SafeCls_3919 = "_-21U"
 * @identifier _SafeCls_3961 = "_-N2A"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2439 = "_-82k"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafePkg_2810 = "_-4K"
 * @identifier _SafeStr_4633 = "_-Gu"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_4954 = "_-mT"
 * @identifier _SafeStr_5092 = "_-D2I"
 * @identifier _SafeStr_5145 = "_-c1b"
 * @identifier _SafeStr_5919 = "_-X1I"
 * @identifier _SafeStr_6135 = "_-eA"
 * @identifier _SafeStr_6173 = "_-N3"
 * @identifier _SafeStr_6564 = "_-TG"
 * @identifier _SafeStr_6631 = "_-P1G"
 * @identifier _SafeStr_7586 = "_-m1p"
 * @identifier _SafeStr_7745 = "_-Oj"
 * @identifier _SafeStr_8107 = "_-VK"
 * @identifier _SafeStr_10136 = "_-Rs"
 */
