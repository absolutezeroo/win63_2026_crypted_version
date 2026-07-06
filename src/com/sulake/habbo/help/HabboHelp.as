package com.sulake.habbo.help
{
   import _SafePkg_1929._SafeCls_2030;
   import _SafePkg_1872._SafeCls_2121;
   import _SafePkg_1872._SafeCls_1871;
   import _SafePkg_1872._SafeCls_2209;
   import _SafePkg_1872._SafeCls_2261;
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_1727._SafeCls_1893;
   import _SafePkg_1789._SafeCls_1788;
   import _SafePkg_2102._SafeCls_2131;
   import _SafePkg_2102._SafeCls_2262;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_1744._SafeCls_1743;
   import _SafePkg_2056._SafeCls_2055;
   import _SafePkg_2184._SafeCls_2309;
   import _SafePkg_2184._SafeCls_2183;
   import _SafePkg_2064._SafeCls_2063;
   import _SafePkg_1843._SafeCls_2238;
   import _SafePkg_1843._SafeCls_2132;
   import _SafePkg_1843._SafeCls_1842;
   import _SafePkg_1843._SafeCls_2274;
   import _SafePkg_2248._SafeCls_2247;
   import _SafePkg_2265._SafeCls_2264;
   import _SafePkg_1721.HumanGameObjectData;
   import _SafePkg_1753._SafeCls_1993;
   import _SafePkg_1753._SafeCls_1752;
   import _SafePkg_1753._SafeCls_1807;
   import _SafePkg_1753._SafeCls_1939;
   import _SafePkg_2206._SafeCls_2205;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_2138;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_2153;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.help.cfh.registry.chat.ChatEventHandler;
   import com.sulake.habbo.help.cfh.registry.chat.ChatRegistry;
   import com.sulake.habbo.help.cfh.registry.instantmessage.InstantMessageEventHandler;
   import com.sulake.habbo.help.cfh.registry.instantmessage.InstantMessageRegistry;
   import com.sulake.habbo.help.cfh.registry.user.UserRegistry;
   import com.sulake.habbo.help.namechange.NameChangeController;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class HabboHelp extends _SafeCls_50 implements IHabboHelp, ILinkEventTracker
   {
      
      public static const REPORT_TYPE_EMERGENCY:int = 1;
      
      public static const REPORT_TYPE_GUIDE:int = 2;
      
      public static const REPORT_TYPE_IM:int = 3;
      
      public static const REPORT_TYPE_ROOM:int = 4;
      
      public static const REPORT_TYPE_BULLY:int = 6;
      
      public static const REPORT_TYPE_THREAD:int = 7;
      
      public static const REPORT_TYPE_MESSAGE:int = 8;
      
      public static const REPORT_TYPE_PHOTO:int = 9;
      
      private var _toolbar:IHabboToolbar;
      
      private var _windowManager:_SafeCls_63;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _navigator:_SafeCls_93;
      
      private var _tracking:_SafeCls_72;
      
      private var _soundManager:_SafeCls_95;
      
      private var _friendList:_SafeCls_66;
      
      private var _freeFlowChat:_SafeCls_70;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6810:ChatEventHandler;
      
      private var _SafeStr_10213:InstantMessageEventHandler;
      
      private var _SafeStr_5156:GuideHelpManager;
      
      private var _userRegistry:UserRegistry = new UserRegistry();
      
      private var _chatRegistry:ChatRegistry = new ChatRegistry();
      
      private var _instantMessageRegistry:InstantMessageRegistry = new InstantMessageRegistry();
      
      private var _SafeStr_5748:NameChangeController;
      
      private var _SafeStr_4577:CallForHelpManager;
      
      private var _SafeStr_5593:WelcomeScreenController;
      
      private var _SafeStr_5816:HabboWayController;
      
      private var _SafeStr_5205:HabboWayQuizController;
      
      private var _SafeStr_5736:SafetyBookletController;
      
      private var _outsideRoom:Boolean;
      
      private var _SafeStr_4910:int;
      
      private var _reportMessage:IMessageComposer;
      
      private var _SafeStr_6147:int = -1;
      
      private var _SafeStr_4551:int;
      
      private var _callForHelpCategories:Vector.<_SafeCls_1993>;
      
      private var _SafeStr_5067:TopicsFlowHelpController;
      
      private var _sanctionInfo:SanctionInfo;
      
      private var _reportStatus:MyReportStatus;
      
      public function HabboHelp(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get communicationManager() : _SafeCls_73
      {
         return _communicationManager;
      }
      
      public function get navigator() : _SafeCls_93
      {
         return _navigator;
      }
      
      public function get tracking() : _SafeCls_72
      {
         return _tracking;
      }
      
      public function get soundManager() : _SafeCls_95
      {
         return _soundManager;
      }
      
      public function get freeFlowChat() : _SafeCls_70
      {
         return _freeFlowChat;
      }
      
      public function get newUserTourEnabled() : Boolean
      {
         return getBoolean("guide.help.new.user.tour.enabled");
      }
      
      public function get newIdentity() : Boolean
      {
         return getInteger("new.identity",0) > 0;
      }
      
      public function get citizenshipEnabled() : Boolean
      {
         return getBoolean("talent.track.citizenship.enabled");
      }
      
      public function get safetyQuizDisabled() : Boolean
      {
         return getBoolean("safety_quiz.disabled");
      }
      
      public function requestGuide() : void
      {
         if(getBoolean("guides.enabled"))
         {
            _SafeStr_5156.createHelpRequest(0);
         }
      }
      
      public function reportBully(param1:int) : void
      {
         if(_SafeStr_4577 != null)
         {
            _SafeStr_4577.reportBully(param1,_SafeStr_4551);
         }
      }
      
      public function startPhotoReportingInNewCfhFlow(param1:int, param2:String, param3:String, param4:int) : void
      {
         if(_SafeStr_4577 != null)
         {
            _SafeStr_4577.reportedRoomId = _SafeStr_4551;
            _SafeStr_4577.reportedUserId = param1;
            _SafeStr_4577.reportedUserName = param2;
            _SafeStr_4577.reportedRoomObjectId = param4;
            _SafeStr_4577.reportedExtraDataId = param3;
            _SafeStr_5067.openReportingContentReasonCategory(9);
         }
      }
      
      public function reportUser(param1:int, param2:int, param3:String) : void
      {
         _SafeStr_4577.reportedUserId = param1;
         _SafeStr_5067.openReportingChatLineSelection();
      }
      
      public function reportUserName(param1:int, param2:String) : void
      {
         _SafeStr_4577.reportedUserId = param1;
         _SafeStr_4577.reportedUserName = param2;
         _SafeStr_4577.reportedRoomId = -1;
         _SafeStr_5067.openReportingUserName();
      }
      
      public function reportUserFromIM(param1:int) : void
      {
         if(_SafeStr_4577 != null)
         {
            _SafeStr_4577.reportedUserId = param1;
            _SafeStr_5067.openReportingIMSelection();
         }
      }
      
      public function reportRoom(param1:int, param2:String, param3:String) : void
      {
         if(_SafeStr_4577 != null)
         {
            _SafeStr_4577.reportedRoomId = param1;
            _SafeStr_4577.reportedRoomName = param2;
            _SafeStr_4577.reportedUserId = -1;
            _SafeStr_4577.reportedUserName = "";
            _SafeStr_5067.openReportingContentReasonCategory(4);
         }
      }
      
      public function reportThread(param1:int, param2:int) : void
      {
         if(_SafeStr_4577 != null)
         {
            _SafeStr_4577.reportedGroupId = param1;
            _SafeStr_4577.reportedThreadId = param2;
            _SafeStr_5067.openReportingContentReasonCategory(7);
         }
      }
      
      public function reportSelfie(param1:String, param2:String, param3:int, param4:int, param5:int) : Boolean
      {
         if(_SafeStr_4577 != null)
         {
            if(param2.length < getInteger("help.cfh.length.minimum",15))
            {
               windowManager.alert("${generic.alert.title}","${help.cfh.error.msgtooshort}",0,null);
               return false;
            }
            _SafeStr_4577.reportSelfie(param1,param2,param3,param4,param5);
            return true;
         }
         return false;
      }
      
      public function reportPhoto(param1:String, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         if(_SafeStr_4577 != null)
         {
            if(param2 == 0)
            {
               windowManager.alert("${generic.alert.title}","${help.cfh.error.notopic}",0,null);
               return false;
            }
            _SafeStr_4577.reportPhoto(param1,param2,param3,param4,param5);
            return true;
         }
         return false;
      }
      
      public function reportMessage(param1:int, param2:int, param3:int) : void
      {
         if(_SafeStr_4577 != null)
         {
            _SafeStr_4577.reportedGroupId = param1;
            _SafeStr_4577.reportedThreadId = param2;
            _SafeStr_4577.reportedMessageId = param3;
            _SafeStr_5067.openReportingContentReasonCategory(8);
         }
      }
      
      public function startNameChange() : void
      {
         if(_SafeStr_5748 != null)
         {
            _SafeStr_5748.showView();
         }
      }
      
      public function startEmergencyRequest() : void
      {
         if(_SafeStr_4577 != null)
         {
            _SafeStr_4577.openEmergencyHelpRequest();
         }
      }
      
      public function showWelcomeScreen(param1:String, param2:String, param3:int, param4:String = null) : void
      {
         if(_SafeStr_5593 == null || _SafeStr_5593.disposed)
         {
            _SafeStr_5593 = new WelcomeScreenController(this);
         }
         _SafeStr_5593.showWelcomeScreen(param1,param2,param3,param4);
      }
      
      public function showHabboWay() : void
      {
         if(!_SafeStr_5816)
         {
            _SafeStr_5816 = new HabboWayController(this);
         }
         _SafeStr_5816.showHabboWay();
      }
      
      public function closeHabboWay() : void
      {
         if(_SafeStr_5816 != null)
         {
            _SafeStr_5816.closeWindow();
         }
      }
      
      public function showSafetyBooklet() : void
      {
         if(!_SafeStr_5736)
         {
            _SafeStr_5736 = new SafetyBookletController(this);
         }
         _SafeStr_5736.openSafetyBooklet();
      }
      
      public function closeSafetyBooklet() : void
      {
         if(_SafeStr_5736 != null)
         {
            _SafeStr_5736.closeWindow();
         }
      }
      
      public function showHabboWayQuiz() : void
      {
         if(_SafeStr_5205 == null || _SafeStr_5205.disposed)
         {
            _SafeStr_5205 = new HabboWayQuizController(this);
         }
         _SafeStr_5205.showHabboWayQuiz();
      }
      
      public function showSafetyQuiz() : void
      {
         if(_SafeStr_5205 == null || _SafeStr_5205.disposed)
         {
            _SafeStr_5205 = new HabboWayQuizController(this);
         }
         _SafeStr_5205.showSafetyQuiz();
      }
      
      public function showTourPopup() : void
      {
         _SafeStr_5156.openTourPopup();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },true,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onHabboToolbarEvent
         },{
            "type":"HTE_GROUP_ROOM_INFO_CLICK",
            "callback":onHabboToolbarEvent
         },{
            "type":"HTE_RESIZED",
            "callback":onHabboToolbarEvent
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },true),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         },false),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _tracking = param1;
         },false),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_95):void
         {
            _soundManager = param1;
         },false),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_66):void
         {
            _friendList = param1;
         },false),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_70):void
         {
            _freeFlowChat = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_1752(onMyCfhReportStatusMessageEvent));
         addMessageEvent(new _SafeCls_2030(onRoomReady));
         addMessageEvent(new _SafeCls_1807(onMySanctionStatusMessageEvent));
         addMessageEvent(new _SafeCls_2274(onCallForHelpDisabledNotify));
         addMessageEvent(new _SafeCls_1939(onCfhTopics));
         addMessageEvent(new _SafeCls_1842(onPendingCallsForHelpDeleted));
         addMessageEvent(new _SafeCls_2247(onGameStageStarting));
         addMessageEvent(new _SafeCls_2134(onRoomEnter));
         addMessageEvent(new _SafeCls_2132(onGuideReportingStatus));
         addMessageEvent(new _SafeCls_2131(onUsers));
         addMessageEvent(new _SafeCls_2099(onGuestRoomResult));
         addMessageEvent(new _SafeCls_2238(onPendingCallsForHelp));
         _SafeStr_6810 = new ChatEventHandler(this);
         _SafeStr_5156 = new GuideHelpManager(this);
         _SafeStr_4577 = new CallForHelpManager(this);
         _SafeStr_5748 = new NameChangeController(this);
         _SafeStr_10213 = new InstantMessageEventHandler(this);
         _SafeStr_5067 = new TopicsFlowHelpController(this);
         _sanctionInfo = new SanctionInfo(this);
         _reportStatus = new MyReportStatus(this);
         context.addLinkEventTracker(this);
         if(getBoolean("show.sanction.info.on.login") && Math.random() < 0.2)
         {
            requestSanctionInfo(true);
         }
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_messageEvents != null && _communicationManager != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         if(_SafeStr_5736 != null)
         {
            _SafeStr_5736.dispose();
            _SafeStr_5736 = null;
         }
         if(_SafeStr_5816 != null)
         {
            _SafeStr_5816.dispose();
            _SafeStr_5816 = null;
         }
         if(_SafeStr_5593 != null)
         {
            _SafeStr_5593.dispose();
            _SafeStr_5593 = null;
         }
         if(_SafeStr_5748 != null)
         {
            _SafeStr_5748.dispose();
            _SafeStr_5748 = null;
         }
         if(_SafeStr_5156)
         {
            _SafeStr_5156.dispose();
            _SafeStr_5156 = null;
         }
         if(_SafeStr_4577)
         {
            _SafeStr_4577.dispose();
            _SafeStr_4577 = null;
         }
         if(_SafeStr_5205)
         {
            _SafeStr_5205.dispose();
            _SafeStr_5205 = null;
         }
         if(_SafeStr_5067)
         {
            _SafeStr_5067.dispose();
            _SafeStr_5067 = null;
         }
         if(_sanctionInfo)
         {
            _sanctionInfo.dispose();
            _sanctionInfo = null;
         }
         super.dispose();
      }
      
      public function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_1728
      {
         var _loc5_:_SafeCls_1742 = null;
         var _loc3_:XmlAsset = null;
         var _loc4_:_SafeCls_1728 = null;
         try
         {
            _loc5_ = assets.getAssetByName(param1 + "_xml");
            _loc3_ = XmlAsset(_loc5_);
            _loc4_ = _windowManager.buildFromXML(XML(_loc3_.content),param2);
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc5_ + ", " + _windowManager + "!");
            throw e;
         }
         return _loc4_;
      }
      
      public function getModalXmlWindow(param1:String) : IModalDialog
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:IModalDialog = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1 + "_xml");
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = _windowManager.buildModalDialogFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc4_ + ", " + _windowManager + "!");
            throw e;
         }
         return _loc3_;
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function setReportMessage(param1:IMessageComposer) : void
      {
         _reportMessage = param1;
      }
      
      public function sendMessage(param1:IMessageComposer) : void
      {
         if(_communicationManager != null && param1 != null)
         {
            _communicationManager.connection.send(param1);
         }
      }
      
      public function get ownUserName() : String
      {
         return _SafeStr_5748.ownUserName;
      }
      
      public function get ownUserId() : int
      {
         return _SafeStr_5748.ownUserId;
      }
      
      public function get outsideRoom() : Boolean
      {
         return _outsideRoom;
      }
      
      public function set outsideRoom(param1:Boolean) : void
      {
         _outsideRoom = param1;
      }
      
      public function queryForPendingCallsForHelp(param1:int) : void
      {
         _SafeStr_4910 = param1;
         sendMessage(new _SafeCls_1871());
      }
      
      public function queryForGuideReportingStatus(param1:int) : void
      {
         _SafeStr_6147 = param1;
         sendMessage(new _SafeCls_2205());
         sendMessage(new _SafeCls_2261());
      }
      
      private function onPendingCallsForHelp(param1:IMessageEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_2153 = _SafeCls_2238(param1).getParser();
         if(_loc2_.callCount == 0 || _SafeStr_4910 == 9 && _loc2_.callCount < 3)
         {
            proceedWithReporting();
         }
         else
         {
            _loc4_ = "";
            _loc3_ = 0;
            while(_loc3_ < _loc2_.callArray.length && _loc3_ < 10)
            {
               _loc4_ += _loc2_.callArray[_loc3_].message;
               if(_loc3_ < _loc2_.callArray.length - 1 && _loc3_ < 9)
               {
                  _loc4_ += "\n";
               }
               _loc3_++;
            }
            _SafeStr_4577.showPendingRequest(_loc4_);
         }
      }
      
      private function onPendingCallsForHelpDeleted(param1:IMessageEvent) : void
      {
         _SafeStr_5067.submitCallForHelp(false);
      }
      
      private function onGuideReportingStatus(param1:_SafeCls_2132) : void
      {
         var _loc2_:_SafeCls_2138 = param1.getParser();
         switch(_loc2_.statusCode)
         {
            case 0:
               toggleNewHelpWindow();
               break;
            case 1:
               _SafeStr_5156.showPendingTicket(_loc2_.pendingTicket);
               break;
            default:
               _SafeStr_5156.showFeedback(_loc2_.localizationCode);
         }
      }
      
      private function proceedWithReporting() : void
      {
         switch(_SafeStr_4910 - 1)
         {
            case 0:
            case 2:
            case 3:
            case 6:
            case 7:
               _SafeStr_4577.showEmergencyHelpRequest(_SafeStr_4910);
               break;
            case 1:
               _SafeStr_5156.openReportWindow();
               break;
            case 8:
               if(_reportMessage != null)
               {
                  sendMessage(_reportMessage);
                  _reportMessage = null;
               }
         }
         _SafeStr_4910 = 0;
      }
      
      private function onCallForHelpDisabledNotify(param1:_SafeCls_2274) : void
      {
         _windowManager.simpleAlert("${help.emergency.global_mute.caption}","${help.emergency.global_mute.subtitle}","${help.emergency.global_mute.message}","${help.emergency.global_mute.link}",param1.getParser().infoUrl);
      }
      
      public function get friendList() : _SafeCls_66
      {
         return _friendList;
      }
      
      public function ignoreAndUnfriendReportedUser() : void
      {
         var _loc1_:_SafeCls_1893 = null;
         if(_SafeStr_4577.reportedUserId > 0)
         {
            sendMessage(new _SafeCls_1788(_SafeStr_4577.reportedUserId));
            if(_friendList.getFriend(_SafeStr_4577.reportedUserId) != null)
            {
               _loc1_ = new _SafeCls_1893();
               _loc1_.addRemovedFriend(_SafeStr_4577.reportedUserId);
               sendMessage(_loc1_);
            }
         }
      }
      
      private function onUsers(param1:IMessageEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_2262 = null;
         var _loc2_:_SafeCls_2309 = _SafeCls_2131(param1).getParser();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.getUserCount())
         {
            _loc4_ = _loc2_.getUser(_loc3_);
            if(_loc4_.webID != ownUserId && _loc4_.userType == 1)
            {
               _userRegistry.registerUser(_loc4_.webID,_loc4_.name,_loc4_.figure);
            }
            _loc3_++;
         }
      }
      
      private function onGameStageStarting(param1:_SafeCls_2247) : void
      {
         var _loc6_:HumanGameObjectData = null;
         var _loc2_:_SafeCls_2264 = param1.getParser();
         var _loc5_:Array = _loc2_.gameObjects.gameObjects;
         var _loc4_:int = _userRegistry.roomId;
         var _loc3_:String = _userRegistry.roomName;
         _userRegistry.registerRoom(-1,"SnowStorm");
         for each(var _loc7_ in _loc5_)
         {
            _loc6_ = _loc7_ as HumanGameObjectData;
            if(_loc6_ != null && _loc6_.userId != ownUserId)
            {
               _userRegistry.registerUser(_loc6_.userId,_loc6_.name,_loc6_.figure);
            }
         }
         _userRegistry.registerRoom(_loc4_,_loc3_);
      }
      
      private function onRoomReady(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1743 = _SafeCls_2030(param1).getParser();
         _userRegistry.registerRoom(_loc2_.roomId,"");
      }
      
      private function onGuestRoomResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2063 = _SafeCls_2099(param1).getParser();
         _userRegistry.registerRoom(_loc2_.data.flatId,_loc2_.data.roomName);
      }
      
      public function get userRegistry() : UserRegistry
      {
         return _userRegistry;
      }
      
      public function get chatRegistry() : ChatRegistry
      {
         return _chatRegistry;
      }
      
      public function get instantMessageRegistry() : InstantMessageRegistry
      {
         return _instantMessageRegistry;
      }
      
      private function onRoomEnter(param1:_SafeCls_2134) : void
      {
         var _loc2_:_SafeCls_2183 = _SafeCls_2134(param1).getParser();
         _SafeStr_4551 = _loc2_.guestRoomId;
      }
      
      private function onCfhTopics(param1:_SafeCls_1939) : void
      {
         var _loc2_:_SafeCls_2055 = param1.getParser();
         _callForHelpCategories = _loc2_.callForHelpCategories;
      }
      
      public function get callForHelpCategories() : Vector.<_SafeCls_1993>
      {
         return _callForHelpCategories;
      }
      
      public function get guardiansEnabled() : Boolean
      {
         return getBoolean("guardians.enabled");
      }
      
      public function get linkPattern() : String
      {
         return "help/";
      }
      
      public function get reportedUserId() : int
      {
         return _SafeStr_4577.reportedUserId;
      }
      
      public function get reportedUserName() : String
      {
         return _SafeStr_4577.reportedUserName;
      }
      
      public function get reportedRoomId() : int
      {
         return _SafeStr_4577.reportedRoomId;
      }
      
      public function get reportedExtraDataId() : String
      {
         return _SafeStr_4577.reportedExtraDataId;
      }
      
      public function get reportedRoomObjectId() : int
      {
         return _SafeStr_4577.reportedRoomObjectId;
      }
      
      public function set reportedUserId(param1:int) : void
      {
         _SafeStr_4577.reportedUserId = param1;
      }
      
      public function set reportedRoomId(param1:int) : void
      {
         _SafeStr_4577.reportedRoomId = param1;
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         if(param1 == "help/tour")
         {
            requestGuide();
         }
         if(param1.indexOf("help/report/room/") == 0)
         {
            _loc2_ = param1.split("/");
            if(_loc2_.length >= 5)
            {
               _loc3_ = parseInt(_loc2_[3]);
               _loc4_ = unescape(_loc2_.splice(4).join("/"));
               reportRoom(_loc3_,_loc4_,"");
            }
         }
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(_SafeStr_5593 != null)
         {
            _SafeStr_5593.onHabboToolbarEvent(param1);
         }
         if(_SafeStr_5156 != null)
         {
            _SafeStr_5156.onHabboToolbarEvent(param1);
         }
      }
      
      public function get callForHelpManager() : CallForHelpManager
      {
         return _SafeStr_4577;
      }
      
      public function toggleNewHelpWindow() : void
      {
         _SafeStr_5067.toggleWindow();
      }
      
      public function requestSanctionInfo(param1:Boolean) : void
      {
         sendMessage(new _SafeCls_2209());
      }
      
      public function requestReportsStatus() : void
      {
         sendMessage(new _SafeCls_2121());
      }
      
      private function onMySanctionStatusMessageEvent(param1:_SafeCls_1807) : void
      {
         _sanctionInfo.openWindow(param1);
      }
      
      private function onMyCfhReportStatusMessageEvent(param1:_SafeCls_1752) : void
      {
         _reportStatus.openWindow(param1);
      }
      
      public function openCfhFaq() : void
      {
         var _loc1_:String = context.configuration.getProperty("cfh.faq.url");
         if(!StringUtil.isEmpty(_loc1_))
         {
            navigateToURL(new URLRequest(_loc1_));
         }
      }
      
      public function get guideHelpManager() : GuideHelpManager
      {
         return _SafeStr_5156;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1743 = "_-ra"
 * @identifier _SafeCls_1752 = "_-UP"
 * @identifier _SafeCls_1788 = "_-P2x"
 * @identifier _SafeCls_1807 = "_-XE"
 * @identifier _SafeCls_1842 = "_-d1z"
 * @identifier _SafeCls_1871 = "_-K2e"
 * @identifier _SafeCls_1893 = "_-L"
 * @identifier _SafeCls_1939 = "_-s1h"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2030 = "_-rZ"
 * @identifier _SafeCls_2055 = "_-Fm"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2121 = "_-E1L"
 * @identifier _SafeCls_2131 = "_-A1W"
 * @identifier _SafeCls_2132 = "_-Z2c"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2138 = "_-A13"
 * @identifier _SafeCls_2153 = "_-Z"
 * @identifier _SafeCls_2183 = "_-oL"
 * @identifier _SafeCls_2205 = "_-T1W"
 * @identifier _SafeCls_2209 = "_-R1C"
 * @identifier _SafeCls_2238 = "_-S1V"
 * @identifier _SafeCls_2247 = "_-61k"
 * @identifier _SafeCls_2261 = "_-Zm"
 * @identifier _SafeCls_2262 = "_-F2q"
 * @identifier _SafeCls_2264 = "_-U2B"
 * @identifier _SafeCls_2274 = "_-e10"
 * @identifier _SafeCls_2309 = "_-B1L"
 * @identifier _SafePkg_1721 = "_-o1H"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2206 = "_-y2"
 * @identifier _SafePkg_2248 = "_-m1H"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_4551 = "_-51r"
 * @identifier _SafeStr_4577 = "_-UJ"
 * @identifier _SafeStr_4910 = "_-nU"
 * @identifier _SafeStr_5067 = "_-J1j"
 * @identifier _SafeStr_5156 = "_-6R"
 * @identifier _SafeStr_5205 = "_-72"
 * @identifier _SafeStr_5593 = "_-k18"
 * @identifier _SafeStr_5736 = "_-wV"
 * @identifier _SafeStr_5748 = "_-n14"
 * @identifier _SafeStr_5816 = "_-x1i"
 * @identifier _SafeStr_6147 = "_-VJ"
 * @identifier _SafeStr_6810 = "_-N2a"
 * @identifier _SafeStr_10213 = "_-v1i"
 */
