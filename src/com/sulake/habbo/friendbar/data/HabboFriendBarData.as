package com.sulake.habbo.friendbar.data
{
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1727._SafeCls_3196;
   import _SafePkg_1727._SafeCls_2579;
   import _SafePkg_1789._SafeCls_1949;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_1789._SafeCls_3517;
   import _SafePkg_1755._SafeCls_3059;
   import _SafePkg_1755._SafeCls_2817;
   import _SafePkg_1755._SafeCls_1887;
   import _SafePkg_1755._SafeCls_1765;
   import _SafePkg_1764._SafeCls_2278;
   import _SafePkg_1764._SafeCls_2047;
   import _SafePkg_1764._SafeCls_1979;
   import _SafePkg_1764._SafeCls_1877;
   import _SafePkg_1764._SafeCls_2895;
   import _SafePkg_1764._SafeCls_1774;
   import _SafePkg_1764._SafeCls_1936;
   import _SafePkg_1764._SafeCls_2033;
   import _SafePkg_1764._SafeCls_3491;
   import _SafePkg_1764._SafeCls_2280;
   import _SafePkg_1764._SafeCls_1763;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.friendbar.events.ActiveConversationsCountEvent;
   import com.sulake.habbo.friendbar.events.FindFriendsNotificationEvent;
   import com.sulake.habbo.friendbar.events.FriendBarUpdateEvent;
   import com.sulake.habbo.friendbar.events.FriendRequestUpdateEvent;
   import com.sulake.habbo.friendbar.events.NewMessageEvent;
   import com.sulake.habbo.friendbar.events.NotificationEvent;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.friendlist.events.FriendRequestEvent;
   import com.sulake.habbo.messenger._SafeCls_96;
   import com.sulake.habbo.messenger.events.ActiveConversationEvent;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.utils.WindowToggle;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboMessenger;
   import com.sulake.iid.IIDHabboTracking;
   
   public class HabboFriendBarData extends _SafeCls_50 implements _SafeCls_1720
   {
      
      private static const SHOW_OFFLINE_FRIENDS:Boolean = false;
      
      private static const SORT_ALPHABETICALLY:Boolean = false;
      
      private static const TRACKING_EVENT_CATEGORY:String = "Navigation";
      
      private static const TRACKING_EVENT_TYPE:String = "Friend Bar";
      
      private static const TRACKING_EVENT_ACTION_VISIT:String = "go.friendbar";
      
      private static const TRACKING_EVENT_ACTION_CHAT:String = "chat_btn_click";
      
      private static const TRACKING_EVENT_ACTION_FIND_FRIENDS:String = "find_friends_btn_click";
      
      public static const TRACKING_EVENT_ACTION_PLAY_SNOWSTORM_TAB:String = "play_snowstorm_tab_click";
      
      public static const TRACKING_EVENT_ACTION_PLAY_SNOWSTORM_BUTTON:String = "play_snowstorm_btn_click";
      
      private static const _SafeStr_11149:String = "Toolbar";
      
      private static const _SafeStr_10913:String = "open";
      
      private static const _SafeStr_11728:String = "close";
      
      private static const LEGACY_TRACKING_EVENT_TYPE_FRIENDLIST:String = "FRIENDLIST";
      
      private static const LEGACY_TRACKING_EVENT_TYPE_MESSENGER:String = "MESSENGER";
      
      private var _habboCommunicationManager:_SafeCls_73;
      
      private var _habboFriendListComponent:_SafeCls_66;
      
      private var _habboMessengerComponent:_SafeCls_96;
      
      private var _tracking:_SafeCls_72;
      
      private var _SafeStr_4708:Array;
      
      private var _SafeStr_5203:_SafeCls_481;
      
      private var _SafeStr_4724:Array;
      
      private var _SafeStr_6221:int;
      
      public function HabboFriendBarData(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_4708 = [];
         _SafeStr_5203 = new _SafeCls_481();
         _SafeStr_4724 = [];
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboConfigurationManager(),null),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _habboCommunicationManager = param1;
         }),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_66):void
         {
            _habboFriendListComponent = param1;
         }),new ComponentDependency(new IIDHabboMessenger(),function(param1:_SafeCls_96):void
         {
            _habboMessengerComponent = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _tracking = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_1877(onFriendListUpdate));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_2278(onMessengerInitialized));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_2047(onFriendsListFragment));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_1936(onNewConsoleMessage));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_1979(onFriendRequestList));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_2280(onRoomInvite));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_1763(onNewFriendRequest));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_2895(onFindFriendProcessResult));
         _habboCommunicationManager.addHabboConnectionMessageEvent(new _SafeCls_3491(onFriendNotification));
         _habboFriendListComponent.events.addEventListener("FRE_ACCEPTED",onFriendRequestEvent);
         _habboFriendListComponent.events.addEventListener("FRE_DECLINED",onFriendRequestEvent);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_habboFriendListComponent != null && !_habboFriendListComponent.disposed)
            {
               _habboFriendListComponent.events.removeEventListener("FRE_ACCEPTED",onFriendRequestEvent);
               _habboFriendListComponent.events.removeEventListener("FRE_DECLINED",onFriendRequestEvent);
            }
            _SafeStr_4708 = null;
            _SafeStr_5203.dispose();
            _SafeStr_5203 = null;
            _SafeStr_4724 = null;
            super.dispose();
         }
      }
      
      public function get numFriends() : int
      {
         return _SafeStr_4708.length;
      }
      
      public function getFriendAt(param1:int) : _SafeCls_2753
      {
         return _SafeStr_4708[param1];
      }
      
      public function getFriendByID(param1:int) : _SafeCls_2753
      {
         return _SafeStr_5203.getValue(param1);
      }
      
      public function getFriendByName(param1:String) : _SafeCls_2753
      {
         for each(var _loc2_ in _SafeStr_4708)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function setFriendAt(param1:_SafeCls_2753, param2:int) : void
      {
         var _loc3_:int = _SafeStr_4708.indexOf(param1);
         if(_loc3_ > -1 && _loc3_ != param2)
         {
            _SafeStr_4708.splice(_loc3_,1);
            _SafeStr_4708.splice(param2,0,param1);
            events.dispatchEvent(new FriendBarUpdateEvent());
         }
      }
      
      public function get numFriendRequests() : int
      {
         return _SafeStr_4724 ? _SafeStr_4724.length : 0;
      }
      
      public function getFriendRequestAt(param1:int) : _SafeCls_3645
      {
         return _SafeStr_4724 ? _SafeStr_4724[param1] : null;
      }
      
      public function getFriendRequestByID(param1:int) : _SafeCls_3645
      {
         if(_SafeStr_4724)
         {
            for each(var _loc2_ in _SafeStr_4724)
            {
               if(_loc2_.id == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getFriendRequestByName(param1:String) : _SafeCls_3645
      {
         if(_SafeStr_4724)
         {
            for each(var _loc2_ in _SafeStr_4724)
            {
               if(_loc2_.name == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getFriendRequestList() : Array
      {
         return _SafeStr_4724;
      }
      
      public function acceptFriendRequest(param1:int) : void
      {
         removeFriendRequest(param1);
         if(_habboFriendListComponent)
         {
            if(!_habboFriendListComponent.disposed)
            {
               _habboFriendListComponent.acceptFriendRequest(param1);
            }
         }
      }
      
      public function showProfile(param1:int) : void
      {
         if(_habboCommunicationManager)
         {
            if(param1 > 0)
            {
               _habboCommunicationManager.connection.send(new _SafeCls_2154(param1));
            }
            else
            {
               _habboCommunicationManager.connection.send(new _SafeCls_1949(Math.abs(param1),true));
            }
         }
      }
      
      public function showProfileByName(param1:String) : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_3517(param1));
         }
      }
      
      public function acceptAllFriendRequests() : void
      {
         _SafeStr_4724 = [];
         _habboFriendListComponent.acceptAllFriendRequests();
         events.dispatchEvent(new FriendRequestUpdateEvent());
      }
      
      public function declineFriendRequest(param1:int) : void
      {
         removeFriendRequest(param1);
         if(_habboFriendListComponent)
         {
            if(!_habboFriendListComponent.disposed)
            {
               _habboFriendListComponent.declineFriendRequest(param1);
            }
         }
      }
      
      public function declineAllFriendRequests() : void
      {
         _SafeStr_4724 = [];
         _habboFriendListComponent.declineAllFriendRequests();
         events.dispatchEvent(new FriendRequestUpdateEvent());
      }
      
      private function removeFriendRequest(param1:int) : void
      {
         if(_SafeStr_4724)
         {
            for each(var _loc2_ in _SafeStr_4724)
            {
               if(_loc2_.id == param1)
               {
                  _SafeStr_4724.splice(_SafeStr_4724.indexOf(_loc2_),1);
                  events.dispatchEvent(new FriendRequestUpdateEvent());
                  return;
               }
            }
         }
      }
      
      public function followToRoom(param1:int) : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_3196(param1));
            _habboCommunicationManager.connection.send(new _SafeCls_2175("Navigation","Friend Bar","go.friendbar"));
         }
      }
      
      public function startConversation(param1:int) : void
      {
         if(_habboMessengerComponent)
         {
            _habboMessengerComponent.startConversation(param1);
            events.dispatchEvent(new NewMessageEvent(false,param1));
            if(_habboCommunicationManager)
            {
               _habboCommunicationManager.connection.send(new _SafeCls_2175("Navigation","Friend Bar","chat_btn_click"));
            }
         }
      }
      
      public function findNewFriends() : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_2579());
            _habboCommunicationManager.connection.send(new _SafeCls_2175("Navigation","Friend Bar","find_friends_btn_click"));
         }
      }
      
      public function openUserTextSearch() : void
      {
         if(_habboFriendListComponent.currentTabId() != 3)
         {
            _habboFriendListComponent.openFriendSearch();
         }
         else
         {
            _habboFriendListComponent.close();
         }
      }
      
      public function sendGameTabTracking(param1:String) : void
      {
         sendEventLogTracking("play_snowstorm_tab_click",param1);
      }
      
      public function sendGameButtonTracking(param1:String) : void
      {
         sendEventLogTracking("play_snowstorm_btn_click",param1);
      }
      
      private function sendEventLogTracking(param1:String, param2:String) : void
      {
         if(_habboCommunicationManager)
         {
            _habboCommunicationManager.connection.send(new _SafeCls_2175("Navigation","Friend Bar",param1,param2,numFriends));
         }
      }
      
      public function toggleFriendList() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         if(_habboFriendListComponent)
         {
            if(!_habboFriendListComponent.disposed)
            {
               if(!_habboFriendListComponent.isOpen())
               {
                  if(_SafeStr_4724.length > 0)
                  {
                     _habboFriendListComponent.openFriendRequests();
                  }
                  else
                  {
                     _habboFriendListComponent.openFriendList();
                  }
               }
               else
               {
                  _loc1_ = _habboFriendListComponent.mainWindow;
                  if(_loc1_ != null && WindowToggle.isHiddenByOtherWindows(_loc1_))
                  {
                     _loc1_.activate();
                     return;
                  }
                  _habboFriendListComponent.close();
               }
               if(_habboCommunicationManager)
               {
                  _habboCommunicationManager.connection.send(new _SafeCls_2175("Toolbar","FRIENDLIST",_habboFriendListComponent.isOpen() ? "open" : "close"));
               }
            }
         }
      }
      
      public function toggleMessenger() : void
      {
         if(_habboMessengerComponent)
         {
            if(!_habboMessengerComponent.disposed)
            {
               _habboMessengerComponent.toggleMessenger();
               if(_habboCommunicationManager)
               {
                  _habboCommunicationManager.connection.send(new _SafeCls_2175("Toolbar","MESSENGER",_habboMessengerComponent.isOpen() ? "open" : "close"));
               }
            }
         }
      }
      
      private function onMessengerInitialized(param1:IMessageEvent) : void
      {
         if(_habboMessengerComponent)
         {
            _habboMessengerComponent.events.addEventListener("ACCE_changed",onUpdateActiveConversationCount);
         }
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         buildFriendList(_SafeCls_2047(param1).getParser().friendFragment);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:FriendEntity = null;
         var _loc6_:* = null;
         var _loc4_:_SafeCls_2817 = _SafeCls_1877(param1).getParser();
         var _loc3_:Array = _loc4_.removedFriendIds;
         var _loc8_:Array = _loc4_.updatedFriends;
         var _loc5_:Array = _loc4_.addedFriends;
         for each(var _loc7_ in _loc3_)
         {
            _loc2_ = _SafeStr_5203.getValue(_loc7_);
            if(_loc2_)
            {
               _SafeStr_5203.remove(_loc7_);
               _SafeStr_4708.splice(_SafeStr_4708.indexOf(_loc2_),1);
               _habboMessengerComponent.closeConversation(_loc7_);
            }
         }
         for each(_loc6_ in _loc8_)
         {
            _loc2_ = _SafeStr_5203.getValue(_loc6_.id);
            if(_loc2_)
            {
               if(_loc6_.online)
               {
                  _loc2_.name = _loc6_.name;
                  _loc2_.realName = _loc6_.realName;
                  _loc2_.motto = _loc6_.motto;
                  _loc2_.gender = _loc6_.gender;
                  _loc2_.online = _loc6_.online;
                  _loc2_.allowFollow = _loc6_.followingAllowed;
                  _loc2_.figure = _loc6_.figure;
                  _loc2_.categoryId = _loc6_.categoryId;
                  _loc2_.lastAccess = _loc6_.lastAccess;
               }
               else
               {
                  _SafeStr_5203.remove(_loc6_.id);
                  _SafeStr_4708.splice(_SafeStr_4708.indexOf(_loc2_),1);
               }
            }
            else if(_loc6_.online)
            {
               _loc2_ = new FriendEntity(_loc6_.id,_loc6_.name,_loc6_.realName,_loc6_.motto,_loc6_.gender,_loc6_.online,_loc6_.followingAllowed,_loc6_.figure,_loc6_.categoryId,_loc6_.lastAccess);
               _SafeStr_4708.splice(0,0,_loc2_);
               _SafeStr_5203.add(_loc2_.id,_loc2_);
            }
         }
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_.online)
            {
               if(_SafeStr_5203.getValue(_loc6_.id) == null)
               {
                  _loc2_ = new FriendEntity(_loc6_.id,_loc6_.name,_loc6_.realName,_loc6_.motto,_loc6_.gender,_loc6_.online,_loc6_.followingAllowed,_loc6_.figure,_loc6_.categoryId,_loc6_.lastAccess);
                  _SafeStr_4708.push(_loc2_);
                  _SafeStr_5203.add(_loc2_.id,_loc2_);
               }
            }
            removeFriendRequest(_loc6_.id);
         }
         if(_loc5_.length > 0 || _loc8_.length > 0)
         {
            _SafeStr_4708 = sortByName(_SafeStr_4708);
         }
         events.dispatchEvent(new FriendBarUpdateEvent());
      }
      
      private function onFindFriendProcessResult(param1:_SafeCls_2895) : void
      {
         events.dispatchEvent(new FindFriendsNotificationEvent(param1.success));
      }
      
      private function onNewFriendRequest(param1:_SafeCls_1763) : void
      {
         var _loc2_:_SafeCls_2033 = null;
         if(showFriendRequests)
         {
            _loc2_ = param1.getParser().req;
            _SafeStr_4724.push(new FriendRequest(_loc2_.requestId,_loc2_.requesterName,_loc2_.figureString));
            events.dispatchEvent(new FriendRequestUpdateEvent());
         }
      }
      
      private function onFriendRequestList(param1:_SafeCls_1979) : void
      {
         var _loc3_:Array = null;
         if(showFriendRequests)
         {
            _loc3_ = param1.getParser().reqs;
            for each(var _loc2_ in _loc3_)
            {
               _SafeStr_4724.push(new FriendRequest(_loc2_.requestId,_loc2_.requesterName,_loc2_.figureString));
            }
            events.dispatchEvent(new FriendRequestUpdateEvent());
         }
      }
      
      private function onFriendRequestEvent(param1:FriendRequestEvent) : void
      {
         removeFriendRequest(param1.requestId);
      }
      
      private function onNewConsoleMessage(param1:_SafeCls_1936) : void
      {
         var _loc2_:_SafeCls_1887 = param1.getParser();
         _SafeStr_6221 = _loc2_.chatId;
         var _loc3_:Boolean = true;
         if(_habboMessengerComponent)
         {
            if(_habboMessengerComponent.isOpen())
            {
               _loc3_ = false;
            }
         }
         if(_habboFriendListComponent.hasfriendsListInitialized)
         {
            events.dispatchEvent(new NewMessageEvent(_loc3_,_SafeStr_6221));
         }
         if(_loc3_)
         {
            makeNotification(String(_SafeStr_6221),-1,null,false,false);
         }
      }
      
      private function onUpdateActiveConversationCount(param1:ActiveConversationEvent) : void
      {
         events.dispatchEvent(new ActiveConversationsCountEvent(param1.activeConversationsCount,param1.hasUnread));
      }
      
      private function onRoomInvite(param1:_SafeCls_2280) : void
      {
         var _loc2_:_SafeCls_1765 = param1.getParser();
         _SafeStr_6221 = _loc2_.senderId;
         if(_habboMessengerComponent && !_habboMessengerComponent.isOpen())
         {
            events.dispatchEvent(new NewMessageEvent(true,_SafeStr_6221));
            makeNotification(String(_SafeStr_6221),-1,null,true,false);
         }
      }
      
      private function onFriendNotification(param1:_SafeCls_3491) : void
      {
         var _loc4_:_SafeCls_3059 = param1.getParser();
         var _loc2_:Boolean = _loc4_.typeCode != 3;
         var _loc5_:Boolean = _loc4_.typeCode != 4;
         var _loc3_:Boolean = _loc4_.typeCode != 3;
         makeNotification(_loc4_.avatarId,_loc4_.typeCode,_loc4_.message,_loc2_,_loc5_,_loc3_);
      }
      
      private function makeNotification(param1:String, param2:int, param3:String, param4:Boolean, param5:Boolean, param6:Boolean = true) : void
      {
         var _loc7_:_SafeCls_2753 = null;
         var _loc8_:FriendNotification = null;
         var _loc9_:* = undefined;
         if(showFriendNotifications)
         {
            _loc7_ = getFriendByID(parseInt(param1));
            if(_loc7_)
            {
               _loc9_ = _loc7_.notifications;
               for each(_loc8_ in _loc9_)
               {
                  if(_loc8_.typeCode == param2)
                  {
                     _loc8_.message = param3;
                     _loc8_.viewOnce = param4;
                     break;
                  }
                  _loc8_ = null;
               }
               if(!_loc8_)
               {
                  _loc8_ = new FriendNotification(param2,param3,param4);
                  _loc9_.push(_loc8_);
               }
               else if(!param6)
               {
                  return;
               }
               events.dispatchEvent(new NotificationEvent(_loc7_.id,_loc8_));
               if(param5)
               {
                  setFriendAt(_loc7_,0);
               }
               if(_loc7_.logEventId < 0)
               {
                  _loc7_.logEventId = _loc7_.getNextLogEventId();
               }
               if(_tracking)
               {
                  _tracking.trackEventLog("FriendBar",FriendNotification.typeCodeToString(param2),"notified","",_loc7_.logEventId > 0 ? _loc7_.logEventId : 0);
               }
            }
         }
      }
      
      private function buildFriendList(param1:Array) : void
      {
         var _loc2_:FriendEntity = null;
         for each(var _loc3_ in param1)
         {
            if(_loc3_.online)
            {
               _loc2_ = new FriendEntity(_loc3_.id,_loc3_.name,_loc3_.realName,_loc3_.motto,_loc3_.gender,_loc3_.online,_loc3_.followingAllowed,_loc3_.figure,_loc3_.categoryId,_loc3_.lastAccess);
               _SafeStr_4708.push(_loc2_);
               _SafeStr_5203.add(_loc2_.id,_loc2_);
            }
         }
         _SafeStr_4708 = sortByName(_SafeStr_4708);
         events.dispatchEvent(new FriendBarUpdateEvent());
      }
      
      private function sortByName(param1:Array) : Array
      {
         return param1;
      }
      
      private function sortByNameAndOnlineStatus(param1:Array) : Array
      {
         var _loc5_:FriendEntity = null;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:int = int(param1.length);
         while(_loc4_-- > 0)
         {
            _loc5_ = param1[_loc4_];
            if(_loc5_.online)
            {
               _loc2_.push(_loc5_);
            }
            else
            {
               _loc3_.push(_loc5_);
            }
         }
         _loc4_ = int(_loc3_.length);
         while(_loc4_-- > 0)
         {
            _loc2_.push(_loc3_.pop());
         }
         return _loc2_;
      }
      
      public function get showFriendNotifications() : Boolean
      {
         return getBoolean("friendbar.notifications.enabled");
      }
      
      public function get showFriendRequests() : Boolean
      {
         return getBoolean("friendbar.requests.enabled");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_96 = "_-Nn"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1720 = "_-H2U"
 * @identifier _SafeCls_1763 = "_-zy"
 * @identifier _SafeCls_1765 = "_-Y2k"
 * @identifier _SafeCls_1774 = "_-Jd"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1877 = "_-9v"
 * @identifier _SafeCls_1887 = "_-R2r"
 * @identifier _SafeCls_1936 = "_-L1A"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_1979 = "_-72Y"
 * @identifier _SafeCls_2033 = "_-S2o"
 * @identifier _SafeCls_2047 = "_-71i"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2278 = "_-22L"
 * @identifier _SafeCls_2280 = "_-m1I"
 * @identifier _SafeCls_2579 = "_-dN"
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_2817 = "_-O1b"
 * @identifier _SafeCls_2895 = "_-F2y"
 * @identifier _SafeCls_3059 = "_-8H"
 * @identifier _SafeCls_3196 = "_-41Z"
 * @identifier _SafeCls_3491 = "_-i1f"
 * @identifier _SafeCls_3517 = "_-e1Z"
 * @identifier _SafeCls_3645 = "_-pB"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4708 = "_-f1I"
 * @identifier _SafeStr_4724 = "_-J13"
 * @identifier _SafeStr_5203 = "_-z1v"
 * @identifier _SafeStr_6221 = "_-sA"
 * @identifier _SafeStr_10913 = "_-5e"
 * @identifier _SafeStr_11149 = "_-s4"
 * @identifier _SafeStr_11728 = "_-u1Q"
 */
