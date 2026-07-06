package com.sulake.habbo.friendlist.domain
{
   import _SafePkg_1755.*;
   import _SafePkg_1764.*;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.friendlist.Util;
   import com.sulake.habbo.friendlist._SafeCls_2269;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import flash.display.BitmapData;
   import flash.utils.Dictionary;
   
   public class FriendCategories
   {
      
      private static const STOP_SORTING_FRIENDLIST:int = 200;
      
      private var _SafeStr_5299:_SafeCls_1966;
      
      private var _categories:Array = [];
      
      private var _SafeStr_6245:Dictionary = new Dictionary();
      
      public function FriendCategories(param1:_SafeCls_1966)
      {
         super();
         _SafeStr_5299 = param1;
      }
      
      public function addFriend(param1:Friend) : FriendCategory
      {
         var _loc2_:int = param1.online ? param1.categoryId : -1;
         var _loc3_:FriendCategory = findCategory(_loc2_);
         if(_loc3_ != null)
         {
            _loc3_.addFriend(param1);
            _SafeStr_6245[param1.id] = param1;
            return _loc3_;
         }
         _SafeCls_51.log("No category " + _loc2_ + " found for friend " + param1.id + ". Ignoring");
         return null;
      }
      
      public function sort(param1:Boolean = false) : void
      {
         for each(var _loc2_ in _categories)
         {
            if(!param1 || _loc2_.friends.length < 200)
            {
               _loc2_.sort();
            }
         }
      }
      
      public function getSelectedFriends() : Array
      {
         var _loc1_:Array = [];
         for each(var _loc2_ in _categories)
         {
            _loc2_.getSelectedFriends(_loc1_);
         }
         return _loc1_;
      }
      
      public function getSelectedFriend() : Friend
      {
         var _loc1_:Array = getSelectedFriends();
         return _loc1_.length == 1 ? _loc1_[0] : null;
      }
      
      public function getAllFriends() : Dictionary
      {
         return _SafeStr_6245;
      }
      
      public function getFriendCount(param1:Boolean, param2:Boolean = false) : int
      {
         var _loc3_:int = 0;
         for each(var _loc4_ in _categories)
         {
            _loc3_ += _loc4_.getFriendCount(param1,param2);
         }
         return _loc3_;
      }
      
      public function getCategories() : Array
      {
         return _categories;
      }
      
      public function addCategory(param1:FriendCategory) : void
      {
         _categories.push(param1);
      }
      
      public function findFriend(param1:int) : Friend
      {
         return _SafeStr_6245[param1];
      }
      
      public function findCategory(param1:int) : FriendCategory
      {
         for each(var _loc2_ in _categories)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function onFriendListUpdate(param1:IMessageEvent) : void
      {
         var _loc5_:Friend = null;
         var _loc8_:Boolean = false;
         var _loc3_:Friend = null;
         var _loc2_:_SafeCls_2817 = (param1 as _SafeCls_1877).getParser();
         updateCategories(_loc2_.cats);
         for each(var _loc4_ in _loc2_.removedFriendIds)
         {
            removeFriend(_loc4_,true);
         }
         for each(var _loc7_ in _loc2_.updatedFriends)
         {
            _SafeCls_51.log("Got UPDATE: " + _loc7_.id + ", " + _loc7_.online + ", " + _loc7_.name + ", " + _loc7_.followingAllowed);
            _SafeStr_5299.messenger.setFollowingAllowed(_loc7_.id,_loc7_.followingAllowed && _loc7_.online);
            _loc8_ = isFriendOnline(_loc7_.id);
            if(_loc8_ && !_loc7_.online)
            {
               _SafeStr_5299.messenger.setOnlineStatus(_loc7_.id,_loc7_.online);
            }
            if(!_loc8_ && _loc7_.online)
            {
               _SafeStr_5299.messenger.setOnlineStatus(_loc7_.id,_loc7_.online);
               _SafeStr_5299.view.setNewMessageArrived();
            }
            _loc3_ = removeFriend(_loc7_.id,true);
            _loc5_ = new Friend(_loc7_);
            _loc5_.selected = _loc3_?.selected;
            addFriend(_loc5_);
            if(_loc3_ != null && !_loc3_.online && _loc5_.online)
            {
               notifyFriendOnline(_loc5_);
            }
         }
         for each(var _loc6_ in _loc2_.addedFriends)
         {
            _loc5_ = new Friend(_loc6_);
            _SafeCls_51.log("Got INSERT: " + _loc6_.id + ", " + _loc6_.name);
            removeFriend(_loc6_.id,true);
            addFriend(_loc5_);
         }
         sort(true);
         this._SafeStr_5299.view.refreshList();
      }
      
      internal function notifyFriendOnline(param1:Friend, param2:_SafeCls_1793 = null) : void
      {
         var _loc4_:FriendOnlineImageListener = null;
         if(!(_SafeStr_5299.messenger as _SafeCls_50).getBoolean("friend_online_indicator.enabled"))
         {
            return;
         }
         var _loc3_:BitmapData = null;
         if(param2 == null)
         {
            _loc4_ = new FriendOnlineImageListener(param1,this);
            param2 = _SafeStr_5299.avatarManager.createAvatarImage(param1.figure,"h",null,_loc4_);
         }
         if(param2 == null || param2.isPlaceholder())
         {
            if(param2 != null)
            {
               param2.dispose();
            }
            return;
         }
         _loc3_ = HabboFaceFocuser.focusUserFace(param2,"head",2,1);
         _loc3_ = HabboFaceFocuser.cutCircleFromBitmap(_loc3_,22);
         param2.dispose();
         var _loc5_:String = _SafeStr_5299.localizations.getLocalizationWithParams("notifications.friend_online","","name",param1.name);
         _SafeStr_5299.notifications.addItemWithBitmap(_loc5_,"friendonline",_loc3_,"messenger/" + param1.id);
      }
      
      private function updateCategories(param1:Array) : void
      {
         var _loc3_:FriendCategory = null;
         flushReceivedStatus();
         findCategory(-1).received = true;
         findCategory(0).received = true;
         for each(var _loc4_ in param1)
         {
            _loc3_ = findCategory(_loc4_.id);
            if(_loc3_ != null)
            {
               _loc3_.received = true;
               if(_loc3_.name != _loc4_.name)
               {
                  _loc3_.name = _loc4_.name;
               }
            }
         }
         for each(var _loc2_ in getCategoriesNotReceived())
         {
            if(_loc2_.friends.length <= 0)
            {
               Util.remove(_categories,_loc2_);
               _loc2_.dispose();
            }
         }
      }
      
      private function removeFriend(param1:int, param2:Boolean) : Friend
      {
         if(param2)
         {
            _SafeStr_6245[param1] = null;
         }
         var _loc4_:Friend = null;
         for each(var _loc3_ in _categories)
         {
            _loc4_ = _loc3_.removeFriend(param1);
            if(_loc4_ != null)
            {
               if(param2)
               {
                  _loc4_.dispose();
               }
            }
         }
         return _loc4_;
      }
      
      private function flushReceivedStatus() : void
      {
         for each(var _loc1_ in _categories)
         {
            _loc1_.received = false;
         }
      }
      
      private function getCategoriesNotReceived() : Array
      {
         var _loc1_:Array = [];
         for each(var _loc2_ in _categories)
         {
            if(!_loc2_.received)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      private function isFriendOnline(param1:int) : Boolean
      {
         var _loc2_:Friend = findFriend(param1);
         return _loc2_?.online;
      }
      
      public function getFriendNames() : Array
      {
         if(_SafeStr_6245 == null)
         {
            return [];
         }
         var _loc1_:Array = [];
         for each(var _loc2_ in _SafeStr_6245)
         {
            if(_loc2_ != null)
            {
               _loc1_.push(_loc2_.name);
            }
         }
         return _loc1_;
      }
      
      public function get view() : _SafeCls_2269
      {
         return this._SafeStr_5299.view;
      }
      
      public function get deps() : _SafeCls_1966
      {
         return _SafeStr_5299;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1877 = "_-9v"
 * @identifier _SafeCls_1966 = "_-ZZ"
 * @identifier _SafeCls_2269 = "_-FW"
 * @identifier _SafeCls_2817 = "_-O1b"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_5299 = "_-q18"
 * @identifier _SafeStr_6245 = "_-7a"
 */
