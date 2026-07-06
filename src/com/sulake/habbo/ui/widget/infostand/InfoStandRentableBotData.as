package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   
   public class InfoStandRentableBotData
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _name:String = "";
      
      private var _badges:Array = [];
      
      private var _SafeStr_9812:int = 0;
      
      private var _SafeStr_8538:int = 0;
      
      private var _SafeStr_8234:Boolean;
      
      private var _SafeStr_8101:Boolean;
      
      private var _botSkills:Array;
      
      public function InfoStandRentableBotData()
      {
         super();
      }
      
      public function set userId(param1:int) : void
      {
         _SafeStr_5971 = param1;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set badges(param1:Array) : void
      {
         _badges = param1;
      }
      
      public function set carryItem(param1:int) : void
      {
         _SafeStr_9812 = param1;
      }
      
      public function set userRoomId(param1:int) : void
      {
         _SafeStr_8538 = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_8234 = param1;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_8101 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get badges() : Array
      {
         return _badges.slice();
      }
      
      public function get carryItem() : int
      {
         return _SafeStr_9812;
      }
      
      public function get userRoomId() : int
      {
         return _SafeStr_8538;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_8234;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_8101;
      }
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
      
      public function setData(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         userId = param1.webID;
         name = param1.name;
         badges = param1.badges;
         carryItem = param1.carryItem;
         userRoomId = param1.userRoomId;
         amIOwner = param1.amIOwner;
         amIAnyRoomController = param1.amIAnyRoomController;
         botSkills = param1.botSkills;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_8101 = "_-e1X"
 * @identifier _SafeStr_8234 = "_-Z1L"
 * @identifier _SafeStr_8538 = "_-UH"
 * @identifier _SafeStr_9812 = "_-mF"
 */
