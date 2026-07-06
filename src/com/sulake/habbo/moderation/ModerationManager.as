package com.sulake.habbo.moderation
{
   import _SafePkg_2231._SafeCls_2230;
   import _SafePkg_1753._SafeCls_1993;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.friendbar.IHabboFriendBar;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFriendBar;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDNewModerationTool;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class ModerationManager extends _SafeCls_50 implements IHabboModeration
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _communication:_SafeCls_73;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _navigator:_SafeCls_93;
      
      private var _soundManager:_SafeCls_95;
      
      private var _tracking:_SafeCls_72;
      
      private var _friendBar:IHabboFriendBar;
      
      private var _SafeStr_9334:ModerationMessageHandler;
      
      private var _SafeStr_6771:IssueManager;
      
      private var _SafeStr_6212:StartPanelCtrl;
      
      private var _SafeStr_8877:WindowTracker;
      
      private var _initMsg:_SafeCls_2230;
      
      private var _SafeStr_9439:int;
      
      public function ModerationManager(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_6212 = new StartPanelCtrl(this);
         _SafeStr_8877 = new WindowTracker();
         param1.attachComponent(new _SafeCls_1981(param1,param2,param3),[new IIDNewModerationTool()]);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_95):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            IssueCategoryNames.setLocalizationManager(param1);
         }),new ComponentDependency(new IIDHabboFriendBar(),function(param1:IHabboFriendBar):void
         {
            _friendBar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         if(HabboComponentFlags.isRoomViewerMode(flags))
         {
            return;
         }
         _SafeStr_9334 = new ModerationMessageHandler(this);
         _SafeStr_6771 = new IssueManager(this);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6212 != null)
         {
            _SafeStr_6212.dispose();
            _SafeStr_6212 = null;
         }
         super.dispose();
      }
      
      public function userSelected(param1:int, param2:String) : void
      {
         _SafeCls_51.log("USER SELECTED: " + param1 + ", " + param2);
         this._SafeStr_6212.userSelected(param1,param2);
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get issueManager() : IssueManager
      {
         return _SafeStr_6771;
      }
      
      public function get connection() : IConnection
      {
         return _communication.connection;
      }
      
      public function get startPanel() : StartPanelCtrl
      {
         return _SafeStr_6212;
      }
      
      public function get initMsg() : _SafeCls_2230
      {
         return _initMsg;
      }
      
      public function get messageHandler() : ModerationMessageHandler
      {
         return _SafeStr_9334;
      }
      
      public function get windowTracker() : WindowTracker
      {
         return _SafeStr_8877;
      }
      
      public function get currentFlatId() : int
      {
         return _SafeStr_9439;
      }
      
      public function get soundManager() : _SafeCls_95
      {
         return _soundManager;
      }
      
      public function set initMsg(param1:_SafeCls_2230) : void
      {
         _initMsg = param1;
      }
      
      public function set currentFlatId(param1:int) : void
      {
         _SafeStr_9439 = param1;
      }
      
      public function get isModerator() : Boolean
      {
         return _sessionDataManager.hasSecurity(5);
      }
      
      public function getXmlWindow(param1:String, param2:String = "_xml", param3:int = 1) : _SafeCls_1728
      {
         var _loc6_:_SafeCls_1742 = null;
         var _loc4_:XmlAsset = null;
         var _loc5_:_SafeCls_1728 = null;
         try
         {
            _loc6_ = assets.getAssetByName(param1 + param2);
            _loc4_ = XmlAsset(_loc6_);
            _loc5_ = _windowManager.buildFromXML(XML(_loc4_.content),param3);
         }
         catch(e:Error)
         {
         }
         return _loc5_;
      }
      
      public function openHkPage(param1:String, param2:String) : void
      {
         var _loc4_:String = getProperty(param1);
         var _loc5_:String = _loc4_ + param2;
         HabboWebTools.navigateToURL(_loc5_,"housekeeping");
      }
      
      public function goToRoom(param1:int) : void
      {
         _navigator.goToPrivateRoom(param1);
      }
      
      public function openThread(param1:int, param2:int) : void
      {
         context.createLinkEvent("groupforum/" + param1 + "/" + param2);
      }
      
      public function openThreadMessage(param1:int, param2:int, param3:int) : void
      {
         context.createLinkEvent("groupforum/" + param1 + "/" + param2 + "/" + param3);
      }
      
      internal function logEvent(param1:String, param2:String) : void
      {
         if(_tracking != null)
         {
            _tracking.trackEventLog("Moderation",param2,param1);
         }
      }
      
      internal function trackGoogle(param1:String, param2:int = -1) : void
      {
         if(_tracking != null)
         {
            _tracking.trackGoogle("moderationManager",param1,param2);
         }
      }
      
      public function set cfhTopics(param1:Vector.<_SafeCls_1993>) : void
      {
         _SafeStr_6771.setCfhTopics(param1);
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
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1981 = "_-D1e"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2230 = "_-YN"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_6212 = "_-j1V"
 * @identifier _SafeStr_6771 = "_-o1y"
 * @identifier _SafeStr_8877 = "_-41U"
 * @identifier _SafeStr_9334 = "_-N2T"
 * @identifier _SafeStr_9439 = "_-V19"
 */
