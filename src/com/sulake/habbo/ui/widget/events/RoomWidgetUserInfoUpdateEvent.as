package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetUserInfoUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const OWN_USER:String = "RWUIUE_OWN_USER";
      
      public static const BOT:String = "RWUIUE_BOT";
      
      public static const PEER:String = "RWUIUE_PEER";
      
      public static const TRADE_REASON_OK:int = 0;
      
      public static const TRADE_REASON_SHUTDOWN:int = 2;
      
      public static const TRADE_REASON_NO_TRADINGROOM:int = 3;
      
      public static const DEFAULT_BOT_BADGE_ID:String = "BOT";
      
      private var _name:String = "";
      
      private var _SafeStr_7860:String = "";
      
      private var _achievementScore:int;
      
      private var _SafeStr_7874:int = -1;
      
      private var _SafeStr_9063:int = 0;
      
      private var _SafeStr_9892:int = 0;
      
      private var _SafeStr_8226:int;
      
      private var _SafeStr_5551:String = "";
      
      private var _badges:Array = [];
      
      private var _selectedBadges:Array = [];
      
      private var _groupId:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_8922:String = "";
      
      private var _SafeStr_9812:int = 0;
      
      private var _SafeStr_8538:int = 0;
      
      private var _isSpectatorMode:Boolean = false;
      
      private var _realName:String = "";
      
      private var _SafeStr_7952:Boolean = false;
      
      private var _SafeStr_8234:Boolean = false;
      
      private var _SafeStr_8101:Boolean = false;
      
      private var _SafeStr_7661:int = 0;
      
      private var _SafeStr_8021:Boolean = false;
      
      private var _SafeStr_7990:Boolean = false;
      
      private var _SafeStr_8351:Boolean = false;
      
      private var _SafeStr_7713:Boolean = false;
      
      private var _SafeStr_5477:int = 0;
      
      private var _SafeStr_7464:int = 0;
      
      private var _SafeStr_8027:Boolean = false;
      
      private var _isGuildRoom:Boolean = false;
      
      private var _canTrade:Boolean = false;
      
      private var _SafeStr_8277:int = 0;
      
      private var _SafeStr_8238:int = 0;
      
      private var _SafeStr_8991:Boolean = false;
      
      private var _isAmbassador:Boolean = false;
      
      private var _SafeStr_5421:Boolean;
      
      public function RoomWidgetUserInfoUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set motto(param1:String) : void
      {
         _SafeStr_7860 = param1;
      }
      
      public function get motto() : String
      {
         return _SafeStr_7860;
      }
      
      public function set achievementScore(param1:int) : void
      {
         _achievementScore = param1;
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
      
      public function set badgesRank(param1:int) : void
      {
         _SafeStr_7874 = param1;
      }
      
      public function get badgesRank() : int
      {
         return _SafeStr_7874;
      }
      
      public function set webID(param1:int) : void
      {
         _SafeStr_9063 = param1;
      }
      
      public function get webID() : int
      {
         return _SafeStr_9063;
      }
      
      public function set xp(param1:int) : void
      {
         _SafeStr_9892 = param1;
      }
      
      public function get xp() : int
      {
         return _SafeStr_9892;
      }
      
      public function set userType(param1:int) : void
      {
         _SafeStr_8226 = param1;
      }
      
      public function get userType() : int
      {
         return _SafeStr_8226;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_5551 = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function set badges(param1:Array) : void
      {
         _badges = param1;
      }
      
      public function get badges() : Array
      {
         return _badges;
      }
      
      public function set selectedBadges(param1:Array) : void
      {
         _selectedBadges = param1 == null ? [] : param1;
      }
      
      public function get selectedBadges() : Array
      {
         return _selectedBadges;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function set groupName(param1:String) : void
      {
         _groupName = param1;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function set groupBadgeId(param1:String) : void
      {
         _SafeStr_8922 = param1;
      }
      
      public function get groupBadgeId() : String
      {
         return _SafeStr_8922;
      }
      
      public function set canBeAskedAsFriend(param1:Boolean) : void
      {
         _SafeStr_8021 = param1;
      }
      
      public function get canBeAskedAsFriend() : Boolean
      {
         return _SafeStr_8021;
      }
      
      public function set respectLeft(param1:int) : void
      {
         _SafeStr_5477 = param1;
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_5477;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_7464;
      }
      
      public function set respectReplenishesLeft(param1:int) : void
      {
         _SafeStr_7464 = param1;
      }
      
      public function set isIgnored(param1:Boolean) : void
      {
         _SafeStr_8027 = param1;
      }
      
      public function get isIgnored() : Boolean
      {
         return _SafeStr_8027;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_8234 = param1;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_8234;
      }
      
      public function set isGuildRoom(param1:Boolean) : void
      {
         _isGuildRoom = param1;
      }
      
      public function get isGuildRoom() : Boolean
      {
         return _isGuildRoom;
      }
      
      public function set myRoomControllerLevel(param1:int) : void
      {
         _SafeStr_7661 = param1;
      }
      
      public function get myRoomControllerLevel() : int
      {
         return _SafeStr_7661;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_8101 = param1;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_8101;
      }
      
      public function set canTrade(param1:Boolean) : void
      {
         _canTrade = param1;
      }
      
      public function get canTrade() : Boolean
      {
         return _canTrade;
      }
      
      public function set canTradeReason(param1:int) : void
      {
         _SafeStr_8277 = param1;
      }
      
      public function get canTradeReason() : int
      {
         return _SafeStr_8277;
      }
      
      public function set canBeKicked(param1:Boolean) : void
      {
         _SafeStr_7990 = param1;
      }
      
      public function get canBeKicked() : Boolean
      {
         return _SafeStr_7990;
      }
      
      public function set canBeBanned(param1:Boolean) : void
      {
         _SafeStr_8351 = param1;
      }
      
      public function get canBeBanned() : Boolean
      {
         return _SafeStr_8351;
      }
      
      public function get canBeMuted() : Boolean
      {
         return _SafeStr_7713;
      }
      
      public function set canBeMuted(param1:Boolean) : void
      {
         _SafeStr_7713 = param1;
      }
      
      public function set targetRoomControllerLevel(param1:int) : void
      {
         _SafeStr_8238 = param1;
      }
      
      public function get targetRoomControllerLevel() : int
      {
         return _SafeStr_8238;
      }
      
      public function set carryItem(param1:int) : void
      {
         _SafeStr_9812 = param1;
      }
      
      public function get carryItem() : int
      {
         return _SafeStr_9812;
      }
      
      public function set userRoomId(param1:int) : void
      {
         _SafeStr_8538 = param1;
      }
      
      public function get userRoomId() : int
      {
         return _SafeStr_8538;
      }
      
      public function set isSpectatorMode(param1:Boolean) : void
      {
         _isSpectatorMode = param1;
      }
      
      public function get isSpectatorMode() : Boolean
      {
         return _isSpectatorMode;
      }
      
      public function set realName(param1:String) : void
      {
         _realName = param1;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function set allowNameChange(param1:Boolean) : void
      {
         _SafeStr_7952 = param1;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_7952;
      }
      
      public function get isFriend() : Boolean
      {
         return _SafeStr_8991;
      }
      
      public function set isFriend(param1:Boolean) : void
      {
         _SafeStr_8991 = param1;
      }
      
      public function get amIAnAmbassador() : Boolean
      {
         return _isAmbassador;
      }
      
      public function set amIAnAmbassador(param1:Boolean) : void
      {
         _isAmbassador = param1;
      }
      
      public function get isBlocked() : Boolean
      {
         return _SafeStr_5421;
      }
      
      public function set isBlocked(param1:Boolean) : void
      {
         _SafeStr_5421 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5421 = "_-B2K"
 * @identifier _SafeStr_5477 = "_-7B"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_7464 = "_-zq"
 * @identifier _SafeStr_7661 = "_-I1o"
 * @identifier _SafeStr_7713 = "_-S1g"
 * @identifier _SafeStr_7860 = "_-i6"
 * @identifier _SafeStr_7874 = "_-Y2e"
 * @identifier _SafeStr_7952 = "_-522"
 * @identifier _SafeStr_7990 = "_-Z29"
 * @identifier _SafeStr_8021 = "_-B1X"
 * @identifier _SafeStr_8027 = "_-Ye"
 * @identifier _SafeStr_8101 = "_-e1X"
 * @identifier _SafeStr_8226 = "_-v1w"
 * @identifier _SafeStr_8234 = "_-Z1L"
 * @identifier _SafeStr_8238 = "_-UA"
 * @identifier _SafeStr_8277 = "_-gK"
 * @identifier _SafeStr_8351 = "_-J1x"
 * @identifier _SafeStr_8538 = "_-UH"
 * @identifier _SafeStr_8922 = "_-71w"
 * @identifier _SafeStr_8991 = "_-a1B"
 * @identifier _SafeStr_9063 = "_-eZ"
 * @identifier _SafeStr_9812 = "_-mF"
 * @identifier _SafeStr_9892 = "_-X2O"
 */
