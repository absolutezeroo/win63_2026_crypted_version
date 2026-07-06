package com.sulake.habbo.navigator.domain
{
   import _SafePkg_2008.*;
   import _SafePkg_2184._SafeCls_2183;
   import _SafePkg_2064.*;
   import com.sulake.habbo.navigator.*;
   import com.sulake.habbo.navigator.roomsettings._SafeCls_3514;
   import flash.utils.Dictionary;
   
   public class NavigatorData
   {
      
      private static const MAX_HISTORY_LENGTH:int = 10;
      
      private var _navigator:HabboNavigator;
      
      private var _lastMsg:_SafeCls_2502;
      
      private var _SafeStr_6065:_SafeCls_3687;
      
      private var _SafeStr_9954:Boolean;
      
      private var _SafeStr_8043:Boolean;
      
      private var _SafeStr_6003:Boolean;
      
      private var _SafeStr_4551:int;
      
      private var _SafeStr_7521:int;
      
      private var _enteredGuestRoom:_SafeCls_2172;
      
      private var _SafeStr_9006:Boolean;
      
      private var _SafeStr_9953:int;
      
      private var _hotRoomPopupOpen:Boolean;
      
      private var _SafeStr_7656:int;
      
      private var _SafeStr_10106:Boolean;
      
      private var _allCategories:Array = [];
      
      private var _visibleCategories:Array = [];
      
      private var _allEventCategories:Array = [];
      
      private var _visibleEventCategories:Array = [];
      
      private var _favouriteLimit:int;
      
      private var _SafeStr_7657:int;
      
      private var _SafeStr_6832:Dictionary = new Dictionary();
      
      private var _SafeStr_5702:Boolean;
      
      private var _SafeStr_9705:int;
      
      private var _SafeStr_9105:Boolean;
      
      private var _SafeStr_9108:Boolean;
      
      private var _SafeStr_9115:int = 0;
      
      private var _SafeStr_8340:_SafeCls_3928;
      
      private var _promotedRooms:_SafeCls_2503;
      
      private var _friendList:_SafeCls_3514 = new _SafeCls_3514();
      
      private var _SafeStr_7941:RoomSessionTags;
      
      private var _SafeStr_9826:_SafeCls_2307;
      
      public function NavigatorData(param1:HabboNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function get canAddFavourite() : Boolean
      {
         return _enteredGuestRoom != null && !_SafeStr_6003;
      }
      
      public function get canEditRoomSettings() : Boolean
      {
         return _enteredGuestRoom != null && (_SafeStr_6003 || _navigator.sessionData.hasSecurity(5));
      }
      
      public function onRoomEnter(param1:_SafeCls_2183) : void
      {
         _enteredGuestRoom = null;
         _SafeStr_6003 = false;
         _SafeStr_6003 = param1.owner;
         _SafeStr_4551 = param1.guestRoomId;
      }
      
      public function onRoomExit() : void
      {
         if(_SafeStr_6065 != null)
         {
            _SafeStr_6065.dispose();
            _SafeStr_6065 = null;
         }
         if(_enteredGuestRoom != null)
         {
            _enteredGuestRoom.dispose();
            _enteredGuestRoom = null;
         }
         _SafeStr_6003 = false;
      }
      
      public function set enteredRoom(param1:_SafeCls_2172) : void
      {
         if(_enteredGuestRoom != null)
         {
            _enteredGuestRoom.dispose();
         }
         _enteredGuestRoom = param1;
      }
      
      public function set roomEventData(param1:_SafeCls_3687) : void
      {
         if(_SafeStr_6065 != null)
         {
            _SafeStr_6065.dispose();
         }
         _SafeStr_6065 = param1;
      }
      
      public function get popularTagsArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_3958 != null;
      }
      
      public function get guestRoomSearchArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_3104 != null;
      }
      
      public function get officialRoomsArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_3747 != null;
      }
      
      public function get categoriesWithUserCountArrived() : Boolean
      {
         return _lastMsg != null && _lastMsg as _SafeCls_3603 != null;
      }
      
      public function set guestRoomSearchResults(param1:_SafeCls_3104) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_8340 = param1.ad;
         _SafeStr_5702 = false;
      }
      
      public function set popularTags(param1:_SafeCls_3958) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_5702 = false;
      }
      
      public function set officialRooms(param1:_SafeCls_3747) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_5702 = false;
      }
      
      public function set categoriesWithVisitorData(param1:_SafeCls_3603) : void
      {
         disposeCurrentMsg();
         _lastMsg = param1;
         _SafeStr_5702 = false;
      }
      
      private function disposeCurrentMsg() : void
      {
         if(_lastMsg == null)
         {
            return;
         }
         _lastMsg.dispose();
         _lastMsg = null;
      }
      
      public function set adRoom(param1:_SafeCls_3928) : void
      {
         _SafeStr_8340 = param1;
      }
      
      public function set promotedRooms(param1:_SafeCls_2503) : void
      {
         _promotedRooms = param1;
      }
      
      public function get adRoom() : _SafeCls_3928
      {
         return _SafeStr_8340;
      }
      
      public function get guestRoomSearchResults() : _SafeCls_3104
      {
         return _lastMsg as _SafeCls_3104;
      }
      
      public function get popularTags() : _SafeCls_3958
      {
         return _lastMsg as _SafeCls_3958;
      }
      
      public function get officialRooms() : _SafeCls_3747
      {
         return _lastMsg as _SafeCls_3747;
      }
      
      public function get categoriesWithVisitorData() : _SafeCls_3603
      {
         return _lastMsg as _SafeCls_3603;
      }
      
      public function get promotedRooms() : _SafeCls_2503
      {
         return _promotedRooms;
      }
      
      public function get roomEventData() : _SafeCls_3687
      {
         return _SafeStr_6065;
      }
      
      public function get avatarId() : int
      {
         return _SafeStr_7521;
      }
      
      public function get eventMod() : Boolean
      {
         return _SafeStr_9954;
      }
      
      public function get roomPicker() : Boolean
      {
         return _SafeStr_8043;
      }
      
      public function get currentRoomOwner() : Boolean
      {
         return _SafeStr_6003;
      }
      
      public function get enteredGuestRoom() : _SafeCls_2172
      {
         return _enteredGuestRoom;
      }
      
      public function get hcMember() : Boolean
      {
         return _SafeStr_9006;
      }
      
      public function get createdFlatId() : int
      {
         return _SafeStr_9953;
      }
      
      public function get homeRoomId() : int
      {
         return _SafeStr_7656;
      }
      
      public function get hotRoomPopupOpen() : Boolean
      {
         return _hotRoomPopupOpen;
      }
      
      public function get currentRoomRating() : int
      {
         return _SafeStr_9705;
      }
      
      public function get canRate() : Boolean
      {
         return _SafeStr_9105;
      }
      
      public function get settingsReceived() : Boolean
      {
         return _SafeStr_10106;
      }
      
      public function get adIndex() : int
      {
         return _SafeStr_9115;
      }
      
      public function get currentRoomIsStaffPick() : Boolean
      {
         return _SafeStr_9108;
      }
      
      public function get currentRoomId() : int
      {
         return _SafeStr_4551;
      }
      
      public function set avatarId(param1:int) : void
      {
         _SafeStr_7521 = param1;
      }
      
      public function set createdFlatId(param1:int) : void
      {
         _SafeStr_9953 = param1;
      }
      
      public function set hcMember(param1:Boolean) : void
      {
         _SafeStr_9006 = param1;
      }
      
      public function set eventMod(param1:Boolean) : void
      {
         _SafeStr_9954 = param1;
      }
      
      public function set roomPicker(param1:Boolean) : void
      {
         _SafeStr_8043 = param1;
      }
      
      public function set hotRoomPopupOpen(param1:Boolean) : void
      {
         _hotRoomPopupOpen = param1;
      }
      
      public function set homeRoomId(param1:int) : void
      {
         _SafeStr_7656 = param1;
      }
      
      public function set currentRoomRating(param1:int) : void
      {
         _SafeStr_9705 = param1;
      }
      
      public function set canRate(param1:Boolean) : void
      {
         _SafeStr_9105 = param1;
      }
      
      public function set settingsReceived(param1:Boolean) : void
      {
         _SafeStr_10106 = param1;
      }
      
      public function set adIndex(param1:int) : void
      {
         _SafeStr_9115 = param1;
      }
      
      public function set currentRoomIsStaffPick(param1:Boolean) : void
      {
         _SafeStr_9108 = param1;
      }
      
      public function set categories(param1:Array) : void
      {
         _allCategories = param1;
         _visibleCategories = [];
         for each(var _loc2_ in _allCategories)
         {
            if(_loc2_.visible)
            {
               _visibleCategories.push(_loc2_);
            }
         }
      }
      
      public function get allCategories() : Array
      {
         return _allCategories;
      }
      
      public function get visibleCategories() : Array
      {
         return _visibleCategories;
      }
      
      public function getCategoryById(param1:int) : _SafeCls_3308
      {
         for each(var _loc2_ in _allCategories)
         {
            if(_loc2_.nodeId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function set eventCategories(param1:Array) : void
      {
         _allEventCategories = param1;
         _visibleEventCategories = [];
         for each(var _loc2_ in _allEventCategories)
         {
            if(_loc2_.visible)
            {
               _visibleEventCategories.push(_loc2_);
            }
         }
      }
      
      public function get allEventCategories() : Array
      {
         return _allEventCategories;
      }
      
      public function get visibleEventCategories() : Array
      {
         return _visibleEventCategories;
      }
      
      public function getEventCategoryById(param1:int) : _SafeCls_3333
      {
         for each(var _loc2_ in _allCategories)
         {
            if(_loc2_.categoryId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function onFavourites(param1:_SafeCls_3614) : void
      {
         this._favouriteLimit = param1.limit;
         this._SafeStr_7657 = param1.favouriteRoomIds.length;
         this._SafeStr_6832 = new Dictionary();
         for each(var _loc2_ in param1.favouriteRoomIds)
         {
            this._SafeStr_6832[_loc2_] = "yes";
         }
      }
      
      public function favouriteChanged(param1:int, param2:Boolean) : void
      {
         _SafeStr_6832[param1] = param2 ? "yes" : null;
         _SafeStr_7657 += param2 ? 1 : -1;
      }
      
      public function isCurrentRoomFavourite() : Boolean
      {
         var _loc1_:int = _enteredGuestRoom.flatId;
         return _SafeStr_6832[_loc1_] != null;
      }
      
      public function isCurrentRoomHome() : Boolean
      {
         if(_enteredGuestRoom == null)
         {
            return false;
         }
         var _loc1_:int = _enteredGuestRoom.flatId;
         return this._SafeStr_7656 == _loc1_;
      }
      
      public function isRoomFavourite(param1:int) : Boolean
      {
         return _SafeStr_6832[param1] != null;
      }
      
      public function isFavouritesFull() : Boolean
      {
         return _SafeStr_7657 >= _favouriteLimit;
      }
      
      public function isRoomHome(param1:int) : Boolean
      {
         return param1 == _SafeStr_7656;
      }
      
      public function startLoading() : void
      {
         this._SafeStr_5702 = true;
      }
      
      public function isLoading() : Boolean
      {
         return this._SafeStr_5702;
      }
      
      public function get friendList() : _SafeCls_3514
      {
         return _friendList;
      }
      
      public function getAndResetSessionTags() : RoomSessionTags
      {
         var _loc1_:RoomSessionTags = _SafeStr_7941;
         _SafeStr_7941 = null;
         return _loc1_;
      }
      
      public function set roomSessionTags(param1:RoomSessionTags) : void
      {
         _SafeStr_7941 = param1;
      }
      
      public function get competitionRoomsData() : _SafeCls_2307
      {
         return _SafeStr_9826;
      }
      
      public function set competitionRoomsData(param1:_SafeCls_2307) : void
      {
         _SafeStr_9826 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2183 = "_-oL"
 * @identifier _SafeCls_2307 = "_-G2W"
 * @identifier _SafeCls_2502 = "_-52T"
 * @identifier _SafeCls_2503 = "_-b1k"
 * @identifier _SafeCls_3104 = "_-du"
 * @identifier _SafeCls_3308 = "_-P2p"
 * @identifier _SafeCls_3333 = "_-G2F"
 * @identifier _SafeCls_3514 = "_-2P"
 * @identifier _SafeCls_3603 = "_-32j"
 * @identifier _SafeCls_3614 = "_-4B"
 * @identifier _SafeCls_3687 = "_-G16"
 * @identifier _SafeCls_3747 = "_-11s"
 * @identifier _SafeCls_3928 = "_-J2b"
 * @identifier _SafeCls_3958 = "_-j1P"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4551 = "_-51r"
 * @identifier _SafeStr_5702 = "_-T1k"
 * @identifier _SafeStr_6003 = "_-315"
 * @identifier _SafeStr_6065 = "_-e18"
 * @identifier _SafeStr_6832 = "_-u"
 * @identifier _SafeStr_7521 = "_-x1q"
 * @identifier _SafeStr_7656 = "_-Z1n"
 * @identifier _SafeStr_7657 = "_-O"
 * @identifier _SafeStr_7941 = "_-U1g"
 * @identifier _SafeStr_8043 = "_-V22"
 * @identifier _SafeStr_8340 = "_-P2G"
 * @identifier _SafeStr_9006 = "_-H19"
 * @identifier _SafeStr_9105 = "_-61E"
 * @identifier _SafeStr_9108 = "_-WE"
 * @identifier _SafeStr_9115 = "_-8j"
 * @identifier _SafeStr_9705 = "_-Y2z"
 * @identifier _SafeStr_9826 = "_-ee"
 * @identifier _SafeStr_9953 = "_-Ji"
 * @identifier _SafeStr_9954 = "_-WP"
 * @identifier _SafeStr_10106 = "_-RO"
 */
