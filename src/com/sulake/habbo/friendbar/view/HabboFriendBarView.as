package com.sulake.habbo.friendbar.view
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.friendbar.data.FriendRequest;
   import com.sulake.habbo.friendbar.data._SafeCls_2753;
   import com.sulake.habbo.friendbar.data._SafeCls_1720;
   import com.sulake.habbo.friendbar.events.ActiveConversationsCountEvent;
   import com.sulake.habbo.friendbar.events.FindFriendsNotificationEvent;
   import com.sulake.habbo.friendbar.events.FriendBarResizeEvent;
   import com.sulake.habbo.friendbar.events.FriendRequestUpdateEvent;
   import com.sulake.habbo.friendbar.events.NewMessageEvent;
   import com.sulake.habbo.friendbar.events.NotificationEvent;
   import com.sulake.habbo.friendbar.view.tabs.FriendEntityTab;
   import com.sulake.habbo.friendbar.view.tabs.FriendRequestTab;
   import com.sulake.habbo.friendbar.view.tabs.FriendRequestsTab;
   import com.sulake.habbo.friendbar.view.tabs.ITab;
   import com.sulake.habbo.friendbar.view.tabs.NewFriendEntityTab;
   import com.sulake.habbo.friendbar.view.tabs.NewFriendRequestTab;
   import com.sulake.habbo.friendbar.view.tabs.Tab;
   import com.sulake.habbo.friendbar.view.tabs._SafeCls_3052;
   import com.sulake.habbo.friendbar.view.tabs._SafeCls_3739;
   import com.sulake.habbo.friendbar.view.tabs.tokens.Token;
   import com.sulake.habbo.friendbar.view.utils.FriendListIcon;
   import com.sulake.habbo.friendbar.view.utils.MessengerIcon;
   import com.sulake.habbo.friendbar.view.utils.TextCropper;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.game._SafeCls_60;
   import com.sulake.habbo.session.events.SessionDataPreferencesEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import com.sulake.iid.IIDHabboFriendBarData;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboGameManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class HabboFriendBarView extends AbstractView implements _SafeCls_1757, _SafeCls_67, ILinkEventTracker
   {
      
      private static const TAB_WIDTH:int = 127;
      
      private static const _SafeStr_10667:int = 1;
      
      private static const USE_TOGGLE_WINDOW:Boolean = false;
      
      private static const _SafeStr_10838:int = 3;
      
      private static const MAIN_WINDOW_RESOURCE:String = "new_bar_xml";
      
      private static const TOGGLE_WINDOW_RESOURCE:String = "toggle_xml";
      
      private static const BORDER:String = "border";
      
      private static const LIST:String = "list";
      
      private static const HEADER:String = "header";
      
      private static const CANVAS:String = "canvas";
      
      private static const PIECES:String = "pieces";
      
      private static const TOOLS:String = "friendtools";
      
      private static const _SafeStr_10941:String = "collapse_left";
      
      private static const BUTTON_COLLAPSE_RIGHT:String = "collapse_right";
      
      private static const _SafeStr_10659:String = "button_left";
      
      private static const _SafeStr_11419:String = "button_right";
      
      private static const BUTTON_LEFT_PAGE:String = "button_left_page";
      
      private static const BUTTON_RIGHT_PAGE:String = "button_right_page";
      
      private static const _SafeStr_10889:String = "button_left_end";
      
      private static const _SafeStr_10733:String = "button_right_end";
      
      private static const _SafeStr_10556:String = "button_close";
      
      private static const _SafeStr_11710:String = "button_open";
      
      private static const LINK_FRIEND_LIST:String = "link_friendlist";
      
      private static const ICON_FIND_FRIENDS:String = "icon_find_friends";
      
      private static const ICON_ALL_FRIENDS:String = "icon_all_friends";
      
      private static const COLLAPSED_MARGIN:int = 150;
      
      private static const NEW_BAR_BOTTOM_OFFSET:int = 1;
      
      private static const NEW_BAR_RIGHT_MARGIN:int = 16;
      
      private static const COLLAPSE_ANIMATION_DURATION_MS:int = 140;
      
      private static const COLLAPSE_ANIMATION_FPS:int = 60;
      
      private var _friendBarData:_SafeCls_1720;
      
      private var _gameManager:_SafeCls_60;
      
      private var _friendList:_SafeCls_66;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_4564:_SafeCls_1828;
      
      private var _SafeStr_5057:_SafeCls_1828;
      
      private var _SafeStr_4975:_SafeCls_1828;
      
      private var _SafeStr_4623:Vector.<ITab>;
      
      private var _SafeStr_5098:ITab;
      
      private var _SafeStr_5641:int = -1;
      
      private var _SafeStr_4957:int = 0;
      
      private var _SafeStr_7197:TextCropper;
      
      private var _SafeStr_6465:FriendListIcon;
      
      private var _SafeStr_7022:MessengerIcon;
      
      private var _SafeStr_5017:_SafeCls_1828;
      
      private var _SafeStr_10264:_SafeCls_3739;
      
      private var _SafeStr_8744:Boolean = true;
      
      private var _SafeStr_5272:Timer;
      
      private var _SafeStr_5022:Boolean = false;
      
      private var _SafeStr_7319:IRegionWindow;
      
      private var _SafeStr_7267:IRegionWindow;
      
      private var _startingInit:Boolean = false;
      
      private var _SafeStr_4854:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_4902:Timer;
      
      private var _SafeStr_4949:Timer;
      
      private var _SafeStr_7053:int = 0;
      
      private var _SafeStr_8763:Number = 0;
      
      private var _SafeStr_8742:int = 0;
      
      private var _collapseAnimationStartWidth:Number = 0;
      
      private var _collapseAnimationTargetWidth:int = 0;
      
      private var _collapseAnimationStartReservedWidth:Number = 0;
      
      private var _collapseAnimationTargetReservedWidth:int = 0;
      
      private var _currentFriendBarWidth:int = 0;
      
      private var _notifyMessengerOnStartup:Boolean = false;
      
      public function HabboFriendBarView(param1:_SafeCls_54, param2:uint, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
         _SafeStr_7197 = new TextCropper();
         _SafeStr_4623 = new Vector.<ITab>();
         _SafeStr_4623 = new Vector.<ITab>();
      }
      
      public function setMessengerIconNotify(param1:Boolean) : void
      {
         if(_SafeStr_7022)
         {
            _SafeStr_7022.notify(param1);
         }
         if(_SafeStr_5017)
         {
            notifyMessenger(param1);
         }
      }
      
      public function get friendBarWidth() : int
      {
         return _SafeStr_4564 == null ? 0 : _currentFriendBarWidth;
      }
      
      public function setFriendListIconNotify(param1:Boolean) : void
      {
         if(_SafeStr_6465)
         {
            _SafeStr_6465.notify(param1);
         }
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_66):void
         {
            _friendList = param1;
         }),new ComponentDependency(new IIDHabboFriendBarData(),function(param1:_SafeCls_1720):void
         {
            _friendBarData = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         }),new ComponentDependency(new IIDHabboGameManager(),function(param1:_SafeCls_60):void
         {
            _gameManager = param1;
         })]);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4902 != null)
            {
               _SafeStr_4902.removeEventListener("timer",onTimerEvent);
               _SafeStr_4902.stop();
               _SafeStr_4902 = null;
            }
            if(_SafeStr_4949 != null)
            {
               _SafeStr_4949.removeEventListener("timer",onCollapseAnimationTimer);
               _SafeStr_4949.stop();
               _SafeStr_4949 = null;
            }
            if(_SafeStr_5272)
            {
               _SafeStr_5272.removeEventListener("timerComplete",onRemoveDimmer);
               _SafeStr_5272 = null;
            }
            if(_SafeStr_7022)
            {
               _SafeStr_7022.dispose();
               _SafeStr_7022 = null;
            }
            if(_SafeStr_6465)
            {
               _SafeStr_6465.dispose();
               _SafeStr_6465 = null;
            }
            if(_SafeStr_4975)
            {
               _SafeStr_4975.dispose();
               _SafeStr_4975 = null;
            }
            if(_SafeStr_4564)
            {
               _SafeStr_4564.dispose();
               _SafeStr_4564 = null;
            }
            if(_SafeStr_5057)
            {
               _SafeStr_5057.dispose();
               _SafeStr_5057 = null;
            }
            while(_SafeStr_4623.length > 0)
            {
               ITab(_SafeStr_4623.pop()).dispose();
            }
            while(_SafeStr_4623.length > 0)
            {
               ITab(_SafeStr_4623.pop()).dispose();
            }
            if(_friendBarData != null && !_friendBarData.disposed && _friendBarData.events != null)
            {
               _friendBarData.events.removeEventListener("FBE_UPDATED",onRefreshView);
               _friendBarData.events.removeEventListener("FIND_FRIENDS_RESULT",onFindFriendsNotification);
               _friendBarData.events.removeEventListener("FBE_REQUESTS",onFriendRequestUpdate);
               _friendBarData.events.removeEventListener("FBE_MESSAGE",onNewInstantMessage);
               _friendBarData.events.removeEventListener("FBE_NOTIFICATION_EVENT",onFriendNotification);
               _friendBarData.events.removeEventListener("AMC_EVENT",onRefreshMessengerConversations);
            }
            if(_sessionDataManager)
            {
               _sessionDataManager.events.removeEventListener("APUE_UPDATED",onSessionDataPreferences);
            }
            if(_windowManager != null && !_windowManager.disposed)
            {
               _windowManager.getWindowContext(1).getDesktopWindow().removeEventListener("WE_RESIZED",onDesktopResized);
            }
            _SafeStr_7197.dispose();
            _SafeStr_7197 = null;
            super.dispose();
         }
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
         _friendBarData.events.addEventListener("FBE_UPDATED",onRefreshView);
         _friendBarData.events.addEventListener("FIND_FRIENDS_RESULT",onFindFriendsNotification);
         _friendBarData.events.addEventListener("FBE_REQUESTS",onFriendRequestUpdate);
         _friendBarData.events.addEventListener("FBE_MESSAGE",onNewInstantMessage);
         _friendBarData.events.addEventListener("FBE_NOTIFICATION_EVENT",onFriendNotification);
         _friendBarData.events.addEventListener("AMC_EVENT",onRefreshMessengerConversations);
         _sessionDataManager.events.addEventListener("APUE_UPDATED",onSessionDataPreferences);
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_SafeStr_4564)
         {
            _SafeStr_4564.visible = param1;
            _SafeStr_4564.activate();
         }
         if(_SafeStr_4975)
         {
            _SafeStr_4975.visible = !param1;
            if(_SafeStr_4564)
            {
               _SafeStr_4975.x = _SafeStr_4564.x;
               _SafeStr_4975.y = _SafeStr_4564.y;
               _SafeStr_4975.activate();
            }
         }
      }
      
      private function addDimmerToFriendBar() : void
      {
         var _loc1_:_SafeCls_1728 = _windowManager.createWindow("bar_dimmer","",30,1,0x80 | 0x0800 | 1,new Rectangle(0,0,_SafeStr_4564.width,_SafeStr_4564.height),null,0);
         _loc1_.color = 0;
         _loc1_.blend = 0.3;
         _SafeStr_4564.addChild(_loc1_);
         _SafeStr_4564.invalidate();
         if(_SafeStr_5272 == null)
         {
            _SafeStr_5272 = new Timer(RoomEnterEffect.totalRunningTime,1);
            _SafeStr_5272.addEventListener("timerComplete",onRemoveDimmer);
            _SafeStr_5272.start();
         }
      }
      
      private function onRemoveDimmer(param1:TimerEvent) : void
      {
         _SafeStr_5272.removeEventListener("timerComplete",onRemoveDimmer);
         _SafeStr_5272 = null;
         var _loc2_:_SafeCls_1728 = _SafeStr_4564.findChildByName("bar_dimmer");
         if(_loc2_ != null)
         {
            _SafeStr_4564.removeChild(_loc2_);
            _windowManager.destroy(_loc2_);
         }
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_4564 && _SafeStr_4564.visible;
      }
      
      public function populate() : void
      {
         var _loc6_:int = 0;
         var _loc15_:_SafeCls_2753 = null;
         var _loc9_:Tab = null;
         var _loc7_:int = 0;
         var _loc11_:Tab = null;
         if(_SafeStr_4564 == null)
         {
            return;
         }
         var _loc14_:int = _SafeStr_5641;
         deSelect(false);
         var _loc10_:IItemListWindow = _SafeStr_4564.findChildByName("list") as IItemListWindow;
         if(_loc10_ == null)
         {
            return;
         }
         _loc10_.autoArrangeItems = false;
         var _loc4_:int;
         _loc6_ = _loc4_ = _loc10_.numListItems;
         while(_loc6_ > 0)
         {
            _loc10_.removeListItemAt(_loc6_ - 1);
            _loc6_--;
         }
         while(_SafeStr_4623.length > 0)
         {
            _SafeStr_4623.pop().recycle();
         }
         updateFriendRequestCounter(_friendBarData.numFriendRequests);
         var _loc3_:int = _friendBarData.numFriends;
         var _loc1_:int = maxNumOfTabsVisible;
         var _loc12_:int = _loc3_ + (_SafeStr_8744 ? 1 : 0) + 0;
         var _loc13_:int = Math.min(_loc1_,_loc12_);
         if(_SafeStr_4957 + _loc13_ > _loc12_)
         {
            _SafeStr_4957 = Math.max(0,_SafeStr_4957 - (_SafeStr_4957 + _loc13_ - _loc12_));
         }
         var _loc8_:int = _SafeStr_4957;
         _loc6_ = _loc8_;
         while(_loc6_ < _loc3_ + _loc8_)
         {
            if(_loc6_ >= _loc3_)
            {
               break;
            }
            if(_SafeStr_4623.length >= _loc1_)
            {
               break;
            }
            _loc15_ = _friendBarData.getFriendAt(_loc6_);
            if(_loc15_.id > 0)
            {
               _loc9_ = NewFriendEntityTab.allocate(_loc15_);
               _SafeStr_4623.push(_loc9_);
               _loc10_.addListItem(_loc9_.window);
            }
            _loc6_++;
         }
         if(_SafeStr_8744)
         {
            _loc7_ = getNumberOfFindFriendsTabs(_loc1_,_loc12_,_loc3_,0);
            _loc12_ = _loc3_ + _loc7_ + 0;
            while(_loc7_-- > 0)
            {
               _loc11_ = _SafeCls_3052.allocate();
               _loc10_.addListItem(_loc11_.window);
               _SafeStr_4623.push(_loc11_);
            }
         }
         _loc10_.autoArrangeItems = true;
         if(_loc14_ > -1)
         {
            selectFriendEntity(_loc14_);
         }
         setCollapseButtonVisibility();
         toggleArrowButtons(_SafeStr_4623.length < _loc12_ && _loc12_ > 0,_SafeStr_4957 != 0,_SafeStr_4957 + _SafeStr_4623.length < _loc12_);
         if(!_startingInit)
         {
            _startingInit = true;
            resizeAndPopulate(false);
            resizeAndPopulate(true);
         }
      }
      
      private function getNumberOfFindFriendsTabs(param1:int, param2:int, param3:int, param4:int) : int
      {
         if(_SafeStr_4623.length >= param1)
         {
            return 0;
         }
         if(_SafeStr_4623.length >= param1)
         {
            return 0;
         }
         var _loc5_:int = 1;
         if(_SafeStr_4623.length + _loc5_ < 3)
         {
            _loc5_ = Math.min(param1 - _SafeStr_4623.length,3 - _SafeStr_4623.length);
         }
         return _loc5_;
      }
      
      private function getFriendEntityTabByID(param1:int) : FriendEntityTab
      {
         var _loc2_:FriendEntityTab = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(_SafeStr_4623.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = _SafeStr_4623[_loc4_] as FriendEntityTab;
            if(_loc2_)
            {
               if(_loc2_.friend.id == param1)
               {
                  return _loc2_;
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      private function isUserInterfaceReady() : Boolean
      {
         return _SafeStr_4564 && !_SafeStr_4564.disposed;
      }
      
      private function buildUserInterface() : void
      {
         Tab.DATA = _friendBarData;
         Tab.GAMES = _gameManager;
         Tab.FRIENDS = _friendList;
         Tab.VIEW = this;
         Tab.ASSETS = assets;
         Tab.WINDOWING = _windowManager;
         Tab._SafeStr_4996 = _localizationManager;
         Tab.CROPPER = _SafeStr_7197;
         Tab.TRACKING = _tracking;
         Tab.AVATAR_RENDER_MANAGER = _avatarManager;
         Token.WINDOWING = _windowManager;
         Token.ASSETS = assets;
         Token.GAMES = _gameManager;
         var _loc4_:_SafeCls_1742 = assets.getAssetByName("new_bar_xml");
         _SafeStr_4564 = _windowManager.buildFromXML(_loc4_.content as XML,1) as _SafeCls_1828;
         _SafeStr_4564.y = _SafeStr_4564.parent.height - (_SafeStr_4564.height + 1);
         _SafeStr_4564.setParamFlag(1024,true);
         _SafeStr_4564.procedure = barWindowEventProc;
         if(RoomEnterEffect.isRunning())
         {
            addDimmerToFriendBar();
         }
         var _loc2_:_SafeCls_1828 = _SafeStr_4564.findChildByName("friendtools") as _SafeCls_1828;
         _SafeStr_4854 = _loc2_.getChildByName("line") as IStaticBitmapWrapperWindow;
         _SafeStr_5017 = _SafeCls_1828(_loc2_.findChildByName("icon_messenger"));
         if(_SafeStr_5017)
         {
            _SafeStr_5017.addEventListener("WME_CLICK",onOpenMessenger);
            _SafeStr_5017.visible = false;
         }
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_loc2_.findChildByName("icon_all_friends"));
         if(_loc3_)
         {
            _loc3_.addEventListener("WME_CLICK",onOpenFriendsList);
         }
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(_loc2_.findChildByName("icon_find_friends"));
         if(_loc1_)
         {
            _loc1_.addEventListener("WME_CLICK",onOpenSearchFriends);
         }
         _SafeStr_7267 = _SafeStr_4564.findChildByName("collapse_left") as IRegionWindow;
         if(_SafeStr_7267)
         {
            _SafeStr_7267.addEventListener("WME_CLICK",onCollapseFriendList);
         }
         _SafeStr_7319 = _SafeStr_4564.findChildByName("collapse_right") as IRegionWindow;
         if(_SafeStr_7319)
         {
            _SafeStr_7319.addEventListener("WME_CLICK",onCollapseFriendList);
         }
         _windowManager.getWindowContext(1).getDesktopWindow().addEventListener("WE_RESIZED",onDesktopResized);
         populate();
         if(_SafeStr_4949 == null)
         {
            _SafeStr_4949 = new Timer(1000 / 60);
            _SafeStr_4949.addEventListener("timer",onCollapseAnimationTimer);
         }
         if(_notifyMessengerOnStartup)
         {
            notifyMessenger(true);
         }
      }
      
      public function getAvatarFaceBitmap(param1:String) : BitmapData
      {
         var _loc2_:BitmapData = null;
         var _loc3_:_SafeCls_1793 = null;
         if(_avatarManager)
         {
            _loc3_ = _avatarManager.createAvatarImage(param1,"h",null,this);
            if(_loc3_)
            {
               _loc2_ = HabboFaceFocuser.focusUserFace(_loc3_,"head",2,1);
               _loc3_.dispose();
            }
         }
         return _loc2_;
      }
      
      public function getGroupIconBitmap(param1:String) : BitmapData
      {
         return _sessionDataManager.getGroupBadgeImage(param1);
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc11_:_SafeCls_2753 = null;
         var _loc3_:int = 0;
         var _loc10_:BitmapData = null;
         var _loc13_:_SafeCls_1828 = null;
         var _loc6_:IItemListWindow = null;
         var _loc12_:_SafeCls_1828 = null;
         var _loc4_:_SafeCls_2133 = null;
         var _loc8_:IItemListWindow = _SafeStr_4564.findChildByName("list") as IItemListWindow;
         var _loc9_:int = _friendBarData.numFriends;
         _loc3_ = 0;
         while(_loc3_ < _loc9_)
         {
            _loc11_ = _friendBarData.getFriendAt(_loc3_);
            if(_loc11_.figure == param1)
            {
               _loc10_ = null;
               if(_loc11_.id > 0)
               {
                  _loc10_ = getAvatarFaceBitmap(_loc11_.figure);
               }
               else
               {
                  _loc10_ = getGroupIconBitmap(_loc11_.figure);
               }
               if(_loc10_)
               {
                  _loc13_ = _loc8_.getListItemByID(_loc11_.id) as _SafeCls_1828;
                  if(_loc13_)
                  {
                     _loc6_ = _loc13_.getChildByName("pieces") as IItemListWindow;
                     if(_loc6_)
                     {
                        _loc12_ = _SafeCls_1828(_loc6_.getListItemByName("header"));
                        if(_loc12_)
                        {
                           _loc4_ = _loc12_.findChildByName("canvas") as _SafeCls_2133;
                           _loc4_.bitmap = _loc10_;
                           _loc4_.width = _loc10_.width;
                           _loc4_.height = _loc10_.height;
                        }
                     }
                  }
               }
               return;
            }
            _loc3_++;
         }
         var _loc5_:Array = _friendBarData.getFriendRequestList();
         for each(var _loc2_ in _loc5_)
         {
            if(_loc2_.figure == param1)
            {
               for each(var _loc7_ in _SafeStr_4623)
               {
                  if(_loc7_ is FriendRequestTab)
                  {
                     FriendRequestTab(_loc7_).avatarImageReady(_loc2_,getAvatarFaceBitmap(param1));
                     return;
                  }
                  if(_loc7_ is NewFriendRequestTab)
                  {
                     NewFriendRequestTab(_loc7_).avatarImageReady(_loc2_,getAvatarFaceBitmap(param1));
                     return;
                  }
                  if(_loc7_ is FriendRequestsTab)
                  {
                     FriendRequestsTab(_loc7_).avatarImageReady(_loc2_,getAvatarFaceBitmap(param1));
                     return;
                  }
               }
            }
         }
      }
      
      private function isFriendSelected(param1:_SafeCls_2753) : Boolean
      {
         return _SafeStr_5641 == param1.id;
      }
      
      public function selectTab(param1:ITab, param2:Boolean) : void
      {
         if(!param1.selected)
         {
            if(_SafeStr_5098)
            {
               deSelect(true);
            }
            param1.select(param2);
            _SafeStr_5098 = param1;
            if(param1 is FriendEntityTab)
            {
               _SafeStr_5641 = FriendEntityTab(param1).friend.id;
            }
            if(param1 is NewFriendEntityTab)
            {
               _SafeStr_5641 = NewFriendEntityTab(param1).friend.id;
            }
         }
      }
      
      public function selectFriendEntity(param1:int) : void
      {
         if(_SafeStr_5641 == param1)
         {
            return;
         }
         var _loc2_:FriendEntityTab = getFriendEntityTabByID(param1);
         if(_loc2_)
         {
            selectTab(_loc2_,false);
            _SafeStr_5641 = param1;
         }
      }
      
      public function deSelect(param1:Boolean) : void
      {
         if(_SafeStr_5098)
         {
            _SafeStr_5098.deselect(param1);
            _SafeStr_5098 = null;
            _SafeStr_5641 = -1;
         }
      }
      
      public function getIconLocation(param1:String) : _SafeCls_1828
      {
         var _loc2_:* = null;
         return _SafeCls_1828(_SafeStr_4564.findChildByName(param1));
      }
      
      private function onRefreshView(param1:Event) : void
      {
         if(!isUserInterfaceReady())
         {
            buildUserInterface();
         }
         else
         {
            resizeAndPopulate(true);
         }
      }
      
      private function onFindFriendsNotification(param1:FindFriendsNotificationEvent) : void
      {
         var event:FindFriendsNotificationEvent = param1;
         var title:String = event.success ? "${friendbar.find.success.title}" : "${friendbar.find.error.title}";
         var text:String = event.success ? "${friendbar.find.success.text}" : "${friendbar.find.error.text}";
         _windowManager.notify(title,text,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
         {
            param1.dispose();
         },16);
      }
      
      private function onFriendRequestUpdate(param1:FriendRequestUpdateEvent) : void
      {
         if(_SafeStr_6465)
         {
            _SafeStr_6465.notify(_friendBarData.numFriendRequests > 0);
         }
         if(_SafeStr_4564)
         {
            updateFriendRequestCounter(_friendBarData.numFriendRequests);
            resizeAndPopulate(true);
         }
         else
         {
            buildUserInterface();
         }
      }
      
      protected function onTimerEvent(param1:TimerEvent) : void
      {
         _SafeStr_5017.visible = true;
         var _loc2_:_SafeCls_1728 = _SafeStr_5017.getChildByName("icon_1") as _SafeCls_1728;
         var _loc3_:_SafeCls_1728 = _SafeStr_5017.getChildByName("icon_2") as _SafeCls_1728;
         if(_loc2_ && _loc3_)
         {
            if(_loc2_.visible)
            {
               _loc2_.visible = false;
               _loc3_.visible = true;
            }
            else if(_loc3_.visible)
            {
               _loc3_.visible = false;
               _loc2_.visible = true;
            }
         }
      }
      
      private function notifyMessenger(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1728 = _SafeStr_5017.getChildByName("icon") as _SafeCls_1728;
         var _loc3_:_SafeCls_1728 = _SafeStr_5017.getChildByName("icon_1") as _SafeCls_1728;
         if(param1)
         {
            if(!_SafeStr_4902)
            {
               _loc2_.visible = false;
               _loc3_.visible = true;
               _SafeStr_4902 = new Timer(500,0);
               _SafeStr_4902.addEventListener("timer",onTimerEvent);
               _SafeStr_4902.start();
            }
         }
         else
         {
            if(_SafeStr_4902 != null)
            {
               _SafeStr_4902.removeEventListener("timer",onTimerEvent);
               _SafeStr_4902.stop();
               _SafeStr_4902 = null;
            }
            _loc2_.visible = true;
            _loc3_.visible = false;
            (_SafeStr_5017.getChildByName("icon_2") as _SafeCls_1728).visible = false;
         }
      }
      
      private function onNewInstantMessage(param1:NewMessageEvent) : void
      {
         if(param1.notify)
         {
            _notifyMessengerOnStartup = true;
         }
         if(_SafeStr_5017)
         {
            if(param1.notify)
            {
               notifyMessenger(true);
            }
            else
            {
               _SafeStr_5017.visible = true;
               notifyMessenger(false);
            }
         }
         if(_SafeStr_10264)
         {
            if(param1.notify)
            {
               _SafeStr_10264.window.visible = true;
            }
         }
      }
      
      private function onFriendNotification(param1:NotificationEvent) : void
      {
         var _loc2_:FriendEntityTab = getFriendEntityTabByID(param1.friendId);
         if(!_loc2_)
         {
            return;
         }
         _loc2_.addNotificationToken(param1.notification);
      }
      
      private function onRefreshMessengerConversations(param1:ActiveConversationsCountEvent) : void
      {
         if(_SafeStr_5017 != null)
         {
            _SafeStr_5017.visible = param1.activeConversationsCount != 0;
            notifyMessenger(param1.hasUnread);
         }
      }
      
      private function onSessionDataPreferences(param1:SessionDataPreferencesEvent) : void
      {
         setCollapsedState(!(param1.uiFlags & 1),false,false);
      }
      
      private function barWindowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(param1.type == "WME_DOWN")
         {
            _loc4_ = _SafeStr_4957;
            _loc3_ = _friendBarData.numFriends + (_SafeStr_8744 ? 1 : 0) + (_friendBarData.numFriendRequests > 0 ? 1 : 0);
            switch(param2.name)
            {
               case "button_left":
                  _loc4_ = Math.max(0,_SafeStr_4957 - 1);
                  break;
               case "button_left_page":
                  _loc4_ = Math.max(0,_SafeStr_4957 - maxNumOfTabsVisible);
                  break;
               case "button_left_end":
                  _loc4_ = 0;
                  break;
               case "button_right":
                  _loc4_ = Math.max(0,Math.min(_loc3_ - maxNumOfTabsVisible,_SafeStr_4957 + 1));
                  break;
               case "button_right_page":
                  _loc4_ = Math.max(0,Math.min(_loc3_ - maxNumOfTabsVisible,_SafeStr_4957 + maxNumOfTabsVisible));
                  break;
               case "button_right_end":
                  _loc4_ = Math.max(0,_loc3_ - maxNumOfTabsVisible);
                  break;
               case "button_close":
                  visible = false;
                  break;
               case "border":
                  deSelect(true);
                  break;
               case "link_friendlist":
                  _friendBarData.toggleFriendList();
            }
            if(_loc4_ != _SafeStr_4957)
            {
               deSelect(true);
               _SafeStr_4957 = _loc4_;
               resizeAndPopulate(true);
            }
         }
         if(param1.type == "WE_DEACTIVATED")
         {
            deSelect(true);
         }
      }
      
      private function setCollapseButtonVisibility() : void
      {
         if(_SafeStr_7267)
         {
            _SafeStr_7267.visible = _SafeStr_5022;
         }
         if(_SafeStr_7319)
         {
            _SafeStr_7319.visible = !_SafeStr_5022;
         }
      }
      
      private function getReservedFriendBarWidth() : int
      {
         if(_SafeStr_4564 == null)
         {
            return 0;
         }
         return _SafeStr_5022 ? 150 : int(_SafeStr_4564.width);
      }
      
      private function dispatchFriendBarResize() : void
      {
         var _loc1_:FriendBarResizeEvent = new FriendBarResizeEvent();
         events.dispatchEvent(_loc1_);
      }
      
      private function applyCollapseAnimationFrame(param1:int, param2:int, param3:int) : void
      {
         if(_SafeStr_4564 == null)
         {
            return;
         }
         _SafeStr_4564.x = param1;
         _SafeStr_4564.width = param2;
         _currentFriendBarWidth = param3;
         _SafeStr_4564.invalidate();
         dispatchFriendBarResize();
      }
      
      private function startCollapseAnimation(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         if(_SafeStr_4949 == null)
         {
            applyCollapseAnimationFrame(param2,param4,param6);
            return;
         }
         _SafeStr_4949.reset();
         _SafeStr_7053 = 0;
         _SafeStr_8763 = param1;
         _SafeStr_8742 = param2;
         _collapseAnimationStartWidth = param3;
         _collapseAnimationTargetWidth = param4;
         _collapseAnimationStartReservedWidth = param5;
         _collapseAnimationTargetReservedWidth = param6;
         applyCollapseAnimationFrame(param1,param3,param5);
         _SafeStr_4949.start();
      }
      
      private function onCollapseAnimationTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_4564 == null || _SafeStr_4949 == null)
         {
            return;
         }
         _SafeStr_7053 += int(_SafeStr_4949.delay);
         var _loc3_:Number = Math.min(1,_SafeStr_7053 / 140);
         var _loc2_:Number = 1 - Math.pow(1 - _loc3_,3);
         var _loc5_:int = Math.round(_SafeStr_8763 + (_SafeStr_8742 - _SafeStr_8763) * _loc2_);
         var _loc4_:int = Math.round(_collapseAnimationStartWidth + (_collapseAnimationTargetWidth - _collapseAnimationStartWidth) * _loc2_);
         var _loc6_:int = Math.round(_collapseAnimationStartReservedWidth + (_collapseAnimationTargetReservedWidth - _collapseAnimationStartReservedWidth) * _loc2_);
         applyCollapseAnimationFrame(_loc5_,_loc4_,_loc6_);
         if(_loc3_ >= 1)
         {
            _SafeStr_4949.stop();
            applyCollapseAnimationFrame(_SafeStr_8742,_collapseAnimationTargetWidth,_collapseAnimationTargetReservedWidth);
         }
      }
      
      private function onCollapseFriendList(param1:WindowMouseEvent) : void
      {
         toggleCollapsedState();
      }
      
      private function toggleCollapsedState() : void
      {
         setCollapsedState(!_SafeStr_5022,true,true);
      }
      
      private function setCollapsedState(param1:Boolean, param2:Boolean, param3:Boolean) : void
      {
         if(_SafeStr_5022 == param1)
         {
            return;
         }
         var _loc8_:int = int(_SafeStr_4564 != null ? _SafeStr_4564.x : 0);
         var _loc5_:int = int(_SafeStr_4564 != null ? _SafeStr_4564.width : 0);
         var _loc6_:int = _currentFriendBarWidth;
         _SafeStr_5022 = param1;
         if(param2)
         {
            _sessionDataManager.setFriendBarState(!_SafeStr_5022);
         }
         if(_SafeStr_4949 != null)
         {
            _SafeStr_4949.stop();
         }
         deSelect(true);
         resizeAndPopulate(true);
         setCollapseButtonVisibility();
         if(!_SafeStr_5022)
         {
            resizeAndPopulate(true);
         }
         var _loc7_:int = int(_SafeStr_4564 != null ? _SafeStr_4564.x : 0);
         var _loc9_:int = int(_SafeStr_4564 != null ? _SafeStr_4564.width : 0);
         var _loc4_:int = getReservedFriendBarWidth();
         if(param3)
         {
            startCollapseAnimation(_loc8_,_loc7_,_loc5_,_loc9_,_loc6_,_loc4_);
         }
         else
         {
            applyCollapseAnimationFrame(_loc7_,_loc9_,_loc4_);
         }
      }
      
      private function onOpenMessenger(param1:WindowMouseEvent) : void
      {
         _friendBarData.toggleMessenger();
         notifyMessenger(false);
      }
      
      private function onOpenFriendsList(param1:WindowMouseEvent) : void
      {
         _friendBarData.toggleFriendList();
      }
      
      private function onOpenSearchFriends(param1:WindowMouseEvent) : void
      {
         _friendBarData.openUserTextSearch();
      }
      
      public function removeMessengerNotifications() : void
      {
         for each(var _loc1_ in _SafeStr_4623)
         {
            if(_loc1_ is FriendEntityTab)
            {
               FriendEntityTab(_loc1_).removeNotificationToken(-1,true);
            }
         }
      }
      
      public function updateFriendRequestCounter(param1:int) : void
      {
         var _loc2_:IRegionWindow = null;
         if(!_SafeStr_5057)
         {
            _SafeStr_5057 = _windowManager.createUnseenItemCounter();
         }
         if(_SafeStr_5057)
         {
            _loc2_ = _SafeStr_4564.findChildByName("icon_all_friends") as IRegionWindow;
            if(_loc2_)
            {
               _loc2_.addChild(_SafeStr_5057);
               _SafeStr_5057.x = _loc2_.width - _SafeStr_5057.width - 5;
               _SafeStr_5057.y = 0;
               if(param1 > 0)
               {
                  _SafeStr_5057.visible = true;
                  _SafeStr_5057.findChildByName("count").caption = param1.toString();
               }
               else
               {
                  _SafeStr_5057.visible = false;
               }
            }
         }
      }
      
      private function toggleWindowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_SafeStr_4975.visible)
         {
            if(param1.type == "WME_DOWN")
            {
               var _loc3_:String = param2.name;
               if("button_open" === _loc3_)
               {
                  visible = true;
               }
            }
         }
      }
      
      private function toggleArrowButtons(param1:Boolean, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:IRegionWindow = _SafeStr_4564.findChildByName("button_left_page") as IRegionWindow;
         var _loc5_:IRegionWindow = _SafeStr_4564.findChildByName("button_right_page") as IRegionWindow;
         if(_loc4_ != null)
         {
            _loc4_.visible = param1;
            if(param2)
            {
               _loc4_.enable();
               _loc4_.blend = 1;
            }
            else
            {
               _loc4_.disable();
               _loc4_.blend = 0.2;
            }
         }
         if(_loc5_ != null)
         {
            _loc5_.visible = param1;
            if(param3)
            {
               _loc5_.enable();
               _loc5_.blend = 1;
            }
            else
            {
               _loc5_.disable();
               _loc5_.blend = 0.2;
            }
         }
         arrangeWindows();
      }
      
      private function resizeAndPopulate(param1:Boolean = false) : void
      {
         var _loc2_:Rectangle = null;
         var _loc3_:int = 0;
         if(!disposed)
         {
            if(_SafeStr_4564)
            {
               _loc2_ = _toolbar.getRect();
               _SafeStr_4564.width = _SafeStr_4564.parent.width - _loc2_.right;
               _SafeStr_4854.visible = !_SafeStr_5022;
               if(!param1)
               {
                  _loc3_ = maxNumOfTabsVisible;
                  if(_loc3_ < _SafeStr_4623.length)
                  {
                     param1 = true;
                  }
                  else if(_loc3_ > _SafeStr_4623.length)
                  {
                     if(_SafeStr_4623.length < 3)
                     {
                        param1 = true;
                     }
                     else if(_SafeStr_4623.length < _friendBarData.numFriends + (_SafeStr_8744 ? 1 : 0))
                     {
                        param1 = true;
                     }
                     else if(numFriendEntityTabsVisible < _friendBarData.numFriends)
                     {
                        param1 = true;
                     }
                  }
               }
               if(param1)
               {
                  populate();
                  arrangeWindows();
               }
               if(_SafeStr_5022)
               {
                  _SafeStr_4564.x = _SafeStr_4564.desktop.width - 150;
               }
               else
               {
                  _SafeStr_4564.x = _SafeStr_4564.desktop.width - _SafeStr_4564.width;
                  _SafeStr_4854.x = 1;
               }
               _currentFriendBarWidth = getReservedFriendBarWidth();
            }
         }
      }
      
      private function arrangeWindows() : void
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_4564.iterator)
         {
            if(_loc2_.visible)
            {
               _loc2_.x = _loc1_;
               _loc1_ += _loc2_.width;
            }
         }
         _SafeStr_4564.width = _loc1_;
      }
      
      private function get numFriendEntityTabsVisible() : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(_SafeStr_4623.length);
         while(_loc3_-- > 0)
         {
            if(_SafeStr_4623[_loc3_] is FriendEntityTab)
            {
               _loc2_++;
            }
         }
         var _loc1_:int = int(_SafeStr_4623.length);
         while(_loc1_-- > 0)
         {
            if(_SafeStr_4623[_loc1_] is FriendEntityTab)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      private function get maxNumOfTabsVisible() : int
      {
         var _loc1_:IItemListWindow = _SafeStr_4564.findChildByName("list") as IItemListWindow;
         var _loc2_:_SafeCls_1828 = _SafeStr_4564.findChildByName("friendtools") as _SafeCls_1828;
         return int((_SafeStr_4564.width - _loc2_.width - 16) / (127 + _loc1_.spacing));
      }
      
      private function onDesktopResized(param1:_SafeCls_1884) : void
      {
         resizeAndPopulate(true);
      }
      
      public function get linkPattern() : String
      {
         return "friendbar/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "findfriends":
               _friendBarData.findNewFriends();
               break;
            case "user":
               if(_loc2_.length > 2)
               {
                  _friendBarData.showProfileByName(_loc2_[2]);
               }
               break;
            default:
               _SafeCls_51.log("HabboFriendBarView unknown link-type received: " + _loc2_[1]);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_60 = "_-io"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1720 = "_-H2U"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1757 = "_-e1j"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_3052 = "_-42Y"
 * @identifier _SafeCls_3739 = "_-w1e"
 * @identifier _SafeStr_4564 = "_-W2E"
 * @identifier _SafeStr_4623 = "_-i1A"
 * @identifier _SafeStr_4854 = "_-vn"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_4949 = "_-Bg"
 * @identifier _SafeStr_4957 = "_-L12"
 * @identifier _SafeStr_4975 = "_-U1B"
 * @identifier _SafeStr_4996 = "_-X2"
 * @identifier _SafeStr_5017 = "_-Ty"
 * @identifier _SafeStr_5022 = "_-B19"
 * @identifier _SafeStr_5057 = "_-K1j"
 * @identifier _SafeStr_5098 = "_-iA"
 * @identifier _SafeStr_5272 = "_-ia"
 * @identifier _SafeStr_5641 = "_-420"
 * @identifier _SafeStr_6465 = "_-e1C"
 * @identifier _SafeStr_7022 = "_-p3"
 * @identifier _SafeStr_7053 = "_-r1W"
 * @identifier _SafeStr_7197 = "_-L1V"
 * @identifier _SafeStr_7267 = "_-91Q"
 * @identifier _SafeStr_7319 = "_-KM"
 * @identifier _SafeStr_8742 = "_-E2A"
 * @identifier _SafeStr_8744 = "_-A10"
 * @identifier _SafeStr_8763 = "_-b20"
 * @identifier _SafeStr_10264 = "_-C2l"
 * @identifier _SafeStr_10556 = "_-XX"
 * @identifier _SafeStr_10659 = "_-HC"
 * @identifier _SafeStr_10667 = "_-H1I"
 * @identifier _SafeStr_10733 = "_-p1d"
 * @identifier _SafeStr_10838 = "_-gX"
 * @identifier _SafeStr_10889 = "_-A2X"
 * @identifier _SafeStr_10941 = "_-W1L"
 * @identifier _SafeStr_11419 = "_-RU"
 * @identifier _SafeStr_11710 = "_-j1i"
 */
