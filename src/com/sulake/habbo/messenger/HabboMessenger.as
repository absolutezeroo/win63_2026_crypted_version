package com.sulake.habbo.messenger
{
   import _SafePkg_1731._SafeCls_1904;
   import _SafePkg_2140._SafeCls_2139;
   import _SafePkg_1960._SafeCls_1959;
   import _SafePkg_1755._SafeCls_2286;
   import _SafePkg_1755._SafeCls_1887;
   import _SafePkg_1755._SafeCls_2075;
   import _SafePkg_1755._SafeCls_1765;
   import _SafePkg_1755._SafeCls_2207;
   import _SafePkg_1764._SafeCls_2278;
   import _SafePkg_1764._SafeCls_2289;
   import _SafePkg_1764._SafeCls_1936;
   import _SafePkg_1764._SafeCls_1958;
   import _SafePkg_1764._SafeCls_2157;
   import _SafePkg_1764._SafeCls_2214;
   import _SafePkg_1764._SafeCls_2280;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.catalog.habbicons._SafeCls_1815;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.friendlist._SafeCls_1760;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.messenger.events.ActiveConversationEvent;
   import com.sulake.habbo.messenger.events.MiniMailMessageEvent;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabbiconController;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class HabboMessenger extends _SafeCls_50 implements _SafeCls_96, ILinkEventTracker
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _communication:_SafeCls_73;
      
      private var _localization:_SafeCls_85;
      
      private var _friendList:_SafeCls_66;
      
      private var _soundManager:_SafeCls_95;
      
      private var _tracking:_SafeCls_72;
      
      private var _SafeStr_6201:int = 0;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _help:IHabboHelp;
      
      private var _habbiconController:_SafeCls_1815;
      
      private var _SafeStr_4684:MainView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_8249:Boolean = false;
      
      private var _followingToGroupRoom:Boolean = false;
      
      public function HabboMessenger(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_95):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_66):void
         {
            _friendList = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _help = param1;
         }),new ComponentDependency(new IIDHabbiconController(),function(param1:_SafeCls_1815):void
         {
            _habbiconController = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_2278(onMessengerInit));
         addMessageEvent(new _SafeCls_2139(onAccountPreferences));
         addMessageEvent(new _SafeCls_1904(onHabboGroupDetails));
         if(getBoolean("client.minimail.embed.enabled"))
         {
            addMessageEvent(new _SafeCls_1958(onMiniMailMessage));
            addMessageEvent(new _SafeCls_2214(onMiniMailUnreadCount));
         }
         context.addLinkEventTracker(this);
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communication.addHabboConnectionMessageEvent(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_messageEvents != null && _communication != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communication.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         super.dispose();
      }
      
      private function onMiniMailMessage(param1:IMessageEvent) : void
      {
         _SafeStr_6201 = _SafeStr_6201 + 1;
         playMessageReceivedSound();
         events.dispatchEvent(new MiniMailMessageEvent("MMME_new",_SafeStr_6201));
      }
      
      private function onMiniMailUnreadCount(param1:IMessageEvent) : void
      {
         _SafeStr_6201 = (param1.parser as _SafeCls_2075).unreadMessageCount;
         events.dispatchEvent(new MiniMailMessageEvent("MMME_unread",_SafeStr_6201));
      }
      
      private function onAccountPreferences(param1:_SafeCls_2139) : void
      {
         _SafeStr_8249 = param1.getParser().roomInvitesIgnored;
      }
      
      private function onHabboGroupDetails(param1:_SafeCls_1904) : void
      {
         if(_followingToGroupRoom)
         {
            _followingToGroupRoom = false;
            send(new _SafeCls_1959(param1.data.roomId));
         }
      }
      
      public function getRoomInvitesIgnored() : Boolean
      {
         return _SafeStr_8249;
      }
      
      public function setRoomInvitesIgnored(param1:Boolean) : void
      {
         _SafeStr_8249 = param1;
      }
      
      private function onMessengerInit(param1:IMessageEvent) : void
      {
         _SafeStr_4684 = new MainView(this);
         addMessageEvent(new _SafeCls_1936(onNewConsoleMessage));
         addMessageEvent(new _SafeCls_2157(onConsoleHistory));
         addMessageEvent(new _SafeCls_2289(onInstantMessageError));
         addMessageEvent(new _SafeCls_2280(onRoomInvite));
      }
      
      public function startConversation(param1:int) : void
      {
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.startConversation(param1);
            _SafeStr_4684.show(true);
         }
      }
      
      public function getUnseenMiniMailMessageCount() : int
      {
         return _SafeStr_6201;
      }
      
      public function setFollowingAllowed(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.setFollowingAllowed(param1,param2);
         }
      }
      
      public function setOnlineStatus(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.setOnlineStatus(param1,param2);
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function playSendSound() : void
      {
         if(_soundManager != null)
         {
            _soundManager.playSound("HBST_message_sent");
         }
      }
      
      public function isOpen() : Boolean
      {
         return _SafeStr_4684 != null && _SafeStr_4684.isOpen;
      }
      
      public function toggleMessenger() : void
      {
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.toggle();
         }
      }
      
      public function hideTransientSelectors() : void
      {
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.hideTransientSelectors();
         }
      }
      
      public function getText(param1:String) : String
      {
         return _localization.getLocalization(param1,param1);
      }
      
      private function onNewConsoleMessage(param1:_SafeCls_1936) : void
      {
         var _loc2_:_SafeCls_1887 = param1.getParser();
         _SafeCls_51.log("Received console msg: " + _loc2_.messageText + ", " + _loc2_.chatId);
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.addConsoleMessage(int(_loc2_.chatId),_loc2_.messageType,_loc2_.messageText,_loc2_.habbiconId,_loc2_.secondsSinceSent,_loc2_.messageId,_loc2_.confirmationId,int(_loc2_.senderId),_loc2_.senderName,_loc2_.senderFigure);
            if(!_SafeStr_4684.isOpen)
            {
               playMessageReceivedSound();
            }
         }
      }
      
      private function onConsoleHistory(param1:_SafeCls_2157) : void
      {
         var _loc2_:_SafeCls_2286 = param1.getParser();
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.loadMessageHistory(_loc2_.chatId,_loc2_.historyFragment);
         }
      }
      
      private function onRoomInvite(param1:_SafeCls_2280) : void
      {
         var _loc2_:_SafeCls_1765 = param1.getParser();
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.addRoomInvite(_loc2_.senderId,_loc2_.messageText);
            if(!_SafeStr_4684.isOpen)
            {
               playMessageReceivedSound();
            }
         }
      }
      
      private function playMessageReceivedSound() : void
      {
         if(_soundManager != null)
         {
            _soundManager.playSound("HBST_message_received");
         }
      }
      
      private function onInstantMessageError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2207 = (param1 as _SafeCls_2289).getParser();
         if(_SafeStr_4684 != null)
         {
            _SafeStr_4684.onInstantMessageError(_loc2_.userId,_loc2_.errorCode,_loc2_.message);
         }
      }
      
      public function conversationCountUpdated(param1:int, param2:Boolean) : void
      {
         events.dispatchEvent(new ActiveConversationEvent("ACCE_changed",param1,param2));
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_1728
      {
         var _loc3_:_SafeCls_1742 = assets.getAssetByName(param1 + "_xml");
         var _loc2_:XmlAsset = XmlAsset(_loc3_);
         return _windowManager.buildFromXML(XML(_loc2_.content));
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      internal function getFriend(param1:int, param2:ChatEntry = null) : _SafeCls_1760
      {
         var _loc3_:_SafeCls_1760 = _friendList.getFriend(param1);
         if(_loc3_ == null && param2 != null)
         {
            return new DummyFriend(param2.senderId,param2.senderName,param2.senderFigure);
         }
         return _loc3_;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get habbiconController() : _SafeCls_1815
      {
         return _habbiconController;
      }
      
      internal function reportUser(param1:int) : void
      {
         _help.reportUserFromIM(param1);
      }
      
      public function set followingToGroupRoom(param1:Boolean) : void
      {
         _followingToGroupRoom = param1;
      }
      
      public function closeConversation(param1:int) : void
      {
         _SafeStr_4684.hideConversation(param1);
      }
      
      public function get linkPattern() : String
      {
         return "messenger/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         var _loc3_:int = int(_loc2_[1]);
         startConversation(_loc3_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_96 = "_-Nn"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1760 = "_-f1M"
 * @identifier _SafeCls_1765 = "_-Y2k"
 * @identifier _SafeCls_1815 = "_-P1V"
 * @identifier _SafeCls_1887 = "_-R2r"
 * @identifier _SafeCls_1904 = "_-wW"
 * @identifier _SafeCls_1936 = "_-L1A"
 * @identifier _SafeCls_1958 = "_-Z2a"
 * @identifier _SafeCls_1959 = "_-a2D"
 * @identifier _SafeCls_2075 = "_-X2u"
 * @identifier _SafeCls_2139 = "_-L1L"
 * @identifier _SafeCls_2157 = "_-a2U"
 * @identifier _SafeCls_2207 = "_-g1T"
 * @identifier _SafeCls_2214 = "_-lm"
 * @identifier _SafeCls_2278 = "_-22L"
 * @identifier _SafeCls_2280 = "_-m1I"
 * @identifier _SafeCls_2286 = "_-F15"
 * @identifier _SafeCls_2289 = "_-611"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafePkg_1960 = "_-ik"
 * @identifier _SafePkg_2140 = "_-G1B"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_6201 = "_-xE"
 * @identifier _SafeStr_8249 = "_-iu"
 */
