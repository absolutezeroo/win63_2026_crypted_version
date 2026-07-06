package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_1930;
   import _SafePkg_1731._SafeCls_1730;
   import _SafePkg_1731._SafeCls_2104;
   import _SafePkg_1731._SafeCls_2076;
   import _SafePkg_1731._SafeCls_2096;
   import _SafePkg_1731._SafeCls_1892;
   import _SafePkg_1731._SafeCls_2215;
   import _SafePkg_1731._SafeCls_1940;
   import _SafePkg_1731._SafeCls_2244;
   import _SafePkg_1731._SafeCls_2145;
   import _SafePkg_1731._SafeCls_2303;
   import _SafePkg_1731._SafeCls_2185;
   import _SafePkg_1731._SafeCls_2051;
   import _SafePkg_1731._SafeCls_2173;
   import _SafePkg_1731._SafeCls_1768;
   import _SafePkg_1731._SafeCls_1851;
   import _SafePkg_1731._SafeCls_2263;
   import _SafePkg_1731._SafeCls_1831;
   import _SafePkg_1731._SafeCls_2053;
   import _SafePkg_1731._SafeCls_1983;
   import _SafePkg_1731._SafeCls_1922;
   import _SafePkg_1731._SafeCls_2233;
   import _SafePkg_1731._SafeCls_2228;
   import _SafePkg_1731._SafeCls_2067;
   import _SafePkg_1731._SafeCls_1904;
   import _SafePkg_1731._SafeCls_2180;
   import _SafePkg_1731._SafeCls_2159;
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_1820._SafeCls_1819;
   import _SafePkg_2008._SafeCls_2007;
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1891._SafeCls_1956;
   import _SafePkg_1789._SafeCls_1949;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_1789._SafeCls_2038;
   import _SafePkg_1789._SafeCls_2084;
   import _SafePkg_1789._SafeCls_1795;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_2184._SafeCls_2183;
   import _SafePkg_2064._SafeCls_2282;
   import _SafePkg_2064._SafeCls_2063;
   import _SafePkg_1708._SafeCls_1924;
   import com.sulake.core.assets.BitmapDataAsset;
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
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.groups.badge_leaderboard.BadgeLeaderboardController;
   import com.sulake.habbo.groups.events.HabboGroupsEditorData;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator.IHabboNewNavigator;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboNewNavigator;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   
   public class HabboGroupsManager extends _SafeCls_50 implements _SafeCls_92, ILinkEventTracker
   {
      
      public static const GROUPS_TRACKING_CATEGORY:String = "HabboGroups";
      
      private var _communication:_SafeCls_73;
      
      private var _windowManager:_SafeCls_63;
      
      private var _localization:_SafeCls_85;
      
      private var _navigator:_SafeCls_93;
      
      private var _newNavigator:IHabboNewNavigator;
      
      private var _friendlist:_SafeCls_66;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolbar:IHabboToolbar;
      
      private var _habboTracking:_SafeCls_72;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _SafeStr_5630:DetailsWindowCtrl;
      
      private var _SafeStr_5341:GuildMembersWindowCtrl;
      
      private var _SafeStr_5442:GuildManagementWindowCtrl;
      
      private var _SafeStr_5106:ExtendedProfileWindowCtrl;
      
      private var _SafeStr_6265:HcRequiredWindowCtrl;
      
      private var _SafeStr_6928:GroupCreatedWindowCtrl;
      
      private var _SafeStr_5157:GroupRoomInfoCtrl;
      
      private var _SafeStr_6126:BadgeLeaderboardController;
      
      private var _SafeStr_8664:_SafeCls_2215;
      
      private var _SafeStr_7521:int;
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_9811:Boolean;
      
      private var _SafeStr_5283:GuildKickData;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      public function HabboGroupsManager(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_5630 = new DetailsWindowCtrl(this);
         _SafeStr_5341 = new GuildMembersWindowCtrl(this);
         _SafeStr_5442 = new GuildManagementWindowCtrl(this);
         _SafeStr_5106 = new ExtendedProfileWindowCtrl(this);
         _SafeStr_6265 = new HcRequiredWindowCtrl(this);
         _SafeStr_6928 = new GroupCreatedWindowCtrl(this);
         _SafeStr_5157 = new GroupRoomInfoCtrl(this);
         _SafeStr_6126 = new BadgeLeaderboardController(this,param1,0,param3);
         _SafeCls_51.log("HabboGroupsManager initialized: " + param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboNewNavigator(),function(param1:IHabboNewNavigator):void
         {
            _newNavigator = param1;
         }),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_66):void
         {
            _friendlist = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _habboTracking = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_2303(onGuildEditInfo));
         addMessageEvent(new _SafeCls_2244(onExtendedProfileChanged));
         addMessageEvent(new _SafeCls_2159(onExtendedProfile));
         addMessageEvent(new _SafeCls_1922(onGroupDetailsChanged));
         addMessageEvent(new _SafeCls_2263(onGuildEditorData));
         addMessageEvent(new _SafeCls_1940(onGuildCreated));
         addMessageEvent(new _SafeCls_2145(onKickConfirmation));
         addMessageEvent(new _SafeCls_1930(_SafeStr_5341.onGuildMembershipRejected));
         addMessageEvent(new _SafeCls_2134(onRoomEnter));
         addMessageEvent(new _SafeCls_2173(onGuildCreationInfo));
         addMessageEvent(new _SafeCls_2104(onGroupDeactivated));
         addMessageEvent(new _SafeCls_1768(_SafeStr_5341.onGuildMemberMgmtFailed));
         addMessageEvent(new _SafeCls_1851(onRelationshipStatusInfo));
         addMessageEvent(new _SafeCls_1892(onJoinFailed));
         addMessageEvent(new _SafeCls_2076(_SafeStr_5341.onMembershipRequested));
         addMessageEvent(new _SafeCls_2180(onSubscriptionInfo));
         addMessageEvent(new _SafeCls_1904(onGroupDetails));
         addMessageEvent(new _SafeCls_2007(onFlatCreated));
         addMessageEvent(new _SafeCls_2099(onRoomInfo));
         addMessageEvent(new _SafeCls_2233(_SafeStr_5341.onGuildMembers));
         addMessageEvent(new _SafeCls_2051(onGuildEditFailed));
         addMessageEvent(new _SafeCls_1928(onRoomLeave));
         addMessageEvent(new _SafeCls_1730(_SafeStr_5341.onGuildMembershipUpdated));
         addMessageEvent(new _SafeCls_1924(onUserObject));
         addMessageEvent(new _SafeCls_2067(onUserBadgesMessage));
         context.addLinkEventTracker(this);
         context.addLinkEventTracker(_SafeStr_5106);
         context.addLinkEventTracker(_SafeStr_6126);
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
            _messageEvents = null;
         }
         if(_SafeStr_5630)
         {
            _SafeStr_5630.dispose();
            _SafeStr_5630 = null;
         }
         if(_SafeStr_5341)
         {
            _SafeStr_5341.dispose();
            _SafeStr_5341 = null;
         }
         if(_SafeStr_5442)
         {
            _SafeStr_5442.dispose();
            _SafeStr_5442 = null;
         }
         if(_SafeStr_5106)
         {
            _SafeStr_5106.dispose();
            _SafeStr_5106 = null;
         }
         if(_SafeStr_6265)
         {
            _SafeStr_6265.dispose();
            _SafeStr_6265 = null;
         }
         if(_SafeStr_6928)
         {
            _SafeStr_6928.dispose();
            _SafeStr_6928 = null;
         }
         if(_SafeStr_5157)
         {
            _SafeStr_5157.dispose();
            _SafeStr_5157 = null;
         }
         if(_SafeStr_6126)
         {
            _SafeStr_6126.dispose();
            _SafeStr_6126 = null;
         }
         super.dispose();
      }
      
      public function get linkPattern() : String
      {
         return "group/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length != 2)
         {
            return;
         }
         var _loc3_:int = int(_loc2_[1]);
         openGroupInfo(_loc3_);
      }
      
      public function showGroupBadgeInfo(param1:Boolean, param2:int) : void
      {
         openGroupInfo(param2);
         send(new _SafeCls_2175("HabboGroups","" + param2,"badge clicked"));
      }
      
      public function showBadgeLeaderboard(param1:int, param2:int = -1, param3:int = 0) : void
      {
         if(_SafeStr_6126 != null)
         {
            _SafeStr_6126.showBadgeLeaderboard(param1,param2,param3);
         }
      }
      
      public function openGroupInfo(param1:int) : void
      {
         send(new _SafeCls_1949(param1,true));
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_1728
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:_SafeCls_1728 = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1);
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = _windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
         }
         return _loc3_;
      }
      
      public function getButtonImage(param1:String) : BitmapData
      {
         var _loc3_:String = param1;
         var _loc6_:_SafeCls_1742 = assets.getAssetByName(_loc3_);
         var _loc4_:BitmapDataAsset = BitmapDataAsset(_loc6_);
         var _loc2_:BitmapData = BitmapData(_loc4_.content);
         var _loc5_:BitmapData = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         _loc5_.draw(_loc2_);
         return _loc5_;
      }
      
      public function openGroupForum(param1:int) : void
      {
         context.createLinkEvent("groupforum/" + param1);
      }
      
      private function onGroupDeactivated(param1:IMessageEvent) : void
      {
         var _loc2_:int = int(_SafeCls_2104(param1).groupId);
         _SafeStr_5630.onGroupDeactivated(_loc2_);
         _SafeStr_5157.onGroupDeactivated(_loc2_);
      }
      
      private function onGroupDetails(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2185 = _SafeCls_1904(param1).data;
         _SafeStr_5630.onGroupDetails(_loc2_);
         _SafeStr_5106.onGroupDetails(_loc2_);
         _SafeStr_5157.onGroupDetails(_loc2_);
      }
      
      private function onExtendedProfile(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2228 = _SafeCls_2159(param1).data;
         if(_loc2_.openProfileWindow)
         {
            _SafeStr_5106.badgeUpdateExpected = true;
            _SafeStr_5106.relationshipUpdateExpected = true;
            _SafeStr_5106.onProfile(_loc2_);
         }
      }
      
      private function onExtendedProfileChanged(param1:IMessageEvent) : void
      {
         var _loc2_:int = int(_SafeCls_2244(param1).userId);
         _SafeStr_5106.onProfileChanged(_loc2_);
      }
      
      private function onGroupDetailsChanged(param1:IMessageEvent) : void
      {
         var _loc2_:int = int(_SafeCls_1922(param1).groupId);
         if(_SafeStr_5630.isDisplayingGroup(_loc2_) || _SafeStr_5157.isDisplayingGroup(_loc2_))
         {
            send(new _SafeCls_1949(_loc2_,false));
         }
      }
      
      private function onJoinFailed(param1:IMessageEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:int = int(_SafeCls_1892(param1).reason);
         if(_loc2_ == 4)
         {
            _SafeStr_6265.show(false);
         }
         else
         {
            _loc3_ = "group.joinfail." + _loc2_;
            _loc4_ = _localization.getLocalization(_loc3_,_loc3_);
            _windowManager.alert("${group.joinfail.title}",_loc4_,0,onAlertClose);
         }
      }
      
      private function onGuildCreationInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2053 = _SafeCls_2173(param1).data;
         _SafeStr_5442.onGuildCreationInfo(_loc2_);
         requestGuildEditorData();
      }
      
      private function onGuildEditInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1831 = _SafeCls_2303(param1).data;
         _SafeStr_5442.onGuildEditInfo(_loc2_);
         requestGuildEditorData();
      }
      
      private function onRoomLeave(param1:IMessageEvent) : void
      {
         _SafeStr_5630.close();
         _SafeStr_5157.close();
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         _SafeStr_5630.close();
         _SafeStr_5157.close();
         var _loc2_:_SafeCls_2183 = _SafeCls_2134(param1).getParser();
         _SafeStr_6722 = _loc2_.guestRoomId;
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
      }
      
      private function onGuildEditorData(param1:IMessageEvent) : void
      {
         _SafeStr_8664 = _SafeCls_2263(param1).data;
         events.dispatchEvent(new HabboGroupsEditorData());
      }
      
      private function onGuildEditFailed(param1:IMessageEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:int = int(_SafeCls_2051(param1).reason);
         if(_loc2_ == 2)
         {
            _SafeStr_6265.show(true);
         }
         else
         {
            _loc3_ = "group.edit.fail." + _loc2_;
            _loc4_ = _localization.getLocalization(_loc3_,_loc3_);
            _windowManager.alert("${group.edit.fail.title}",_loc4_,0,onAlertClose);
         }
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1819 = _SafeCls_1924(param1).getParser();
         _SafeStr_7521 = _loc2_.id;
      }
      
      private function onFlatCreated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2282 = _SafeCls_2007(param1).getParser();
         _SafeStr_5442.onFlatCreated(_loc2_.flatId,_loc2_.flatName);
      }
      
      private function onGuildCreated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1940 = _SafeCls_1940(param1);
         _SafeStr_6928.show(_loc2_.groupId);
         _SafeStr_5442.close();
         _SafeStr_5157.expectedGroupId = _loc2_.groupId;
         if(_SafeStr_6722 != _loc2_.baseRoomId)
         {
            _navigator.goToPrivateRoom(_loc2_.baseRoomId);
         }
      }
      
      private function onKickConfirmation(param1:IMessageEvent) : void
      {
         var _loc4_:int = int(_SafeCls_2145(param1).userId());
         var _loc6_:int = int(_SafeCls_2145(param1).furniCount());
         var _loc5_:_SafeCls_1983 = null;
         var _loc2_:_SafeCls_2096 = _SafeStr_5341.data;
         var _loc3_:String = _SafeStr_5283.targetBlocked ? "group.block" : "group.kick";
         if(_loc6_ > 0)
         {
            if(_loc4_ == _SafeStr_7521)
            {
               localization.registerParameter("group.leaveconfirm.desc","amount",_loc6_.toString());
               _windowManager.confirm("${group.leaveconfirm.title}","${group.leaveconfirm.desc}",0,onKickConfirmationClose);
            }
            else
            {
               _loc5_ = _loc2_.getUser(_loc4_);
               localization.registerParameter(_loc3_ + "confirm.desc","amount",_loc6_.toString());
               localization.registerParameter(_loc3_ + "confirm.desc","user",_loc5_.userName);
               _windowManager.confirm("${" + _loc3_ + "confirm.title}","${" + _loc3_ + "confirm.desc}",0,onKickConfirmationClose);
            }
         }
         else if(_loc4_ == _SafeStr_7521)
         {
            _windowManager.confirm("${group.leaveconfirm.title}","${group.leaveconfirm_nofurni.desc}",0,onKickConfirmationClose);
         }
         else if(_loc2_)
         {
            _loc5_ = _loc2_.getUser(_loc4_);
            localization.registerParameter(_loc3_ + "confirm_nofurni.desc","user",_loc5_.userName);
            _windowManager.confirm("${" + _loc3_ + "confirm.title}","${" + _loc3_ + "confirm_nofurni.desc}",0,onKickConfirmationClose);
         }
      }
      
      private function onKickConfirmationClose(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         if(param1 == null || Boolean(param1.disposed) || _SafeStr_5283 == null)
         {
            _SafeStr_5283 = null;
            return;
         }
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            send(new _SafeCls_2084(_SafeStr_5283.kickGuildId,_SafeStr_5283.kickTargetId,_SafeStr_5283.targetBlocked));
         }
         _SafeStr_5283 = null;
      }
      
      private function onSubscriptionInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1956 = _SafeCls_2180(param1).getParser();
         _SafeStr_9811 = _loc2_.isVIP && _loc2_.minutesUntilExpiration > 0;
         _SafeStr_5442.onSubscriptionChange();
      }
      
      private function onRoomInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2063 = _SafeCls_2099(param1).getParser();
         if(_loc2_.enterRoom)
         {
            _SafeStr_5157.onRoomInfo(_loc2_.data);
         }
      }
      
      private function onRelationshipStatusInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1851 = _SafeCls_1851(param1);
         _SafeStr_5106.onRelationshipStatusInfo(_loc2_.userId,_loc2_.relationshipStatusMap);
      }
      
      private function onUserBadgesMessage(param1:_SafeCls_2067) : void
      {
         _SafeStr_5106.onUserBadges(param1.userId,param1.selectedBadges);
      }
      
      private function requestGuildEditorData() : void
      {
         if(_SafeStr_8664 == null)
         {
            send(new _SafeCls_2038());
         }
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get guildManagementWindowCtrl() : GuildManagementWindowCtrl
      {
         return _SafeStr_5442;
      }
      
      public function get groupRoomInfoCtrl() : GroupRoomInfoCtrl
      {
         return _SafeStr_5157;
      }
      
      public function get groupRoomInfoEnabled() : Boolean
      {
         return getBoolean("groupRoomInfo.enabled");
      }
      
      public function get groupDeletionEnabled() : Boolean
      {
         return getBoolean("group.deletion.enabled");
      }
      
      public function get groupRoomInfoBadgeEnabled() : Boolean
      {
         return groupRoomInfoEnabled && getBoolean("groupRoomInfo.badge.enabled");
      }
      
      public function get toolbarAttachEnabled() : Boolean
      {
         return groupRoomInfoEnabled && getBoolean("groupRoomInfo.attach.enabled");
      }
      
      public function get isActivityDisplayEnabled() : Boolean
      {
         return getBoolean("activity.point.display.enabled");
      }
      
      public function get guildEditorData() : _SafeCls_2215
      {
         return _SafeStr_8664;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_7521;
      }
      
      public function get navigator() : _SafeCls_93
      {
         return _newNavigator.legacyNavigator;
      }
      
      public function get friendlist() : _SafeCls_66
      {
         return _friendlist;
      }
      
      public function get guildMembersWindowCtrl() : GuildMembersWindowCtrl
      {
         return _SafeStr_5341;
      }
      
      public function get habboTracking() : _SafeCls_72
      {
         return _habboTracking;
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_habboTracking != null)
         {
            _habboTracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function updateVisibleExtendedProfile(param1:int) : void
      {
         _SafeStr_5106.updateVisibleExtendedProfile(param1);
      }
      
      public function showExtendedProfile(param1:int) : void
      {
         send(new _SafeCls_2154(param1));
      }
      
      public function openCatalog(param1:String) : void
      {
         _catalog.openCatalogPage(param1);
      }
      
      public function openVipPurchase(param1:String) : void
      {
         _catalog.openClubCenter();
      }
      
      public function get hasVip() : Boolean
      {
         return _SafeStr_9811;
      }
      
      public function handleUserKick(param1:int, param2:int) : void
      {
         _SafeStr_5283 = new GuildKickData(param1,param2);
         send(new _SafeCls_1795(param2,param1));
      }
      
      public function handleUserBlock(param1:int, param2:int) : void
      {
         _SafeStr_5283 = new GuildKickData(param1,param2,true);
         send(new _SafeCls_1795(param2,param1));
      }
      
      public function get newNavigator() : IHabboNewNavigator
      {
         return _newNavigator;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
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
 * @identifier _SafeCls_92 = "_-m0"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1730 = "_-2C"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1768 = "_-dS"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1795 = "_-t17"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1831 = "_-iV"
 * @identifier _SafeCls_1851 = "_-dU"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1892 = "_-LP"
 * @identifier _SafeCls_1904 = "_-wW"
 * @identifier _SafeCls_1922 = "_-rQ"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_1930 = "_-012"
 * @identifier _SafeCls_1940 = "_-N2K"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_1956 = "_-K0"
 * @identifier _SafeCls_1983 = "_-q1F"
 * @identifier _SafeCls_2007 = "_-22H"
 * @identifier _SafeCls_2038 = "_-N1c"
 * @identifier _SafeCls_2051 = "_-V1F"
 * @identifier _SafeCls_2053 = "_-kJ"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2067 = "_-v1C"
 * @identifier _SafeCls_2076 = "_-72r"
 * @identifier _SafeCls_2084 = "_-pH"
 * @identifier _SafeCls_2096 = "_-D20"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2104 = "_-410"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2145 = "_-Q1T"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2159 = "_-yW"
 * @identifier _SafeCls_2173 = "_-V4"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2180 = "_-ww"
 * @identifier _SafeCls_2183 = "_-oL"
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafeCls_2215 = "_-Ms"
 * @identifier _SafeCls_2228 = "_-tk"
 * @identifier _SafeCls_2233 = "_-sz"
 * @identifier _SafeCls_2244 = "_-P1R"
 * @identifier _SafeCls_2263 = "_-e1G"
 * @identifier _SafeCls_2282 = "_-C2p"
 * @identifier _SafeCls_2303 = "_-Q2F"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_5106 = "_-Bh"
 * @identifier _SafeStr_5157 = "_-n1"
 * @identifier _SafeStr_5283 = "_-wB"
 * @identifier _SafeStr_5341 = "_-M10"
 * @identifier _SafeStr_5442 = "_-81j"
 * @identifier _SafeStr_5630 = "_-s1p"
 * @identifier _SafeStr_6126 = "_-i1h"
 * @identifier _SafeStr_6265 = "_-M1"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_6928 = "_-cY"
 * @identifier _SafeStr_7521 = "_-x1q"
 * @identifier _SafeStr_8664 = "_-tv"
 * @identifier _SafeStr_9811 = "_-V1Z"
 */
