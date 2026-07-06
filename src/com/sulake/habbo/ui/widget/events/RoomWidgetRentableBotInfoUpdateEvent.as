package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRentableBotInfoUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const RENTABLE_BOT:String = "RWRBIUE_RENTABLE_BOT";
      
      public static const DEFAULT_BOT_BADGE_ID:String = "RENTABLE_BOT";
      
      private var _name:String = "";
      
      private var _SafeStr_7860:String = "";
      
      private var _SafeStr_9063:int = 0;
      
      private var _SafeStr_5551:String = "";
      
      private var _badges:Array = [];
      
      private var _SafeStr_9812:int = 0;
      
      private var _SafeStr_8538:int = 0;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_8234:Boolean = false;
      
      private var _SafeStr_8101:Boolean = false;
      
      private var _SafeStr_7661:int = 0;
      
      private var _botSkills:Array;
      
      public function RoomWidgetRentableBotInfoUpdateEvent(param1:Boolean = false, param2:Boolean = false)
      {
         super("RWRBIUE_RENTABLE_BOT",param1,param2);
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
      
      public function set webID(param1:int) : void
      {
         _SafeStr_9063 = param1;
      }
      
      public function get webID() : int
      {
         return _SafeStr_9063;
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
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_5889 = param1;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_8234 = param1;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_8234;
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
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_7661 = "_-I1o"
 * @identifier _SafeStr_7860 = "_-i6"
 * @identifier _SafeStr_8101 = "_-e1X"
 * @identifier _SafeStr_8234 = "_-Z1L"
 * @identifier _SafeStr_8538 = "_-UH"
 * @identifier _SafeStr_9063 = "_-eZ"
 * @identifier _SafeStr_9812 = "_-mF"
 */
