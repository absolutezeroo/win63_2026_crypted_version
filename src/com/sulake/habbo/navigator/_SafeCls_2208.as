package com.sulake.habbo.navigator
{
   import _SafePkg_1731._SafeCls_1904;
   import _SafePkg_1929._SafeCls_3618;
   import _SafePkg_1929._SafeCls_2504;
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_1845._SafeCls_1844;
   import _SafePkg_1845._SafeCls_3033;
   import _SafePkg_1845._SafeCls_3441;
   import _SafePkg_1845._SafeCls_2784;
   import _SafePkg_1845._SafeCls_3072;
   import _SafePkg_1845._SafeCls_3285;
   import _SafePkg_1845._SafeCls_3673;
   import _SafePkg_2452._SafeCls_3719;
   import _SafePkg_2452._SafeCls_2526;
   import _SafePkg_2452._SafeCls_3857;
   import _SafePkg_2452._SafeCls_2451;
   import _SafePkg_2452._SafeCls_3416;
   import _SafePkg_2452._SafeCls_3788;
   import _SafePkg_2452._SafeCls_3887;
   import _SafePkg_2452._SafeCls_3442;
   import _SafePkg_2452._SafeCls_3956;
   import _SafePkg_2452._SafeCls_2723;
   import _SafePkg_1820._SafeCls_1819;
   import _SafePkg_2008._SafeCls_3263;
   import _SafePkg_2008._SafeCls_2007;
   import _SafePkg_2008._SafeCls_3509;
   import _SafePkg_2008._SafeCls_3187;
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2008._SafeCls_3157;
   import _SafePkg_2008._SafeCls_2940;
   import _SafePkg_2008._SafeCls_3588;
   import _SafePkg_2008._SafeCls_2896;
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_2008._SafeCls_3075;
   import _SafePkg_2008._SafeCls_3185;
   import _SafePkg_2008._SafeCls_2796;
   import _SafePkg_2008._SafeCls_2534;
   import _SafePkg_2008._SafeCls_2517;
   import _SafePkg_2008._SafeCls_3104;
   import _SafePkg_2008._SafeCls_3958;
   import _SafePkg_2008._SafeCls_3853;
   import _SafePkg_2008._SafeCls_2613;
   import _SafePkg_2008._SafeCls_2480;
   import _SafePkg_2008._SafeCls_3447;
   import _SafePkg_2008._SafeCls_3932;
   import _SafePkg_1710._SafeCls_2385;
   import _SafePkg_1710._SafeCls_3076;
   import _SafePkg_1710._SafeCls_3682;
   import _SafePkg_1710._SafeCls_3486;
   import _SafePkg_1710._SafeCls_2533;
   import _SafePkg_1710._SafeCls_2998;
   import _SafePkg_1710._SafeCls_2528;
   import _SafePkg_1710._SafeCls_3152;
   import _SafePkg_1710._SafeCls_2764;
   import _SafePkg_1710._SafeCls_2751;
   import _SafePkg_1710._SafeCls_3268;
   import _SafePkg_2213._SafeCls_2846;
   import _SafePkg_1804._SafeCls_2644;
   import _SafePkg_1804._SafeCls_3254;
   import _SafePkg_1804._SafeCls_2162;
   import _SafePkg_1744._SafeCls_3844;
   import _SafePkg_1744._SafeCls_2738;
   import _SafePkg_2064._SafeCls_3658;
   import _SafePkg_2064._SafeCls_2806;
   import _SafePkg_2064._SafeCls_2583;
   import _SafePkg_2064._SafeCls_3614;
   import _SafePkg_2064._SafeCls_3086;
   import _SafePkg_2064._SafeCls_2927;
   import _SafePkg_2064._SafeCls_2282;
   import _SafePkg_2064._SafeCls_3636;
   import _SafePkg_2064._SafeCls_2396;
   import _SafePkg_2064._SafeCls_3417;
   import _SafePkg_2064._SafeCls_3897;
   import _SafePkg_2064._SafeCls_2063;
   import _SafePkg_2064._SafeCls_2986;
   import _SafePkg_2064._SafeCls_3901;
   import _SafePkg_2918._SafeCls_3620;
   import _SafePkg_1960._SafeCls_2631;
   import _SafePkg_1708._SafeCls_2301;
   import _SafePkg_1708._SafeCls_1924;
   import _SafePkg_1764._SafeCls_2047;
   import _SafePkg_1764._SafeCls_1877;
   import _SafePkg_2435._SafeCls_3164;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_1954;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.mainview.tabpagedecorators.RoomsTabPageDecorator;
   import com.sulake.habbo.navigator.transitional.LegacyNavigator;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2208
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _messageListeners:Array = [];
      
      public function _SafeCls_2208(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
         var _loc2_:_SafeCls_73 = _navigator.communication;
         addMessageListeners();
      }
      
      public function addMessageListeners() : void
      {
         var _loc1_:_SafeCls_73 = _navigator.communication;
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3447(onCategoriesWithUserCount)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3185(onRoomEventEvent)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3853(onFavourites)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3157(onCanCreateRoomEventEvent)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2751(onFlatControllerAdded)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3164(onNoOwnedRoomsAlert)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2764(onFlatControllerRemoved)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_2784(onNavigatorMetaData)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_3033(onNavigatorLiftedRooms)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1928(onRoomExit)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2998(onRoomSettingsSaveError)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2385(onRoomSettingsSaved)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2480(onFlatAccessDenied)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2846(onRoomFilterSettings)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2896(onNavigatorSettings)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3588(onOfficialRooms)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2534(onUserFlatCats)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3076(onRoomSettingsData)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2099(onRoomInfo)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3152(onFlatControllers)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3075(onDoorbell)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2517(onRoomInfoUpdated)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3509(onGuestRoomSearchResult)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3187(onFavouriteChanged)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2796(onCompetitionData)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_3072(onSavedSearches)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_1877(onFriendListUpdate)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_3673(onNavigatorSearchResultBlocks)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_3285(onNavigatorPreferences)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3682(onRoomSettingsError)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_3441(onCollapsedCategories)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2940(onRoomEventCancel)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3932(onUserEventCats)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3618(onDoorOpened)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3268(onNoSuchFlat)));
         _messageListeners.push(_loc1_.connection.addMessageEvent(new _SafeCls_1904(onGroupDetails)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2613(onPopularRoomTagsResult)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2504(onCantConnect)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3486(onMuteAllEvent)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2533(onBannedUsersFromRoom)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2047(onFriendsListFragment)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2528(onUserUnbannedFromRoom)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_2007(onFlatCreated)));
         _messageListeners.push(_loc1_.addHabboConnectionMessageEvent(new _SafeCls_3263(onRoomRating)));
      }
      
      public function removeLegacyMessageListeners() : void
      {
         var _loc1_:_SafeCls_73 = _navigator.communication;
         for each(var _loc2_ in _messageListeners)
         {
            _loc1_.removeHabboConnectionMessageEvent(_loc2_);
         }
         _messageListeners = [];
      }
      
      private function onNavigatorMetaData(param1:_SafeCls_2784) : void
      {
         _navigator.initialize(param1.getParser());
      }
      
      private function onNavigatorSearchResultBlocks(param1:_SafeCls_3673) : void
      {
         _navigator.onSearchResult(new _SafeCls_1844(param1.getParser().searchResult));
      }
      
      private function onNavigatorLiftedRooms(param1:_SafeCls_3033) : void
      {
         _navigator.onLiftedRooms(param1.getParser());
      }
      
      private function onNavigatorPreferences(param1:_SafeCls_3285) : void
      {
         _navigator.onPreferences(param1.getParser());
      }
      
      private function onSavedSearches(param1:_SafeCls_3072) : void
      {
         _navigator.onSavedSearches(param1.getParser());
      }
      
      private function onGroupDetails(param1:_SafeCls_1904) : void
      {
         _navigator.onGroupDetails(param1.data);
      }
      
      private function onCollapsedCategories(param1:_SafeCls_3441) : void
      {
         _navigator.onCollapsedCategories(param1.getParser().collapsedCategories);
      }
      
      private function get data() : NavigatorData
      {
         return _navigator.data;
      }
      
      private function onMuteAllEvent(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_3486 = param1 as _SafeCls_3486;
         var _loc3_:_SafeCls_2723 = _loc4_.getParser();
         var _loc2_:_SafeCls_2172 = _navigator.data.enteredGuestRoom;
         if(_loc2_ != null)
         {
            _loc2_.allInRoomMuted = _loc3_.allMuted;
            if(LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl != null)
            {
               LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.refreshButtons(_navigator.data.enteredGuestRoom);
            }
         }
      }
      
      private function onNoSuchFlat(param1:IMessageEvent) : void
      {
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1819 = _SafeCls_1924(param1).getParser();
         _navigator.data.avatarId = _loc2_.id;
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_3254());
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_2644());
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2301 = null;
         if(_navigator)
         {
            _loc2_ = _SafeCls_2301(param1);
            if(_loc2_.securityLevel >= 5)
            {
               _navigator.data.eventMod = true;
            }
            if(_loc2_.securityLevel >= 7)
            {
               _navigator.data.roomPicker = true;
            }
         }
      }
      
      private function onCategoriesWithUserCount(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2927 = _SafeCls_3447(param1).getParser();
         data.categoriesWithVisitorData = _loc2_.data;
         _SafeCls_51.log("Received Categories with user count: " + data.categoriesWithVisitorData.categoryToCurrentUserCountMap.length);
      }
      
      private function onOfficialRooms(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2806 = _SafeCls_3588(param1).getParser();
         data.officialRooms = _loc2_.data;
         data.adRoom = _loc2_.adRoom;
         data.promotedRooms = _loc2_.promotedRooms;
         _SafeCls_51.log("Received Official rooms: " + data.officialRooms.entries.length);
      }
      
      private function onGuestRoomSearchResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3104 = _SafeCls_3509(param1).getParser().data;
         data.guestRoomSearchResults = _loc2_;
         _SafeCls_51.log("Received GuestRoomSearch: " + (data.guestRoomSearchResults.rooms ? data.guestRoomSearchResults.rooms.length : " no rooms"));
      }
      
      private function onPopularRoomTagsResult(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3958 = _SafeCls_2613(param1).getParser().data;
         data.popularTags = _loc2_;
         _SafeCls_51.log("Received popular room tags: " + data.popularTags.tags.length);
      }
      
      private function onRoomEventEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3636 = _SafeCls_3185(param1).getParser();
         _SafeCls_51.log("Got room event: " + _loc2_.data.ownerAvatarId + ", " + _loc2_.data.eventName);
         data.roomEventData = _loc2_.data.ownerAvatarId > 0 ? _loc2_.data : null;
         LegacyNavigator(_navigator.legacyNavigator).roomEventInfoCtrl.refresh();
      }
      
      private function onRoomEventCancel(param1:IMessageEvent) : void
      {
         data.roomEventData = null;
         LegacyNavigator(_navigator.legacyNavigator).roomEventInfoCtrl.refresh();
      }
      
      private function onCanCreateRoomEventEvent(param1:IMessageEvent) : void
      {
         var _loc3_:SimpleAlertView = null;
         var _loc2_:_SafeCls_3897 = _SafeCls_3157(param1).getParser();
         _SafeCls_51.log("CAN CREATE EVENT: " + _loc2_.canCreateEvent);
         if(_loc2_.canCreateEvent)
         {
            LegacyNavigator(_navigator.legacyNavigator).roomEventViewCtrl.show();
         }
         else
         {
            _loc3_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${navigator.cannotcreateevent.title}","${navigator.cannotcreateevent.error." + _loc2_.errorCode + "}");
            _loc3_.show();
            _SafeCls_51.log("Cannot create an event just now...");
         }
      }
      
      private function onRoomInfo(param1:_SafeCls_2099) : void
      {
         var _loc2_:_SafeCls_2063 = param1.getParser();
         if(!_loc2_.enterRoom && !_loc2_.roomForward)
         {
            _navigator.onRoomInfo(_loc2_.data);
         }
      }
      
      private function requestRoomEnterAd() : void
      {
         if(_navigator.getProperty("roomenterad.habblet.enabled") == "true")
         {
            HabboWebTools.openRoomEnterAd();
         }
      }
      
      private function onFlatCreated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2282 = _SafeCls_2007(param1).getParser();
         ErrorReportStorage.addDebugData("IncomingEvent","Flat created: " + _loc2_.flatId + ", " + _loc2_.flatName);
         data.createdFlatId = _loc2_.flatId;
         LegacyNavigator(_navigator.legacyNavigator).goToRoom(_loc2_.flatId,true);
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.reloadRoomList(5);
         LegacyNavigator(_navigator.legacyNavigator).goToMainView();
         LegacyNavigator(_navigator.legacyNavigator).closeNavigator();
      }
      
      private function onGameStarted(param1:IMessageEvent) : void
      {
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.close();
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _SafeCls_51.log("Navigator: exiting room");
         data.onRoomExit();
         LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomEventInfoCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomEventViewCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.close();
         LegacyNavigator(_navigator.legacyNavigator).roomFilterCtrl.close();
         var _loc2_:Boolean = _navigator.getBoolean("news.auto_popup.enabled");
         if(_loc2_)
         {
            HabboWebTools.openNews();
         }
      }
      
      private function onUserFlatCats(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2986 = (param1 as _SafeCls_2534).getParser();
         _navigator.data.categories = _loc3_.nodes;
         var _loc2_:RoomsTabPageDecorator = RoomsTabPageDecorator(LegacyNavigator(_navigator.legacyNavigator).tabs.getTab(2).tabPageDecorator);
         _loc2_.prepareRoomCategories();
      }
      
      private function onUserEventCats(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3658 = (param1 as _SafeCls_3932).getParser();
         _navigator.data.eventCategories = _loc2_.eventCategories;
      }
      
      private function onRoomSettingsData(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3719 = null;
         try
         {
            _loc2_ = (param1 as _SafeCls_3076).getParser();
            LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onRoomSettings(_loc2_.data);
            _SafeCls_51.log("GOT ROOM SETTINGS DATA: " + _loc2_.data.name + ", " + _loc2_.data.maximumVisitors + ", " + _loc2_.data.maximumVisitorsLimit);
         }
         catch(e:Error)
         {
            _SafeCls_51.log("CRASHED WHILE PROCESSING ROOM SETTINGS DATA!");
         }
      }
      
      private function onRoomFilterSettings(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3620 = (param1 as _SafeCls_2846).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomFilterCtrl.onRoomFilterSettings(_loc2_.badWords);
         _SafeCls_51.log("GOT ROOM FILTER SETTINGS: " + _loc2_.badWords);
      }
      
      private function onRoomSettingsError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3416 = (param1 as _SafeCls_3682).getParser();
      }
      
      private function onRoomSettingsSaved(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2451 = (param1 as _SafeCls_2385).getParser();
         ErrorReportStorage.addDebugData("IncomingEvent","Room settings saved: " + _loc2_.roomId);
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.reloadRoomList(5);
      }
      
      private function onRoomSettingsSaveError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3857 = (param1 as _SafeCls_2998).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onRoomSettingsSaveError(_loc2_.roomId,_loc2_.errorCode,_loc2_.info);
      }
      
      private function onRoomInfoUpdated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2396 = (param1 as _SafeCls_2517).getParser();
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_2162(_loc2_.flatId,false,false));
      }
      
      private function onFavourites(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3614 = (param1 as _SafeCls_3853).getParser();
         _navigator.data.onFavourites(_loc2_);
      }
      
      private function onFavouriteChanged(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3901 = (param1 as _SafeCls_3187).getParser();
         data.favouriteChanged(_loc2_.flatId,_loc2_.added);
         LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.reload();
         LegacyNavigator(_navigator.legacyNavigator).mainViewCtrl.refresh();
      }
      
      private function onNavigatorSettings(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3086 = (param1 as _SafeCls_2896).getParser();
         data.homeRoomId = _loc2_.homeRoomId;
         data.settingsReceived = true;
         _navigator.view.refreshRoomInfoBubbleHomeState();
         LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.reload();
      }
      
      private function onFlatControllers(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3442 = (param1 as _SafeCls_3152).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFlatControllers(_loc2_.roomId,_loc2_.controllers);
      }
      
      private function onFlatControllerAdded(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3956 = (param1 as _SafeCls_2751).getParser();
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFlatControllerAdded(_loc2_.flatId,_loc2_.data);
      }
      
      private function onFlatControllerRemoved(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2526 = (param1 as _SafeCls_2764).getParser();
         _SafeCls_51.log("Flat controller removed: " + _loc2_.flatId + ", " + _loc2_.userId);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFlatControllerRemoved(_loc2_.flatId,_loc2_.userId);
      }
      
      private function onBannedUsersFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3887 = (param1 as _SafeCls_2533).getParser();
         _SafeCls_51.log("Got Banned users for room: " + _loc2_.roomId + ", " + _loc2_.bannedUsers.length);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onBannedUsersFromRoom(_loc2_.roomId,_loc2_.bannedUsers);
      }
      
      private function onUserUnbannedFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3788 = (param1 as _SafeCls_2528).getParser();
         _SafeCls_51.log("User was unbanned from room. User Id: " + _loc2_.userId + " Room Id: " + _loc2_.roomId);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onUserUnbannedFromRoom(_loc2_.roomId,_loc2_.userId);
      }
      
      private function onDoorbell(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3075 = param1 as _SafeCls_3075;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.userName != "")
         {
            return;
         }
         LegacyNavigator(_navigator.legacyNavigator).doorbell.showWaiting();
      }
      
      private function onDoorOpened(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_3618 = param1 as _SafeCls_3618;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3844 = _loc3_.getParser();
         if(_loc2_ != null && (_loc2_.userName == null || _loc2_.userName.length == 0))
         {
            LegacyNavigator(_navigator.legacyNavigator).doorbell.hide();
         }
      }
      
      private function onRoomRating(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3417 = (param1 as _SafeCls_3263).getParser();
         data.currentRoomRating = _loc2_.rating;
         data.canRate = _loc2_.canRate;
         LegacyNavigator(_navigator.legacyNavigator).roomInfoViewCtrl.reload();
      }
      
      private function onFlatAccessDenied(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2583 = (param1 as _SafeCls_2480).getParser();
         if(_loc2_.userName == null || _loc2_.userName == "")
         {
            LegacyNavigator(_navigator.legacyNavigator).doorbell.showNoAnswer();
         }
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         data.friendList.onFriendsListFragment(param1);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         data.friendList.onFriendListUpdate(param1);
         LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl.onFriendListUpdate();
      }
      
      private function onCompetitionData(param1:_SafeCls_2796) : void
      {
         data.competitionRoomsData = param1.getParser().data;
      }
      
      private function forwardToRoom(param1:int) : void
      {
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_2162(param1,false,true));
         LegacyNavigator(_navigator.legacyNavigator).trackNavigationDataPoint("Room Forward","go.roomforward","",param1);
      }
      
      private function onNoOwnedRoomsAlert(param1:_SafeCls_3164) : void
      {
         LegacyNavigator(_navigator.legacyNavigator).startRoomCreation();
      }
      
      private function closeOpenCantConnectAlerts() : void
      {
         var _loc1_:Array = null;
         var _loc7_:_SafeCls_1954 = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_1728 = null;
         var _loc3_:AlertView = null;
         if(_navigator != null)
         {
            _loc1_ = [];
            _loc7_ = _navigator.windowManager.getWindowContext(2);
            _loc4_ = int(_loc7_.getDesktopWindow().numChildren);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = _loc7_.getDesktopWindow().getChildAt(_loc5_);
               if(_loc6_.tags.indexOf("SimpleAlertView") > -1)
               {
                  _loc1_.push(_loc6_);
               }
               _loc5_++;
            }
            if(_loc1_.length > 0)
            {
               for each(var _loc2_ in _loc1_)
               {
                  _loc3_ = AlertView.findAlertView(_loc2_);
                  if(_loc3_ != null)
                  {
                     _loc3_.dispose();
                  }
               }
            }
         }
      }
      
      private function onCantConnect(param1:IMessageEvent) : void
      {
         var _loc2_:SimpleAlertView = null;
         var _loc3_:_SafeCls_2738 = (param1 as _SafeCls_2504).getParser();
         _SafeCls_51.log("FAILED TO CONNECT: REASON: " + _loc3_.reason);
         switch(_loc3_.reason - 1)
         {
            case 0:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${navigator.guestroomfull.title}","${navigator.guestroomfull.text}");
               _loc2_.show();
               break;
            case 2:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${room.queue.error.title}","${room.queue.error." + _loc3_.parameter + "}");
               _loc2_.show();
               break;
            case 3:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${navigator.banned.title}","${navigator.banned.text}");
               _loc2_.show();
               break;
            case 4:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${navigator.blocked.title}","${navigator.blocked.text}");
               _loc2_.show();
               break;
            default:
               _loc2_ = new SimpleAlertView(LegacyNavigator(_navigator.legacyNavigator),"${room.queue.error.title}","${room.queue.error.title}");
               _loc2_.show();
         }
         LegacyNavigator(_navigator.legacyNavigator).send(new _SafeCls_2631());
         var _loc4_:HabboToolbarEvent = new HabboToolbarEvent("HTE_TOOLBAR_CLICK");
         _loc4_.iconId = "HTIE_ICON_RECEPTION";
         LegacyNavigator(_navigator.legacyNavigator).toolbar.events.dispatchEvent(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1844 = "_-G2D"
 * @identifier _SafeCls_1877 = "_-9v"
 * @identifier _SafeCls_1904 = "_-wW"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_2007 = "_-22H"
 * @identifier _SafeCls_2047 = "_-71i"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2162 = "_-oR"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2208 = "_-u13"
 * @identifier _SafeCls_2282 = "_-C2p"
 * @identifier _SafeCls_2301 = "_-7I"
 * @identifier _SafeCls_2385 = "_-C2L"
 * @identifier _SafeCls_2396 = "_-L19"
 * @identifier _SafeCls_2451 = "_-B1H"
 * @identifier _SafeCls_2480 = "_-r1X"
 * @identifier _SafeCls_2504 = "_-E1e"
 * @identifier _SafeCls_2517 = "_-dK"
 * @identifier _SafeCls_2526 = "_-6w"
 * @identifier _SafeCls_2528 = "_-d1E"
 * @identifier _SafeCls_2533 = "_-V2p"
 * @identifier _SafeCls_2534 = "_-c1I"
 * @identifier _SafeCls_2583 = "_-3S"
 * @identifier _SafeCls_2613 = "_-qG"
 * @identifier _SafeCls_2631 = "_-11Y"
 * @identifier _SafeCls_2644 = "_-023"
 * @identifier _SafeCls_2723 = "_-xz"
 * @identifier _SafeCls_2738 = "_-T1L"
 * @identifier _SafeCls_2751 = "_-kE"
 * @identifier _SafeCls_2764 = "_-jV"
 * @identifier _SafeCls_2784 = "_-S2"
 * @identifier _SafeCls_2796 = "_-a2G"
 * @identifier _SafeCls_2806 = "_-2e"
 * @identifier _SafeCls_2846 = "_-Z1e"
 * @identifier _SafeCls_2896 = "_-C1L"
 * @identifier _SafeCls_2927 = "_-82U"
 * @identifier _SafeCls_2940 = "_-42L"
 * @identifier _SafeCls_2986 = "_-Z2T"
 * @identifier _SafeCls_2998 = "_-W2y"
 * @identifier _SafeCls_3033 = "_-K1Q"
 * @identifier _SafeCls_3072 = "_-U1W"
 * @identifier _SafeCls_3075 = "_-N1e"
 * @identifier _SafeCls_3076 = "_-K2k"
 * @identifier _SafeCls_3086 = "_-4s"
 * @identifier _SafeCls_3104 = "_-du"
 * @identifier _SafeCls_3152 = "_-f1w"
 * @identifier _SafeCls_3157 = "_-419"
 * @identifier _SafeCls_3164 = "_-Zk"
 * @identifier _SafeCls_3185 = "_-W1u"
 * @identifier _SafeCls_3187 = "_-31N"
 * @identifier _SafeCls_3254 = "_-L2u"
 * @identifier _SafeCls_3263 = "_-12r"
 * @identifier _SafeCls_3268 = "_-z1H"
 * @identifier _SafeCls_3285 = "_-f1v"
 * @identifier _SafeCls_3416 = "_-Ra"
 * @identifier _SafeCls_3417 = "_-Q1K"
 * @identifier _SafeCls_3441 = "_-P18"
 * @identifier _SafeCls_3442 = "_-h1Y"
 * @identifier _SafeCls_3447 = "_-v1v"
 * @identifier _SafeCls_3486 = "_-Q2b"
 * @identifier _SafeCls_3509 = "_-2F"
 * @identifier _SafeCls_3588 = "_-9U"
 * @identifier _SafeCls_3614 = "_-4B"
 * @identifier _SafeCls_3618 = "_-A18"
 * @identifier _SafeCls_3620 = "_-4Y"
 * @identifier _SafeCls_3636 = "_-F2H"
 * @identifier _SafeCls_3658 = "_-11w"
 * @identifier _SafeCls_3673 = "_-o1J"
 * @identifier _SafeCls_3682 = "_-KY"
 * @identifier _SafeCls_3719 = "_-1i"
 * @identifier _SafeCls_3788 = "_-Ym"
 * @identifier _SafeCls_3844 = "_-CV"
 * @identifier _SafeCls_3853 = "_-ph"
 * @identifier _SafeCls_3857 = "_-92z"
 * @identifier _SafeCls_3887 = "_-gB"
 * @identifier _SafeCls_3897 = "_-Q1N"
 * @identifier _SafeCls_3901 = "_-o1f"
 * @identifier _SafeCls_3932 = "_-y"
 * @identifier _SafeCls_3956 = "_-vL"
 * @identifier _SafeCls_3958 = "_-j1P"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_1960 = "_-ik"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafePkg_2213 = "_-N22"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafePkg_2918 = "_-g4"
 */
