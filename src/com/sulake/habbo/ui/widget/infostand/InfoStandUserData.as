package com.sulake.habbo.ui.widget.infostand
{
   import _SafePkg_1731._SafeCls_3300;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   
   public class InfoStandUserData
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _userName:String = "";
      
      private var _badges:Array = [];
      
      private var _selectedBadges:Array = [];
      
      private var _SafeStr_7874:int = -1;
      
      private var _groupId:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_8922:String = "";
      
      private var _SafeStr_5477:int = 0;
      
      private var _SafeStr_7464:int = 0;
      
      private var _SafeStr_9812:int = 0;
      
      private var _SafeStr_8538:int = 0;
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_5665:int = 0;
      
      public function InfoStandUserData()
      {
         super();
      }
      
      public function set userId(param1:int) : void
      {
         _SafeStr_5971 = param1;
      }
      
      public function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public function set badges(param1:Array) : void
      {
         _badges = param1;
      }
      
      public function set selectedBadges(param1:Array) : void
      {
         _selectedBadges = param1 == null ? [] : param1;
      }
      
      public function set badgesRank(param1:int) : void
      {
         _SafeStr_7874 = param1;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function set groupName(param1:String) : void
      {
         _groupName = param1;
      }
      
      public function set groupBadgeId(param1:String) : void
      {
         _SafeStr_8922 = param1;
      }
      
      public function set respectLeft(param1:int) : void
      {
         _SafeStr_5477 = param1;
      }
      
      public function set respectReplenishesLeft(param1:int) : void
      {
         _SafeStr_7464 = param1;
      }
      
      public function set carryItem(param1:int) : void
      {
         _SafeStr_9812 = param1;
      }
      
      public function set userRoomId(param1:int) : void
      {
         _SafeStr_8538 = param1;
      }
      
      public function set type(param1:String) : void
      {
         _SafeStr_4778 = param1;
      }
      
      public function set petRespectLeft(param1:int) : void
      {
         _SafeStr_5665 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get badges() : Array
      {
         return _badges.slice();
      }
      
      public function get selectedBadges() : Array
      {
         return _selectedBadges.slice();
      }
      
      public function get badgesRank() : int
      {
         return _SafeStr_7874;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function get groupBadgeId() : String
      {
         return _SafeStr_8922;
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_5477;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_7464;
      }
      
      public function get carryItem() : int
      {
         return _SafeStr_9812;
      }
      
      public function get userRoomId() : int
      {
         return _SafeStr_8538;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get petRespectLeft() : int
      {
         return _SafeStr_5665;
      }
      
      public function getSelectedBadge(param1:int) : _SafeCls_3300
      {
         for each(var _loc2_ in _selectedBadges)
         {
            if(_loc2_ != null && _loc2_.slotIndex == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getBadgeSlot(param1:String) : int
      {
         for each(var _loc2_ in _selectedBadges)
         {
            if(_loc2_ != null && _loc2_.badgeCode == param1)
            {
               return _loc2_.slotIndex;
            }
         }
         return _badges.indexOf(param1);
      }
      
      public function isBot() : Boolean
      {
         return type == "RWUIUE_BOT";
      }
      
      public function setData(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         userId = param1.webID;
         userName = param1.name;
         badges = param1.badges;
         selectedBadges = param1.selectedBadges;
         badgesRank = param1.badgesRank;
         groupId = param1.groupId;
         groupName = param1.groupName;
         groupBadgeId = param1.groupBadgeId;
         respectLeft = param1.respectLeft;
         respectReplenishesLeft = param1.respectReplenishesLeft;
         carryItem = param1.carryItem;
         userRoomId = param1.userRoomId;
         type = param1.type;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3300 = "_-R23"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5477 = "_-7B"
 * @identifier _SafeStr_5665 = "_-a2E"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7464 = "_-zq"
 * @identifier _SafeStr_7874 = "_-Y2e"
 * @identifier _SafeStr_8538 = "_-UH"
 * @identifier _SafeStr_8922 = "_-71w"
 * @identifier _SafeStr_9812 = "_-mF"
 */
