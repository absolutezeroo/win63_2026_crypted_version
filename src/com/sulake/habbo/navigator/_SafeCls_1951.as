package com.sulake.habbo.navigator
{
   import _SafePkg_1731._SafeCls_2180;
   import _SafePkg_1929._SafeCls_2968;
   import _SafePkg_1929._SafeCls_3618;
   import _SafePkg_1929._SafeCls_2504;
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_2452._SafeCls_3719;
   import _SafePkg_2452._SafeCls_2526;
   import _SafePkg_2452._SafeCls_3857;
   import _SafePkg_2452._SafeCls_2451;
   import _SafePkg_2452._SafeCls_3416;
   import _SafePkg_2452._SafeCls_3788;
   import _SafePkg_2452._SafeCls_3190;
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
   import _SafePkg_2008._SafeCls_3508;
   import _SafePkg_2008._SafeCls_3588;
   import _SafePkg_2008._SafeCls_2896;
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_2008._SafeCls_3075;
   import _SafePkg_2008._SafeCls_3185;
   import _SafePkg_2008._SafeCls_2796;
   import _SafePkg_2008._SafeCls_2534;
   import _SafePkg_2008._SafeCls_2517;
   import _SafePkg_2008._SafeCls_3104;
   import _SafePkg_2008._SafeCls_3051;
   import _SafePkg_2008._SafeCls_3958;
   import _SafePkg_2008._SafeCls_3853;
   import _SafePkg_2008._SafeCls_2613;
   import _SafePkg_2008._SafeCls_2480;
   import _SafePkg_2008._SafeCls_3447;
   import _SafePkg_2008._SafeCls_3932;
   import _SafePkg_2421._SafeCls_3582;
   import _SafePkg_1710._SafeCls_2385;
   import _SafePkg_1710._SafeCls_3076;
   import _SafePkg_1710._SafeCls_3682;
   import _SafePkg_1710._SafeCls_3486;
   import _SafePkg_1710._SafeCls_2533;
   import _SafePkg_1710._SafeCls_2998;
   import _SafePkg_1710._SafeCls_2528;
   import _SafePkg_1710._SafeCls_2844;
   import _SafePkg_1710._SafeCls_3152;
   import _SafePkg_1710._SafeCls_2764;
   import _SafePkg_1710._SafeCls_2751;
   import _SafePkg_1710._SafeCls_3268;
   import _SafePkg_2213._SafeCls_2846;
   import _SafePkg_1727._SafeCls_3196;
   import _SafePkg_1891._SafeCls_1956;
   import _SafePkg_1804._SafeCls_2644;
   import _SafePkg_1804._SafeCls_3254;
   import _SafePkg_1804._SafeCls_2162;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_1744._SafeCls_3844;
   import _SafePkg_1744._SafeCls_2738;
   import _SafePkg_1744._SafeCls_3622;
   import _SafePkg_2184._SafeCls_2183;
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
   import _SafePkg_2064._SafeCls_3181;
   import _SafePkg_2064._SafeCls_3901;
   import _SafePkg_2064._SafeCls_3137;
   import _SafePkg_2918._SafeCls_3620;
   import _SafePkg_1960._SafeCls_2631;
   import _SafePkg_1708._SafeCls_2301;
   import _SafePkg_1708._SafeCls_1924;
   import _SafePkg_1708._SafeCls_3945;
   import _SafePkg_1764._SafeCls_2047;
   import _SafePkg_1764._SafeCls_1877;
   import _SafePkg_2435._SafeCls_3164;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_1954;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.domain.RoomSessionTags;
   import com.sulake.habbo.navigator.mainview.tabpagedecorators.RoomsTabPageDecorator;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1951
   {
      
      private var _navigator:HabboNavigator;
      
      public function _SafeCls_1951(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
         var _loc2_:_SafeCls_73 = _navigator.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2099(onRoomInfo));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2047(onFriendsListFragment));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2504(onCantConnect));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3076(onRoomSettingsData));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2998(onRoomSettingsSaveError));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2534(onUserFlatCats));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3509(onGuestRoomSearchResult));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2844(onEnforceRoomCategorySelection));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3945(onError));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3508(onConvertedRoomId));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3263(onRoomRating));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1877(onFriendListUpdate));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3618(onDoorOpened));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2968(onRoomForward));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3051(onCanCreateRoom));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3932(onUserEventCats));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2480(onFlatAccessDenied));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2385(onRoomSettingsSaved));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3187(onFavouriteChanged));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3075(onDoorbell));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3682(onRoomSettingsError));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3268(onNoSuchFlat));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2751(onFlatControllerAdded));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2007(onFlatCreated));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3152(onFlatControllers));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2896(onNavigatorSettings));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2940(onRoomEventCancel));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3157(onCanCreateRoomEventEvent));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3582(onGameStarted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2517(onRoomInfoUpdated));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3853(onFavourites));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2764(onFlatControllerRemoved));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1928(onRoomExit));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3588(onOfficialRooms));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_1924(onUserObject));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3164(onNoOwnedRoomsAlert));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2533(onBannedUsersFromRoom));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2846(onRoomFilterSettings));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2796(onCompetitionData));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2613(onPopularRoomTagsResult));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2528(onUserUnbannedFromRoom));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3185(onRoomEventEvent));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3447(onCategoriesWithUserCount));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3486(onMuteAllEvent));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2301(onUserRights));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2180(onSubscriptionInfo));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2134(onRoomEnter));
      }
      
      public function get data() : NavigatorData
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
            if(_navigator.roomInfoViewCtrl != null)
            {
               _navigator.roomInfoViewCtrl.refreshButtons(_navigator.data.enteredGuestRoom);
            }
         }
      }
      
      private function onNoSuchFlat(param1:IMessageEvent) : void
      {
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1819 = _SafeCls_1924(param1).getParser();
         data.avatarId = _loc2_.id;
         _navigator.send(new _SafeCls_3254());
         _navigator.send(new _SafeCls_2644());
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2301 = _SafeCls_2301(param1);
         if(_loc2_.securityLevel >= 5)
         {
            _navigator.data.eventMod = true;
         }
         if(_loc2_.securityLevel >= 7)
         {
            _navigator.data.roomPicker = true;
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
         _SafeCls_51.log("Received GuestRoomSearch: " + data.guestRoomSearchResults.rooms.length);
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
         _navigator.roomEventInfoCtrl.refresh();
      }
      
      private function onRoomEventCancel(param1:IMessageEvent) : void
      {
         data.roomEventData = null;
         _navigator.roomEventInfoCtrl.refresh();
      }
      
      private function onCanCreateRoomEventEvent(param1:IMessageEvent) : void
      {
         var _loc3_:SimpleAlertView = null;
         var _loc2_:_SafeCls_3897 = _SafeCls_3157(param1).getParser();
         _SafeCls_51.log("CAN CREATE EVENT: " + _loc2_.canCreateEvent);
         if(_loc2_.canCreateEvent)
         {
            _navigator.roomEventViewCtrl.show();
         }
         else
         {
            _loc3_ = new SimpleAlertView(_navigator,"${navigator.cannotcreateevent.title}","${navigator.cannotcreateevent.error." + _loc2_.errorCode + "}");
            _loc3_.show();
            _SafeCls_51.log("Cannot create an event just now...");
         }
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2183 = _SafeCls_2134(param1).getParser();
         _SafeCls_51.log("Navigator: entering room");
         data.onRoomEnter(_loc2_);
         closeOpenCantConnectAlerts();
         _navigator.roomInfoViewCtrl.close();
         _navigator.send(new _SafeCls_2162(_loc2_.guestRoomId,true,false));
         _SafeCls_51.log("Sent get guest room...");
         _navigator.roomEventInfoCtrl.refresh();
         _navigator.roomEventViewCtrl.close();
         _navigator.roomSettingsCtrl.close();
         _navigator.roomFilterCtrl.close();
         HabboWebTools.closeNews();
      }
      
      private function onRoomInfo(param1:IMessageEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:RoomSessionTags = null;
         var _loc2_:_SafeCls_2063 = _SafeCls_2099(param1).getParser();
         _SafeCls_51.log("Got room info: " + _loc2_.enterRoom + ", " + _loc2_.roomForward);
         if(_loc2_.enterRoom)
         {
            data.enteredRoom = _loc2_.data;
            data.currentRoomIsStaffPick = _loc2_.staffPick;
            _loc3_ = data.createdFlatId == _loc2_.data.flatId;
            if(!_loc3_ && _loc2_.data.displayRoomEntryAd)
            {
               requestRoomEnterAd();
            }
            data.createdFlatId = 0;
            if(data.enteredGuestRoom != null && data.enteredGuestRoom.habboGroupId > 0)
            {
               _navigator.roomEventInfoCtrl.expanded = false;
               _navigator.roomEventInfoCtrl.refresh();
            }
            _loc4_ = _navigator.data.getAndResetSessionTags();
            if(_loc4_ != null)
            {
               _navigator.send(_loc4_.getMsg());
            }
         }
         else if(_loc2_.roomForward)
         {
            if(_loc2_.openingConnection)
            {
               _navigator.goToRoom(_loc2_.data.flatId,false,"",-1,true);
            }
            else if(_loc2_.data.doorMode == 1 && (!_loc2_.isGroupMember && _navigator.sessionData.userName != _loc2_.data.ownerName))
            {
               _navigator.doorbell.show(_loc2_.data);
            }
            else if(_loc2_.data.doorMode == 2 && (_navigator.sessionData.userName != _loc2_.data.ownerName && !_loc2_.isGroupMember))
            {
               _navigator.passwordInput.show(_loc2_.data);
            }
            else
            {
               if(_loc2_.data.doorMode == 4 && !_navigator.sessionData.isAmbassador && !_navigator.sessionData.isRealNoob && !_navigator.sessionData.isAnyRoomController)
               {
                  return;
               }
               _navigator.goToRoom(_loc2_.data.flatId,false);
            }
         }
         else
         {
            data.enteredRoom = _loc2_.data;
            data.currentRoomIsStaffPick = _loc2_.staffPick;
            _navigator.roomInfoViewCtrl.reload();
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
         _navigator.goToRoom(_loc2_.flatId,true);
         _navigator.mainViewCtrl.reloadRoomList(5);
         _navigator.goToMainView();
         _navigator.closeNavigator();
      }
      
      private function onGameStarted(param1:IMessageEvent) : void
      {
         _navigator.mainViewCtrl.close();
      }
      
      private function onSubscriptionInfo(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1956 = _SafeCls_2180(param1).getParser();
         _SafeCls_51.log("Got subscription info: " + _loc2_.productName + ", " + _loc2_.daysToPeriodEnd + ", " + _loc2_.memberPeriods + ", " + _loc2_.periodsSubscribedAhead + ", " + _loc2_.responseType);
         data.hcMember = _loc2_.daysToPeriodEnd > 0;
      }
      
      private function onRoomForward(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3622 = _SafeCls_2968(param1).getParser();
         _SafeCls_51.log("Got room forward: " + _loc2_.roomId);
         forwardToRoom(_loc2_.roomId);
      }
      
      private function onConvertedRoomId(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3137 = _SafeCls_3508(param1).getParser();
         if(_navigator.webRoomReport)
         {
            _navigator.habboHelp.reportRoom(_loc2_.convertedId,_navigator.webRoomReportedName,"");
         }
         else
         {
            _SafeCls_51.log("Got converted room ID for " + _loc2_.globalId + ", forward to room " + _loc2_.convertedId);
            forwardToRoom(_loc2_.convertedId);
         }
      }
      
      private function onNavigatorSettings(param1:IMessageEvent) : void
      {
         var _loc6_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc7_:int = 0;
         var _loc5_:Boolean = false;
         var _loc2_:_SafeCls_3086 = _SafeCls_2896(param1).getParser();
         _SafeCls_51.log("Got navigator settings: " + _loc2_.homeRoomId);
         var _loc3_:Boolean = !_navigator.data.settingsReceived;
         _navigator.data.homeRoomId = _loc2_.homeRoomId;
         _navigator.data.settingsReceived = true;
         _navigator.mainViewCtrl.refresh();
         var _loc8_:int = -1;
         var _loc9_:int = -1;
         if(_loc3_ && !HabboComponentFlags.isRoomViewerMode(_navigator.flags))
         {
            _loc6_ = false;
            _loc4_ = false;
            if(_navigator.propertyExists("friend.id"))
            {
               _loc8_ = 0;
               _navigator.send(new _SafeCls_3196(int(_navigator.getProperty("friend.id"))));
            }
            if(_navigator.propertyExists("forward.type") && _navigator.propertyExists("forward.id"))
            {
               _loc8_ = int(_navigator.getProperty("forward.type"));
               _loc9_ = int(_navigator.getProperty("forward.id"));
            }
            _loc4_ = _loc2_.roomIdToEnter <= 0;
            if(_loc8_ == 2)
            {
               _SafeCls_51.log("Guest room forward on enter: " + _loc9_);
               forwardToRoom(_loc9_);
            }
            else if(_loc8_ == -1)
            {
               if(!_loc4_)
               {
                  _loc7_ = _loc2_.roomIdToEnter;
                  if(_loc7_ != _navigator.data.homeRoomId)
                  {
                     this._navigator.goToRoom(_loc7_,true);
                  }
                  else
                  {
                     _loc5_ = this._navigator.goToHomeRoom();
                     if(!_loc5_)
                     {
                        _loc6_ = true;
                     }
                  }
               }
            }
            if(_loc6_ && !_navigator.mainViewCtrl.isOpen())
            {
               _navigator.mainViewCtrl.onNavigatorToolBarIconClick();
            }
         }
         else
         {
            _navigator.roomInfoViewCtrl.reload();
         }
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _SafeCls_51.log("Navigator: exiting room");
         data.onRoomExit();
         _navigator.roomInfoViewCtrl.close();
         _navigator.roomEventInfoCtrl.close();
         _navigator.roomEventViewCtrl.close();
         _navigator.roomSettingsCtrl.close();
         _navigator.roomFilterCtrl.close();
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
         var _loc2_:RoomsTabPageDecorator = RoomsTabPageDecorator(_navigator.tabs.getTab(2).tabPageDecorator);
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
            _navigator.roomSettingsCtrl.onRoomSettings(_loc2_.data);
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
         _navigator.roomFilterCtrl.onRoomFilterSettings(_loc2_.badWords);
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
         _navigator.mainViewCtrl.reloadRoomList(5);
      }
      
      private function onRoomSettingsSaveError(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3857 = (param1 as _SafeCls_2998).getParser();
         _navigator.roomSettingsCtrl.onRoomSettingsSaveError(_loc2_.roomId,_loc2_.errorCode,_loc2_.info);
      }
      
      private function onRoomInfoUpdated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2396 = (param1 as _SafeCls_2517).getParser();
         _SafeCls_51.log("ROOM UPDATED: " + _loc2_.flatId);
         _navigator.send(new _SafeCls_2162(_loc2_.flatId,false,false));
      }
      
      private function onFavourites(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3614 = (param1 as _SafeCls_3853).getParser();
         _navigator.data.onFavourites(_loc2_);
      }
      
      private function onFavouriteChanged(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3901 = (param1 as _SafeCls_3187).getParser();
         _SafeCls_51.log("Received favourite changed: " + _loc2_.flatId + ", " + _loc2_.added);
         _navigator.data.favouriteChanged(_loc2_.flatId,_loc2_.added);
         _navigator.roomInfoViewCtrl.reload();
         _navigator.mainViewCtrl.refresh();
      }
      
      private function onCanCreateRoom(param1:IMessageEvent) : void
      {
         var _loc2_:AlertView = null;
         var _loc3_:_SafeCls_3181 = (param1 as _SafeCls_3051).getParser();
         _SafeCls_51.log("Can create room: " + _loc3_.resultCode + ", " + _loc3_.roomLimit);
         if(_loc3_.resultCode == 0)
         {
            _navigator.roomCreateViewCtrl.show();
         }
         else
         {
            _navigator.registerParameter("navigator.createroom.limitreached","limit","" + _loc3_.roomLimit);
            if(_navigator.sessionData.hasVip)
            {
               _loc2_ = new SimpleAlertView(_navigator,"${navigator.createroom.error}","${navigator.createroom.limitreached}");
            }
            else
            {
               _loc2_ = new ClubPromoAlertView(_navigator,"${navigator.createroom.error}","${navigator.createroom.limitreached}","${navigator.createroom.vippromo}");
            }
            _loc2_.show();
         }
      }
      
      private function onFlatControllers(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3442 = (param1 as _SafeCls_3152).getParser();
         _SafeCls_51.log("Got flat controllers: " + _loc2_.roomId + ", " + _loc2_.controllers.length);
         _navigator.roomSettingsCtrl.onFlatControllers(_loc2_.roomId,_loc2_.controllers);
      }
      
      private function onFlatControllerAdded(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3956 = (param1 as _SafeCls_2751).getParser();
         _SafeCls_51.log("Flat controller added: " + _loc2_.flatId + ", " + _loc2_.data.userId + ", " + _loc2_.data.userName);
         _navigator.roomSettingsCtrl.onFlatControllerAdded(_loc2_.flatId,_loc2_.data);
      }
      
      private function onFlatControllerRemoved(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2526 = (param1 as _SafeCls_2764).getParser();
         _SafeCls_51.log("Flat controller removed: " + _loc2_.flatId + ", " + _loc2_.userId);
         _navigator.roomSettingsCtrl.onFlatControllerRemoved(_loc2_.flatId,_loc2_.userId);
      }
      
      private function onBannedUsersFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3887 = (param1 as _SafeCls_2533).getParser();
         _SafeCls_51.log("Got Banned users for room: " + _loc2_.roomId + ", " + _loc2_.bannedUsers.length);
         _navigator.roomSettingsCtrl.onBannedUsersFromRoom(_loc2_.roomId,_loc2_.bannedUsers);
      }
      
      private function onUserUnbannedFromRoom(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3788 = (param1 as _SafeCls_2528).getParser();
         _SafeCls_51.log("User was unbanned from room. User Id: " + _loc2_.userId + " Room Id: " + _loc2_.roomId);
         _navigator.roomSettingsCtrl.onUserUnbannedFromRoom(_loc2_.roomId,_loc2_.userId);
      }
      
      private function onError(param1:IMessageEvent) : void
      {
         var event:IMessageEvent = param1;
         var error:_SafeCls_3945 = event as _SafeCls_3945;
         if(error == null)
         {
            return;
         }
         switch(error.getParser().errorCode)
         {
            case -100002:
               _navigator.passwordInput.showRetry();
               break;
            case 4009:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.need.to.be.vip}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               break;
            case 4010:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.invalid_room_name}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               break;
            case 4011:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.cannot_perm_ban}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               break;
            case 4013:
               _navigator.windowManager.alert("${generic.alert.title}","${navigator.alert.room_in_maintenance}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
               break;
            case -100005:
               _navigator.windowManager.alert("${generic.alert.title}","${notification.nft_token_required}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
         }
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
         _navigator.doorbell.showWaiting();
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
            _navigator.doorbell.hide();
         }
      }
      
      private function onRoomRating(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3417 = (param1 as _SafeCls_3263).getParser();
         _navigator.data.currentRoomRating = _loc2_.rating;
         _navigator.data.canRate = _loc2_.canRate;
         this._navigator.roomInfoViewCtrl.reload();
      }
      
      private function onFlatAccessDenied(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2583 = (param1 as _SafeCls_2480).getParser();
         if(_loc2_.userName == null || _loc2_.userName == "")
         {
            _navigator.doorbell.showNoAnswer();
         }
      }
      
      private function onFriendsListFragment(param1:IMessageEvent) : void
      {
         _navigator.data.friendList.onFriendsListFragment(param1);
      }
      
      private function onFriendListUpdate(param1:IMessageEvent) : void
      {
         _navigator.data.friendList.onFriendListUpdate(param1);
         _navigator.roomSettingsCtrl.onFriendListUpdate();
      }
      
      private function onCompetitionData(param1:_SafeCls_2796) : void
      {
         _navigator.data.competitionRoomsData = param1.getParser().data;
      }
      
      private function forwardToRoom(param1:int) : void
      {
         _navigator.send(new _SafeCls_2162(param1,false,true));
         _navigator.trackNavigationDataPoint("Room Forward","go.roomforward","",param1);
      }
      
      private function onNoOwnedRoomsAlert(param1:_SafeCls_3164) : void
      {
         _navigator.startRoomCreation();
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
               _loc2_ = new SimpleAlertView(_navigator,"${navigator.guestroomfull.title}","${navigator.guestroomfull.text}");
               _loc2_.show();
               break;
            case 2:
               _loc2_ = new SimpleAlertView(_navigator,"${room.queue.error.title}","${room.queue.error." + _loc3_.parameter + "}");
               _loc2_.show();
               break;
            case 3:
               _loc2_ = new SimpleAlertView(_navigator,"${navigator.banned.title}","${navigator.banned.text}");
               _loc2_.show();
               break;
            case 4:
               _loc2_ = new SimpleAlertView(_navigator,"${navigator.blocked.title}","${navigator.blocked.text}");
               _loc2_.show();
               break;
            default:
               _loc2_ = new SimpleAlertView(_navigator,"${room.queue.error.title}","${room.queue.error.title}");
               _loc2_.show();
         }
         _navigator.send(new _SafeCls_2631());
         var _loc4_:HabboToolbarEvent = new HabboToolbarEvent("HTE_TOOLBAR_CLICK");
         _loc4_.iconId = "HTIE_ICON_RECEPTION";
         _navigator.toolbar.events.dispatchEvent(_loc4_);
      }
      
      private function onEnforceRoomCategorySelection(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3190 = (param1 as _SafeCls_2844).getParser();
         _navigator.enforceCategoryCtrl.show(_loc2_.selectionType);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1877 = "_-9v"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_1956 = "_-K0"
 * @identifier _SafeCls_2007 = "_-22H"
 * @identifier _SafeCls_2047 = "_-71i"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2162 = "_-oR"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2180 = "_-ww"
 * @identifier _SafeCls_2183 = "_-oL"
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
 * @identifier _SafeCls_2796 = "_-a2G"
 * @identifier _SafeCls_2806 = "_-2e"
 * @identifier _SafeCls_2844 = "_-f1e"
 * @identifier _SafeCls_2846 = "_-Z1e"
 * @identifier _SafeCls_2896 = "_-C1L"
 * @identifier _SafeCls_2927 = "_-82U"
 * @identifier _SafeCls_2940 = "_-42L"
 * @identifier _SafeCls_2968 = "_-41w"
 * @identifier _SafeCls_2986 = "_-Z2T"
 * @identifier _SafeCls_2998 = "_-W2y"
 * @identifier _SafeCls_3051 = "_-e1v"
 * @identifier _SafeCls_3075 = "_-N1e"
 * @identifier _SafeCls_3076 = "_-K2k"
 * @identifier _SafeCls_3086 = "_-4s"
 * @identifier _SafeCls_3104 = "_-du"
 * @identifier _SafeCls_3137 = "_-oi"
 * @identifier _SafeCls_3152 = "_-f1w"
 * @identifier _SafeCls_3157 = "_-419"
 * @identifier _SafeCls_3164 = "_-Zk"
 * @identifier _SafeCls_3181 = "_-d1c"
 * @identifier _SafeCls_3185 = "_-W1u"
 * @identifier _SafeCls_3187 = "_-31N"
 * @identifier _SafeCls_3190 = "_-g1a"
 * @identifier _SafeCls_3196 = "_-41Z"
 * @identifier _SafeCls_3254 = "_-L2u"
 * @identifier _SafeCls_3263 = "_-12r"
 * @identifier _SafeCls_3268 = "_-z1H"
 * @identifier _SafeCls_3416 = "_-Ra"
 * @identifier _SafeCls_3417 = "_-Q1K"
 * @identifier _SafeCls_3442 = "_-h1Y"
 * @identifier _SafeCls_3447 = "_-v1v"
 * @identifier _SafeCls_3486 = "_-Q2b"
 * @identifier _SafeCls_3508 = "_-72U"
 * @identifier _SafeCls_3509 = "_-2F"
 * @identifier _SafeCls_3582 = "_-21b"
 * @identifier _SafeCls_3588 = "_-9U"
 * @identifier _SafeCls_3614 = "_-4B"
 * @identifier _SafeCls_3618 = "_-A18"
 * @identifier _SafeCls_3620 = "_-4Y"
 * @identifier _SafeCls_3622 = "_-i1n"
 * @identifier _SafeCls_3636 = "_-F2H"
 * @identifier _SafeCls_3658 = "_-11w"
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
 * @identifier _SafeCls_3945 = "_-M1s"
 * @identifier _SafeCls_3956 = "_-vL"
 * @identifier _SafeCls_3958 = "_-j1P"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_1960 = "_-ik"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2213 = "_-N22"
 * @identifier _SafePkg_2421 = "_-K2b"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafePkg_2918 = "_-g4"
 */
