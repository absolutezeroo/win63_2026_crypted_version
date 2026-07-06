package com.sulake.habbo.friendlist
{
   import _SafePkg_1820._SafeCls_1819;
   import _SafePkg_1727.*;
   import _SafePkg_1708._SafeCls_2301;
   import _SafePkg_1708._SafeCls_1924;
   import _SafePkg_1755.*;
   import _SafePkg_1764.*;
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
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_2290;
   import com.sulake.habbo.friendlist.domain.*;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.messenger._SafeCls_96;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboMessenger;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class HabboFriendList extends _SafeCls_50 implements _SafeCls_66, _SafeCls_67, ILinkEventTracker
   {
      
      public static const AVATAR_FACE_NAME:String = "face";
      
      private var _windowManager:_SafeCls_63;
      
      private var _communication:_SafeCls_73;
      
      private var _messenger:_SafeCls_96;
      
      private var _localization:_SafeCls_85;
      
      private var _avatarManager:_SafeCls_581;
      
      private var _sessionData:ISessionDataManager;
      
      private var _tracking:_SafeCls_72;
      
      private var _SafeStr_9809:_SafeCls_2281;
      
      private var _SafeStr_5431:FriendListTabs;
      
      private var _SafeStr_4550:FriendListView;
      
      private var _openedToWebPopup:OpenedToWebPopup;
      
      private var _SafeStr_7521:int;
      
      internal var _categories:FriendCategories;
      
      private var _SafeStr_4724:FriendRequests;
      
      private var _avatarSearchResults:AvatarSearchResults;
      
      private var _notifications:_SafeCls_180;
      
      private var _SafeStr_5800:Timer;
      
      private var _SafeStr_9383:int;
      
      private var _SafeStr_9387:Boolean = false;
      
      private var _lastRoomInvitationTime:int = -60000;
      
      public function HabboFriendList(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _categories = new FriendCategories(new FriendCategoriesDeps(this));
         _avatarSearchResults = new AvatarSearchResults(new AvatarSearchDeps(this));
         _SafeStr_9809 = new _SafeCls_2281();
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDHabboMessenger(),function(param1:_SafeCls_96):void
         {
            _messenger = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionData = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1924(onUserObject));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2278(onMessengerInit));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2047(onFriendsListFragment));
         context.addLinkEventTracker(this);
         send(new _SafeCls_1794());
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         context.removeLinkEventTracker(this);
         if(_SafeStr_5800)
         {
            _SafeStr_5800.stop();
            _SafeStr_5800.removeEventListener("timer",sendFriendListUpdate);
            _SafeStr_5800 = null;
         }
         super.dispose();
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking != null)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function openHabboWebPage(param1:String, param2:Dictionary, param3:int, param4:int) : void
      {
         var _loc6_:String = getProperty(param1,param2);
         try
         {
            HabboWebTools.navigateToURL(_loc6_,"habboMain");
         }
         catch(e:Error)
         {
            _SafeCls_51.log("GOT ERROR: " + e);
         }
         if(_openedToWebPopup == null)
         {
            _openedToWebPopup = new OpenedToWebPopup(this);
         }
         _openedToWebPopup.show(param3,param4);
      }
      
      public function getText(param1:String) : String
      {
         return _localization.getLocalization(param1);
      }
      
      public function registerParameter(param1:String, param2:String, param3:String) : void
      {
         _localization.registerParameter(param1,param2,param3);
      }
      
      public function showLimitReachedAlert() : void
      {
         registerParameter("friendlist.listfull.text","mylimit","" + friendRequests.limit);
         registerParameter("friendlist.listfull.text","clublimit","" + friendRequests.clubLimit);
         simpleAlert("${friendlist.listfull.title}","${friendlist.listfull.text}");
      }
      
      public function showFriendRequestSentAlert(param1:String) : void
      {
         registerParameter("friendlist.friendrequestsent.text","user_name",param1);
         simpleAlert("${friendlist.friendrequestsent.title}","${friendlist.friendrequestsent.text}");
      }
      
      public function getFriend(param1:int) : _SafeCls_1760
      {
         if(_SafeStr_4550 == null)
         {
            _SafeCls_51.log("Cannot process getFriend. Friendlist not initialized.");
            return null;
         }
         return _categories.findFriend(param1);
      }
      
      public function canBeAskedForAFriend(param1:int) : Boolean
      {
         if(_SafeStr_4550 == null)
         {
            _SafeCls_51.log("Cannot process canBeAskedForAFriend. Friendlist not initialized.");
            return false;
         }
         return this.getFriend(param1) == null && !searchResults.isFriendRequestSent(param1) && categories.getFriendCount(false) < friendRequests.limit;
      }
      
      public function askForAFriend(param1:int, param2:String) : Boolean
      {
         if(_SafeStr_4550 == null)
         {
            _SafeCls_51.log("Cannot ask for friend. Friendlist not initialized.");
            return false;
         }
         if(searchResults.isFriendRequestSent(param1))
         {
            return true;
         }
         if(!canBeAskedForAFriend(param1))
         {
            return false;
         }
         send(new _SafeCls_1916(param2));
         searchResults.setFriendRequestSent(param1);
         send(new _SafeCls_2290());
         return true;
      }
      
      public function openFriendList() : void
      {
         openFriendListWithTab(1);
      }
      
      public function openFriendRequests() : void
      {
         openFriendListWithTab(2);
      }
      
      public function openFriendSearch() : void
      {
         openFriendListWithTab(3);
         SearchView(_SafeStr_5431.findTab(3).tabView).focus();
      }
      
      public function close() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.close();
         }
      }
      
      public function alignBottomLeftTo(param1:Point) : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.alignBottomLeftTo(param1);
         }
      }
      
      public function isOpen() : Boolean
      {
         if(_SafeStr_4550)
         {
            return _SafeStr_4550.isOpen();
         }
         return false;
      }
      
      public function currentTabId() : int
      {
         if(_SafeStr_4550 == null || !_SafeStr_4550.isOpen())
         {
            return 0;
         }
         return _SafeStr_9383;
      }
      
      private function openFriendListWithTab(param1:int) : void
      {
         if(_SafeStr_4550 == null)
         {
            _SafeCls_51.log("Cannot open friendlist. Friendlist not initialized.");
            return;
         }
         _SafeStr_4550.openFriendList();
         var _loc2_:FriendListTab = tabs.findTab(param1);
         if(_loc2_ != tabs.findSelectedTab())
         {
            tabs.toggleSelected(_loc2_);
            view.refresh("openFriendList");
         }
         _SafeStr_4550.mainWindow.activate();
         _SafeStr_9383 = param1;
      }
      
      public function getFriendCount(param1:Boolean, param2:Boolean) : int
      {
         if(_SafeStr_4550 == null)
         {
            _SafeCls_51.log("Cannot get friend count. Friendlist not initialized.");
            return 0;
         }
         return this._categories.getFriendCount(param1,param2);
      }
      
      public function getButton(param1:String, param2:String, param3:Function, param4:int = 0, param5:int = 0, param6:int = 0) : _SafeCls_2133
      {
         var _loc8_:BitmapData = getButtonImage(param2);
         var _loc7_:_SafeCls_2133 = _windowManager.createWindow(param1,"",21,0,1 | 0x10,new Rectangle(param4,param5,_loc8_.width,_loc8_.height),param3,param6) as _SafeCls_2133;
         _loc7_.bitmap = _loc8_;
         return _loc7_;
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_1728
      {
         var _loc3_:_SafeCls_1742 = assets.getAssetByName(param1 + "_xml");
         var _loc2_:XmlAsset = XmlAsset(_loc3_);
         return _windowManager.buildFromXML(XML(_loc2_.content));
      }
      
      public function isMessagesPersisted() : Boolean
      {
         return getBoolean("friend_list.persistent_message_status.enabled");
      }
      
      public function getSmallGroupBadgeBitmap(param1:String) : BitmapData
      {
         if(_sessionData)
         {
            return _sessionData.getGroupBadgeSmallImage(param1);
         }
         return null;
      }
      
      public function getAvatarFaceBitmap(param1:String) : BitmapData
      {
         var _loc3_:Boolean = getBoolean("zoom.enabled");
         var _loc4_:_SafeCls_1793 = _avatarManager.createAvatarImage(param1,_loc3_ ? "h" : "sh",null,this);
         if(!_loc4_)
         {
            return null;
         }
         var _loc2_:BitmapData = HabboFaceFocuser.focusUserFace(_loc4_,"head",2,_loc3_ ? 0.5 : 1,20,20);
         _loc4_.dispose();
         return _loc2_;
      }
      
      public function isEmbeddedMinimailEnabled() : Boolean
      {
         var _loc1_:String = getProperty("client.minimail.embed.enabled");
         return _loc1_ == "true";
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1819 = (param1 as _SafeCls_1924).getParser();
         _SafeStr_7521 = _loc2_.id;
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1754 = (param1 as _SafeCls_2047).getParser();
         for each(var _loc3_ in _loc2_.friendFragment)
         {
            _categories.addFriend(new Friend(_loc3_));
         }
         if(_loc2_.fragmentNo == _loc2_.totalFragments - 1)
         {
            _categories.sort();
            _SafeStr_9387 = true;
            _categories.findCategory(-1).setOpen(_categories.getFriendCount(true,false) == 0);
         }
      }
      
      private function onMessengerInit(param1:IMessageEvent) : void
      {
         _SafeStr_4550 = new FriendListView(this);
         var _loc2_:_SafeCls_2032 = (param1 as _SafeCls_2278).getParser();
         _SafeStr_4724 = new FriendRequests(new FriendRequestsDeps(this),_loc2_.userFriendLimit,_loc2_.extendedFriendLimit);
         _categories.addCategory(new FriendCategory(0,getText("friendlist.friends")));
         _categories.addCategory(new FriendCategory(-1,getText("friendlist.friends.offlinecaption")));
         _SafeStr_5431 = new FriendListTabs(new FriendListTabsDeps(this));
         if(!_SafeStr_5800)
         {
            _SafeStr_5800 = new Timer(1000000);
            _SafeStr_5800.addEventListener("timer",sendFriendListUpdate);
            _SafeStr_5800.start();
         }
         getFriendRequests();
         registerListeners();
         _SafeCls_51.log("FRIENDLIST INITIALIZED SUCCESSFULLY");
      }
      
      public function trackFriendListEvent(param1:String) : void
      {
         events.dispatchEvent(new Event(param1));
      }
      
      private function getSortedFriends(param1:Array) : Array
      {
         var _loc3_:Array = [];
         var _loc6_:Dictionary = new Dictionary();
         for each(var _loc5_ in param1)
         {
            _loc3_.push(_loc5_.name.toLowerCase());
            _loc6_[_loc5_.name.toLowerCase()] = _loc5_;
         }
         _loc3_.sort();
         var _loc2_:Array = [];
         for each(var _loc4_ in _loc3_)
         {
            _loc2_.push(_loc6_[_loc4_]);
         }
         return _loc2_;
      }
      
      private function registerListeners() : void
      {
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2256(onAcceptFriendResult));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2218(onRoomInviteError));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1832(onMessengerError));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1877(onFriendListUpdate));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2301(onUserRights));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2229(onFollowFriendFailed));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1979(onFriendRequests));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2318(onHabboSearchResult));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_1763(onNewFriendRequest));
      }
      
      private function getFriendRequests() : void
      {
         _SafeCls_51.log("Sending friend requests request");
         send(new _SafeCls_2118());
      }
      
      protected function sendFriendListUpdate(param1:Event) : void
      {
         _SafeCls_51.log("Sending update request");
         send(new _SafeCls_1726());
      }
      
      private function onFriendRequests(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1947 = (param1 as _SafeCls_1979).getParser();
         _SafeStr_4724.clearAndUpdateView(false);
         for each(var _loc3_ in _loc2_.reqs)
         {
            _SafeStr_4724.addRequest(new FriendRequest(_loc3_));
         }
         if(_loc2_.reqs.length > 0)
         {
            _SafeStr_5431.findTab(2).setNewMessageArrived(true);
         }
         _SafeStr_4550.refresh("friendRequests");
      }
      
      private function onNewFriendRequest(param1:IMessageEvent) : void
      {
         _SafeCls_51.log("Received new friend request");
         var _loc2_:_SafeCls_2021 = (param1 as _SafeCls_1763).getParser();
         var _loc4_:FriendRequest = new FriendRequest(_loc2_.req);
         _SafeStr_4724.addRequestAndUpdateView(_loc4_);
         var _loc3_:FriendListTab = _SafeStr_5431.findTab(2);
         _loc3_.setNewMessageArrived(true);
         _SafeStr_4550.refresh("newFriendRequest");
      }
      
      private function onAcceptFriendResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1878 = (param1 as _SafeCls_2256).getParser();
         for each(var _loc3_ in _loc2_.failures)
         {
            friendRequests.acceptFailed(_loc3_.senderId);
            showAlertView(_loc3_.errorCode);
         }
      }
      
      private function onHabboSearchResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2237 = (param1 as _SafeCls_2318).getParser();
         _avatarSearchResults.searchReceived(_loc2_.friends,_loc2_.others);
         _SafeStr_4550.refresh("search");
      }
      
      private function onMessengerError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2057 = (param1 as _SafeCls_1832).getParser();
         showAlertView(_loc2_.errorCode,_loc2_.clientMessageId);
      }
      
      private function showAlertView(param1:int, param2:int = 0) : void
      {
         var _loc3_:String = "";
         switch(param1 - 1)
         {
            case 0:
               _loc3_ = "${friendlist.error.friendlistownlimit}";
               break;
            case 1:
               _loc3_ = "${friendlist.error.friendlistlimitofrequester}";
               break;
            case 2:
               _loc3_ = "${friendlist.error.friend_requests_disabled}";
               break;
            case 3:
               _loc3_ = "${friendlist.error.requestnotfound}";
               break;
            case 6:
               _loc3_ = "${friendlist.error.blocked_by_them}";
               break;
            case 7:
               _loc3_ = "${friendlist.error.blocked_by_you}";
               break;
            default:
               _loc3_ = "Received messenger error: msg: " + param2 + ", errorCode: " + param1;
         }
         simpleAlert("${friendlist.alert.title}",_loc3_);
      }
      
      private function onRoomInviteError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2291 = (param1 as _SafeCls_2218).getParser();
         var _loc3_:String = "Received room invite error: errorCode: " + _loc2_.errorCode + ", recipients: " + Util.arrayToString(_loc2_.failedRecipients);
         simpleAlert("${friendlist.alert.title}",_loc3_);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         _categories.onFriendListUpdate(param1);
         _SafeStr_4550.refresh("friendListUpdate");
      }
      
      private function onFollowFriendFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2314 = (param1 as _SafeCls_2229).getParser();
         var _loc3_:String = getFollowFriendErrorText(_loc2_.errorCode);
         _SafeCls_51.log("Received follow friend failed: " + _loc2_.errorCode + ", " + _loc3_);
         simpleAlert("${friendlist.alert.title}",_loc3_);
      }
      
      public function simpleAlert(param1:String, param2:String) : void
      {
         windowManager.simpleAlert(param1,null,param2);
      }
      
      private function getFollowFriendErrorText(param1:int) : String
      {
         if(param1 == 0)
         {
            return "${friendlist.followerror.notfriend}";
         }
         if(param1 == 1)
         {
            return "${friendlist.followerror.offline}";
         }
         if(param1 == 2)
         {
            return "${friendlist.followerror.hotelview}";
         }
         if(param1 == 3)
         {
            return "${friendlist.followerror.prevented}";
         }
         return "Unknown follow friend error " + param1;
      }
      
      public function refreshText(param1:_SafeCls_1828, param2:String, param3:Boolean, param4:String) : void
      {
         var _loc5_:_SafeCls_1728 = param1.getChildByName(param2);
         if(!param3)
         {
            _loc5_.visible = false;
         }
         else
         {
            _loc5_.visible = true;
            _loc5_.caption = param4;
         }
      }
      
      public function refreshButton(param1:_SafeCls_1828, param2:String, param3:Boolean, param4:Function, param5:int) : void
      {
         var _loc6_:_SafeCls_1728 = param1.findChildByName(param2) as _SafeCls_1728;
         if(!param3)
         {
            _loc6_.visible = false;
         }
         else
         {
            prepareButton(_loc6_,param2,param4,param5);
            _loc6_.visible = true;
         }
      }
      
      public function refreshRelationshipRegion(param1:_SafeCls_1828, param2:String, param3:int, param4:Function, param5:int) : void
      {
         var _loc6_:IRegionWindow = IRegionWindow(param1.findChildByName(param2));
         var _loc7_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_loc6_.findChildByTag("bitmap"));
         var _loc8_:String = "relationship_status_none";
         switch(param3 - 1)
         {
            case 0:
               _loc8_ = "relationship_status_heart";
               break;
            case 1:
               _loc8_ = "relationship_status_smile";
               break;
            case 2:
               _loc8_ = "relationship_status_bobba";
         }
         _loc7_.assetUri = _loc8_;
         _loc7_.visible = true;
         _loc6_.id = param5;
         _loc6_.procedure = param4;
         _loc6_.visible = param5 > 0 && getBoolean("relationship.status.enabled");
      }
      
      public function refreshIcon(param1:_SafeCls_1828, param2:String, param3:Boolean, param4:Function, param5:int) : void
      {
         var _loc6_:_SafeCls_1728 = param1.findChildByName(param2);
         if(!param3)
         {
            _loc6_.visible = false;
         }
         else
         {
            _loc6_.id = param5;
            _loc6_.procedure = param4;
            _loc6_.visible = true;
         }
      }
      
      private function prepareButton(param1:_SafeCls_1728, param2:String, param3:Function, param4:int) : void
      {
         var _loc5_:_SafeCls_2133 = null;
         param1.id = param4;
         if(param1 is _SafeCls_2133)
         {
            _loc5_ = param1 as _SafeCls_2133;
         }
         else
         {
            _loc5_ = _SafeCls_1828(param1).findChildByTag("bitmap") as _SafeCls_2133;
         }
         if(_loc5_.bitmap != null)
         {
            return;
         }
         _loc5_.bitmap = getButtonImage(param2);
         _loc5_.width = _loc5_.bitmap.width;
         _loc5_.height = _loc5_.bitmap.height;
         param1.procedure = param3;
      }
      
      public function getButtonImage(param1:String) : BitmapData
      {
         var _loc4_:BitmapData = null;
         var _loc5_:_SafeCls_1742 = assets.getAssetByName(param1 + "_png");
         var _loc3_:BitmapDataAsset = _loc5_ as BitmapDataAsset;
         _SafeCls_51.log("GETTING ASSET: " + param1);
         var _loc2_:BitmapData = _loc3_.content as BitmapData;
         _SafeCls_51.log("GOT ASSET: " + _loc5_ + ", " + _loc2_);
         _loc4_ = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         _loc4_.draw(_loc2_);
         return _loc4_;
      }
      
      public function get lastRoomInvitationTime() : *
      {
         return _lastRoomInvitationTime;
      }
      
      public function resetLastRoomInvitationTime() : void
      {
         _lastRoomInvitationTime = getTimer();
      }
      
      public function get hasfriendsListInitialized() : Boolean
      {
         return _SafeStr_9387;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get categories() : FriendCategories
      {
         return _categories;
      }
      
      public function get friendRequests() : FriendRequests
      {
         return _SafeStr_4724;
      }
      
      public function get searchResults() : AvatarSearchResults
      {
         return _avatarSearchResults;
      }
      
      public function get view() : FriendListView
      {
         return _SafeStr_4550;
      }
      
      public function get tabs() : FriendListTabs
      {
         return _SafeStr_5431;
      }
      
      public function get laf() : _SafeCls_2281
      {
         return _SafeStr_9809;
      }
      
      public function get messenger() : _SafeCls_96
      {
         return _messenger;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_7521;
      }
      
      public function get notifications() : _SafeCls_180
      {
         return _notifications;
      }
      
      public function get tracking() : _SafeCls_72
      {
         return _tracking;
      }
      
      public function get mainWindow() : _SafeCls_1828
      {
         if(_SafeStr_4550 == null)
         {
            return null;
         }
         return _SafeStr_4550.mainWindow;
      }
      
      public function getFriendNames() : Array
      {
         if(_categories == null)
         {
            return [];
         }
         return _categories.getFriendNames();
      }
      
      public function acceptFriendRequest(param1:int) : void
      {
         if(!_SafeStr_5431)
         {
            return;
         }
         var _loc3_:FriendListTab = _SafeStr_5431.findTab(2);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:_SafeCls_1935 = _loc3_.tabView as _SafeCls_1935;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.acceptRequest(param1);
      }
      
      public function acceptAllFriendRequests() : void
      {
         var _loc2_:FriendListTab = _SafeStr_5431.findTab(2);
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:_SafeCls_1935 = _loc2_.tabView as _SafeCls_1935;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.acceptAllRequests();
      }
      
      public function declineFriendRequest(param1:int) : void
      {
         var _loc3_:FriendListTab = _SafeStr_5431.findTab(2);
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:_SafeCls_1935 = _loc3_.tabView as _SafeCls_1935;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.declineRequest(param1);
      }
      
      public function declineAllFriendRequests() : void
      {
         var _loc2_:FriendListTab = _SafeStr_5431.findTab(2);
         if(!_loc2_)
         {
            return;
         }
         var _loc1_:_SafeCls_1935 = _loc2_.tabView as _SafeCls_1935;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.declineAllRequests();
      }
      
      public function setRelationshipStatus(param1:int, param2:int) : void
      {
         send(new _SafeCls_1913(param1,param2));
      }
      
      public function getRelationshipStatus(param1:int) : int
      {
         var _loc2_:Friend = _categories.findFriend(param1);
         if(_loc2_)
         {
            return _loc2_.relationshipStatus;
         }
         return 0;
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         if(!_sessionData || !_SafeStr_4724)
         {
            return;
         }
         var _loc2_:int = 0;
         if(_sessionData.hasVip)
         {
            _loc2_ = _SafeStr_4724.clubLimit;
         }
         else if(_sessionData.hasClub)
         {
            _loc2_ = _SafeStr_4724.clubLimit;
         }
         if(_loc2_ > _SafeStr_4724.limit)
         {
            _SafeStr_4724.limit = _loc2_;
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc6_:_SafeCls_1828 = null;
         var _loc5_:_SafeCls_2133 = null;
         var _loc3_:BitmapData = null;
         if(disposed || _categories == null)
         {
            return;
         }
         var _loc2_:Dictionary = _categories.getAllFriends();
         if(_loc2_ == null)
         {
            return;
         }
         for each(var _loc4_ in _loc2_)
         {
            if(_loc4_ != null && !_loc4_.disposed && _loc4_.figure == param1)
            {
               if(_loc4_.isGroupFriend())
               {
                  _loc4_.face = getSmallGroupBadgeBitmap(_loc4_.figure);
               }
               else
               {
                  _loc4_.face = getAvatarFaceBitmap(_loc4_.figure);
               }
               if(_loc4_.face != null)
               {
                  _loc6_ = _loc4_.view;
                  if(_loc6_ != null)
                  {
                     _loc5_ = _loc6_.getChildByName("face") as _SafeCls_2133;
                     if(_loc5_ != null && !_loc5_.disposed)
                     {
                        _loc3_ = _loc5_.bitmap;
                        if(_loc3_ != null)
                        {
                           _loc3_.fillRect(_loc3_.rect,0);
                           _loc3_.copyPixels(_loc4_.face,_loc4_.face.rect,new Point(0,0),null,null,true);
                        }
                        _loc5_.invalidate();
                     }
                  }
               }
            }
         }
      }
      
      public function get linkPattern() : String
      {
         return "friendlist/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "open":
               openFriendList();
               break;
            case "openchat":
               if(_loc2_.length < 3 || _messenger == null)
               {
                  return;
               }
               _loc3_ = _loc2_[2].split(":");
               if(_loc3_.length < 2)
               {
                  return;
               }
               if(int(_loc3_[0]) == _SafeStr_7521)
               {
                  _loc4_ = int(_loc3_[1]);
               }
               else
               {
                  _loc4_ = int(_loc3_[0]);
               }
               if(_loc4_ && _loc4_ > 0)
               {
                  openFriendList();
                  _messenger.startConversation(_loc4_);
               }
               break;
            default:
               _SafeCls_51.log("FriendList unknown link-type received: " + _loc2_[1]);
         }
      }
      
      public function get avatarManager() : _SafeCls_581
      {
         return _avatarManager;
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
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_96 = "_-Nn"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1726 = "_-E1x"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1754 = "_-6s"
 * @identifier _SafeCls_1760 = "_-f1M"
 * @identifier _SafeCls_1763 = "_-zy"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1794 = "_-Om"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1832 = "_-12h"
 * @identifier _SafeCls_1877 = "_-9v"
 * @identifier _SafeCls_1878 = "_-32i"
 * @identifier _SafeCls_1913 = "_-82g"
 * @identifier _SafeCls_1916 = "_-ez"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_1935 = "_-B1p"
 * @identifier _SafeCls_1947 = "_-z1K"
 * @identifier _SafeCls_1979 = "_-72Y"
 * @identifier _SafeCls_2021 = "_-b1i"
 * @identifier _SafeCls_2032 = "_-02T"
 * @identifier _SafeCls_2047 = "_-71i"
 * @identifier _SafeCls_2057 = "_-Q1x"
 * @identifier _SafeCls_2118 = "_-J2F"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2218 = "_-41p"
 * @identifier _SafeCls_2229 = "_-Mu"
 * @identifier _SafeCls_2237 = "_-829"
 * @identifier _SafeCls_2256 = "_-c1m"
 * @identifier _SafeCls_2278 = "_-22L"
 * @identifier _SafeCls_2281 = "_-6J"
 * @identifier _SafeCls_2290 = "_-P2L"
 * @identifier _SafeCls_2291 = "_-GM"
 * @identifier _SafeCls_2301 = "_-7I"
 * @identifier _SafeCls_2314 = "_-ni"
 * @identifier _SafeCls_2318 = "_-X1l"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4724 = "_-J13"
 * @identifier _SafeStr_5431 = "_-v4"
 * @identifier _SafeStr_5800 = "_-cy"
 * @identifier _SafeStr_7521 = "_-x1q"
 * @identifier _SafeStr_9383 = "_-Og"
 * @identifier _SafeStr_9387 = "_-X1p"
 * @identifier _SafeStr_9809 = "_-P2E"
 */
