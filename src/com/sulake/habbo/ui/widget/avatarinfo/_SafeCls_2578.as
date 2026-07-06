package com.sulake.habbo.ui.widget.avatarinfo
{
   import _SafePkg_2401._SafeCls_4258;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   
   public class _SafeCls_2578
   {
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_8027:Boolean = false;
      
      private var _SafeStr_8234:Boolean = false;
      
      private var _SafeStr_8101:Boolean = false;
      
      private var _SafeStr_7871:int = 0;
      
      private var _botSkills:Array;
      
      private var _SafeStr_6153:Array = new Array(0);
      
      private var _name:String;
      
      public function _SafeCls_2578()
      {
         super();
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function set roomIndex(param1:int) : void
      {
         _SafeStr_7722 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get isIgnored() : Boolean
      {
         return _SafeStr_8027;
      }
      
      public function get amIOwner() : Boolean
      {
         return _SafeStr_8234;
      }
      
      public function get amIAnyRoomController() : Boolean
      {
         return _SafeStr_8101;
      }
      
      public function get carryItemType() : int
      {
         return _SafeStr_7871;
      }
      
      public function set isIgnored(param1:Boolean) : void
      {
         _SafeStr_8027 = param1;
      }
      
      public function set amIOwner(param1:Boolean) : void
      {
         _SafeStr_8234 = param1;
      }
      
      public function set amIAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_8101 = param1;
      }
      
      public function set carryItemType(param1:int) : void
      {
         _SafeStr_7871 = param1;
      }
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
      
      public function get botSkillsWithCommands() : Array
      {
         return _SafeStr_6153;
      }
      
      public function set botSkillsWithCommands(param1:Array) : void
      {
         _SafeStr_6153 = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function populate(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         if(param1.webID != id)
         {
            _SafeStr_6153 = new Array(0);
         }
         id = param1.webID;
         roomIndex = param1.userRoomId;
         amIOwner = param1.amIOwner;
         amIAnyRoomController = param1.amIAnyRoomController;
         carryItemType = param1.carryItem;
         botSkills = param1.botSkills;
         _name = param1.name;
      }
      
      public function cloneAndSetSkillsWithCommands(param1:Array) : void
      {
         _botSkills = [];
         for each(var _loc2_ in param1)
         {
            botSkills.push(_loc2_.id);
         }
         _SafeStr_6153 = param1.concat();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2578 = "_-D2C"
 * @identifier _SafeCls_4258 = "_-22x"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6153 = "_-D1G"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7871 = "_-Q2"
 * @identifier _SafeStr_8027 = "_-Ye"
 * @identifier _SafeStr_8101 = "_-e1X"
 * @identifier _SafeStr_8234 = "_-Z1L"
 */
