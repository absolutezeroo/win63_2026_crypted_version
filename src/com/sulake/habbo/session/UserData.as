package com.sulake.habbo.session
{
   public class UserData implements _SafeCls_1826
   {
      
      private var _SafeStr_8884:int = -1;
      
      private var _name:String = "";
      
      private var _SafeStr_4778:int = 0;
      
      private var _SafeStr_5898:String = "";
      
      private var _SafeStr_5551:String = "";
      
      private var _SafeStr_9857:String = "";
      
      private var _achievementScore:int;
      
      private var _SafeStr_7874:int = -1;
      
      private var _SafeStr_9063:int = 0;
      
      private var _SafeStr_8854:String = "";
      
      private var _groupStatus:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_5889:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_9123:int = 0;
      
      private var _SafeStr_8950:int = 0;
      
      private var _SafeStr_9106:Boolean;
      
      private var _SafeStr_8830:Boolean;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_8927:Boolean;
      
      private var _botSkills:Array;
      
      private var _SafeStr_9607:Array;
      
      private var _SafeStr_10010:Boolean;
      
      private var _SafeStr_5421:Boolean = false;
      
      public function UserData(param1:int)
      {
         super();
         _SafeStr_8884 = param1;
      }
      
      public function get roomObjectId() : int
      {
         return _SafeStr_8884;
      }
      
      public function get achievementScore() : int
      {
         return _SafeStr_5421 ? 0 : _achievementScore;
      }
      
      public function set achievementScore(param1:int) : void
      {
         _achievementScore = param1;
      }
      
      public function get badgesRank() : int
      {
         return _SafeStr_5421 ? -1 : _SafeStr_7874;
      }
      
      public function set badgesRank(param1:int) : void
      {
         _SafeStr_7874 = param1;
      }
      
      public function get name() : String
      {
         return _SafeStr_5421 ? "" : _name;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function set type(param1:int) : void
      {
         _SafeStr_4778 = param1;
      }
      
      public function get sex() : String
      {
         return _SafeStr_5421 ? "M" : _SafeStr_5898;
      }
      
      public function set sex(param1:String) : void
      {
         _SafeStr_5898 = param1;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5421 ? "" : _SafeStr_5551;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_5551 = param1;
      }
      
      public function get custom() : String
      {
         return _SafeStr_5421 ? "" : _SafeStr_9857;
      }
      
      public function set custom(param1:String) : void
      {
         _SafeStr_9857 = param1;
      }
      
      public function get webID() : int
      {
         return _SafeStr_9063;
      }
      
      public function set webID(param1:int) : void
      {
         _SafeStr_9063 = param1;
      }
      
      public function get groupID() : String
      {
         return _SafeStr_5421 ? "" : _SafeStr_8854;
      }
      
      public function set groupID(param1:String) : void
      {
         _SafeStr_8854 = param1;
      }
      
      public function get groupName() : String
      {
         return _SafeStr_5421 ? "" : _groupName;
      }
      
      public function set groupName(param1:String) : void
      {
         _groupName = param1;
      }
      
      public function get groupStatus() : int
      {
         return _SafeStr_5421 ? 0 : _groupStatus;
      }
      
      public function set groupStatus(param1:int) : void
      {
         _groupStatus = param1;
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
      
      public function get rarityLevel() : int
      {
         return _SafeStr_8950;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         _SafeStr_8950 = param1;
      }
      
      public function get hasSaddle() : Boolean
      {
         return _SafeStr_9106;
      }
      
      public function set hasSaddle(param1:Boolean) : void
      {
         _SafeStr_9106 = param1;
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_8830;
      }
      
      public function set isRiding(param1:Boolean) : void
      {
         _SafeStr_8830 = param1;
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_8845;
      }
      
      public function set canBreed(param1:Boolean) : void
      {
         _SafeStr_8845 = param1;
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_9210;
      }
      
      public function set canHarvest(param1:Boolean) : void
      {
         _SafeStr_9210 = param1;
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_8875;
      }
      
      public function set canRevive(param1:Boolean) : void
      {
         _SafeStr_8875 = param1;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
      
      public function set hasBreedingPermission(param1:Boolean) : void
      {
         _SafeStr_8927 = param1;
      }
      
      public function get petLevel() : int
      {
         return _SafeStr_9123;
      }
      
      public function set petLevel(param1:int) : void
      {
         _SafeStr_9123 = param1;
      }
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
      
      public function get botSkillData() : Array
      {
         return _SafeStr_9607;
      }
      
      public function set botSkillData(param1:Array) : void
      {
         _SafeStr_9607 = param1;
      }
      
      public function get isModerator() : Boolean
      {
         return _SafeStr_10010;
      }
      
      public function set isModerator(param1:Boolean) : void
      {
         _SafeStr_10010 = param1;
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
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5421 = "_-B2K"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_5898 = "_-Cl"
 * @identifier _SafeStr_7874 = "_-Y2e"
 * @identifier _SafeStr_8830 = "_-V1L"
 * @identifier _SafeStr_8845 = "_-G2P"
 * @identifier _SafeStr_8854 = "_-m6"
 * @identifier _SafeStr_8875 = "_-r1c"
 * @identifier _SafeStr_8884 = "_-k1C"
 * @identifier _SafeStr_8927 = "_-91P"
 * @identifier _SafeStr_8950 = "_-B0"
 * @identifier _SafeStr_9063 = "_-eZ"
 * @identifier _SafeStr_9106 = "_-L1M"
 * @identifier _SafeStr_9123 = "_-22D"
 * @identifier _SafeStr_9210 = "_-l"
 * @identifier _SafeStr_9607 = "_-k1W"
 * @identifier _SafeStr_9857 = "_-a1r"
 * @identifier _SafeStr_10010 = "_-2b"
 */
