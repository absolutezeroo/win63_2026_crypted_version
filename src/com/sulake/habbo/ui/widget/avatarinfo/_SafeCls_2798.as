package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   
   public class _SafeCls_2798
   {
      
      private var _SafeStr_8027:Boolean = false;
      
      private var _canTrade:Boolean = false;
      
      private var _SafeStr_8277:int = 0;
      
      private var _SafeStr_7990:Boolean = false;
      
      private var _SafeStr_8351:Boolean = false;
      
      private var _SafeStr_7713:Boolean = false;
      
      private var _SafeStr_8021:Boolean = false;
      
      private var _SafeStr_8234:Boolean = false;
      
      private var _SafeStr_8101:Boolean = false;
      
      private var _SafeStr_5477:int = 0;
      
      private var _SafeStr_7464:int = 0;
      
      private var _SafeStr_8060:Boolean = false;
      
      private var _SafeStr_7952:Boolean = false;
      
      private var _isGuildRoom:Boolean = false;
      
      private var _SafeStr_7871:int = 0;
      
      private var _SafeStr_7661:int = 0;
      
      private var _SafeStr_8238:int = 0;
      
      private var _SafeStr_8991:Boolean = false;
      
      private var _isAmbassador:Boolean = false;
      
      private var _SafeStr_5421:Boolean = false;
      
      public function _SafeCls_2798()
      {
         super();
      }
      
      public function get isIgnored() : Boolean
      {
         return _SafeStr_8027;
      }
      
      public function get canTrade() : Boolean
      {
         return _canTrade;
      }
      
      public function get canTradeReason() : int
      {
         return _SafeStr_8277;
      }
      
      public function get canBeKicked() : Boolean
      {
         return _SafeStr_7990;
      }
      
      public function get canBeBanned() : Boolean
      {
         return _SafeStr_8351;
      }
      
      public function get canBeAskedAsFriend() : Boolean
      {
         return _SafeStr_8021;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_8234;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_8101;
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_5477;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_7464;
      }
      
      public function get isOwnUser() : Boolean
      {
         return _SafeStr_8060;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_7952;
      }
      
      public function get isGuildRoom() : Boolean
      {
         return _isGuildRoom;
      }
      
      public function get carryItemType() : int
      {
         return _SafeStr_7871;
      }
      
      public function get myRoomControllerLevel() : int
      {
         return _SafeStr_7661;
      }
      
      public function get targetRoomControllerLevel() : int
      {
         return _SafeStr_8238;
      }
      
      public function set isIgnored(param1:Boolean) : void
      {
         _SafeStr_8027 = param1;
      }
      
      public function set canTrade(param1:Boolean) : void
      {
         _canTrade = param1;
      }
      
      public function set canTradeReason(param1:int) : void
      {
         _SafeStr_8277 = param1;
      }
      
      public function set canBeKicked(param1:Boolean) : void
      {
         _SafeStr_7990 = param1;
      }
      
      public function set canBeBanned(param1:Boolean) : void
      {
         _SafeStr_8351 = param1;
      }
      
      public function get canBeMuted() : Boolean
      {
         return _SafeStr_7713;
      }
      
      public function set canBeMuted(param1:Boolean) : void
      {
         _SafeStr_7713 = param1;
      }
      
      public function set canBeAskedAsFriend(param1:Boolean) : void
      {
         _SafeStr_8021 = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_8234 = param1;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_8101 = param1;
      }
      
      public function set respectLeft(param1:int) : void
      {
         _SafeStr_5477 = param1;
      }
      
      public function set respectReplenishesLeft(param1:int) : void
      {
         _SafeStr_7464 = param1;
      }
      
      public function set isOwnUser(param1:Boolean) : void
      {
         _SafeStr_8060 = param1;
      }
      
      public function set allowNameChange(param1:Boolean) : void
      {
         _SafeStr_7952 = param1;
      }
      
      public function set isGuildRoom(param1:Boolean) : void
      {
         _isGuildRoom = param1;
      }
      
      public function set carryItemType(param1:int) : void
      {
         _SafeStr_7871 = param1;
      }
      
      public function set myRoomControllerLevel(param1:int) : void
      {
         _SafeStr_7661 = param1;
      }
      
      public function set targetRoomControllerLevel(param1:int) : void
      {
         _SafeStr_8238 = param1;
      }
      
      public function get isFriend() : Boolean
      {
         return _SafeStr_8991;
      }
      
      public function get isAmbassador() : Boolean
      {
         return _isAmbassador;
      }
      
      public function get isBlocked() : Boolean
      {
         return _SafeStr_5421;
      }
      
      public function populate(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         _SafeStr_8101 = param1.amIAnyRoomController;
         _SafeStr_7661 = param1.myRoomControllerLevel;
         _SafeStr_8234 = param1.amIOwner;
         _SafeStr_8021 = param1.canBeAskedAsFriend;
         _SafeStr_7990 = param1.canBeKicked;
         _SafeStr_8351 = param1.canBeBanned;
         _SafeStr_7713 = param1.canBeMuted;
         _canTrade = param1.canTrade;
         _SafeStr_8277 = param1.canTradeReason;
         _SafeStr_8027 = param1.isIgnored;
         _SafeStr_5477 = param1.respectLeft;
         _SafeStr_7464 = param1.respectReplenishesLeft;
         _SafeStr_8060 = param1.type == "RWUIUE_OWN_USER";
         _SafeStr_7952 = param1.allowNameChange;
         _isGuildRoom = param1.isGuildRoom;
         _SafeStr_8238 = param1.targetRoomControllerLevel;
         _SafeStr_7871 = param1.carryItem;
         _SafeStr_8991 = param1.isFriend;
         _isAmbassador = param1.amIAnAmbassador;
         _SafeStr_5421 = param1.isBlocked;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2798 = "_-V15"
 * @identifier _SafeStr_5421 = "_-B2K"
 * @identifier _SafeStr_5477 = "_-7B"
 * @identifier _SafeStr_7464 = "_-zq"
 * @identifier _SafeStr_7661 = "_-I1o"
 * @identifier _SafeStr_7713 = "_-S1g"
 * @identifier _SafeStr_7871 = "_-Q2"
 * @identifier _SafeStr_7952 = "_-522"
 * @identifier _SafeStr_7990 = "_-Z29"
 * @identifier _SafeStr_8021 = "_-B1X"
 * @identifier _SafeStr_8027 = "_-Ye"
 * @identifier _SafeStr_8060 = "_-U1q"
 * @identifier _SafeStr_8101 = "_-e1X"
 * @identifier _SafeStr_8234 = "_-Z1L"
 * @identifier _SafeStr_8238 = "_-UA"
 * @identifier _SafeStr_8277 = "_-gK"
 * @identifier _SafeStr_8351 = "_-J1x"
 * @identifier _SafeStr_8991 = "_-a1B"
 */
