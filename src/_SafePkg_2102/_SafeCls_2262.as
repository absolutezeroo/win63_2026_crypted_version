package _SafePkg_2102
{
   [SecureSWF(rename="true")]
   public class _SafeCls_2262
   {
      
      public static const _SafeStr_11230:String = "M";
      
      public static const _SafeStr_10706:String = "F";
      
      private var _SafeStr_7722:int = 0;
      
      private var _SafeStr_4555:Number = 0;
      
      private var _SafeStr_4557:Number = 0;
      
      private var _SafeStr_4713:Number = 0;
      
      private var _SafeStr_5422:int = 0;
      
      private var _name:String = "";
      
      private var _SafeStr_8226:int = 0;
      
      private var _SafeStr_5898:String = "";
      
      private var _SafeStr_5551:String = "";
      
      private var _SafeStr_9857:String = "";
      
      private var _achievementScore:int;
      
      private var _SafeStr_7874:int = -1;
      
      private var _SafeStr_9063:int = 0;
      
      private var _SafeStr_8854:String = "";
      
      private var _groupStatus:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_7909:String = "";
      
      private var _SafeStr_5889:int = 0;
      
      private var _ownerName:String;
      
      private var _SafeStr_8950:int;
      
      private var _SafeStr_9106:Boolean;
      
      private var _SafeStr_8830:Boolean;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_8927:Boolean;
      
      private var _SafeStr_9123:int = 0;
      
      private var _SafeStr_9367:String = "";
      
      private var _botSkills:Array;
      
      private var _SafeStr_10010:Boolean;
      
      private var _SafeStr_4662:Boolean = false;
      
      public function _SafeCls_2262(param1:int)
      {
         super();
         _SafeStr_7722 = param1;
      }
      
      public function setReadOnly() : void
      {
         _SafeStr_4662 = true;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get x() : Number
      {
         return _SafeStr_4555;
      }
      
      public function set x(param1:Number) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4555 = param1;
         }
      }
      
      public function get y() : Number
      {
         return _SafeStr_4557;
      }
      
      public function set y(param1:Number) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4557 = param1;
         }
      }
      
      public function get z() : Number
      {
         return _SafeStr_4713;
      }
      
      public function set z(param1:Number) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4713 = param1;
         }
      }
      
      public function get dir() : int
      {
         return _SafeStr_5422;
      }
      
      public function set dir(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_5422 = param1;
         }
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set name(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _name = param1;
         }
      }
      
      public function get userType() : int
      {
         return _SafeStr_8226;
      }
      
      public function set userType(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8226 = param1;
         }
      }
      
      public function get sex() : String
      {
         return _SafeStr_5898;
      }
      
      public function set sex(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_5898 = param1;
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function set figure(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_5551 = param1;
         }
      }
      
      public function get custom() : String
      {
         return _SafeStr_9857;
      }
      
      public function set custom(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_9857 = param1;
         }
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
      
      public function set achievementScore(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _achievementScore = param1;
         }
      }
      
      public function get badgesRank() : int
      {
         return _SafeStr_7874;
      }
      
      public function set badgesRank(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_7874 = param1;
         }
      }
      
      public function get webID() : int
      {
         return _SafeStr_9063;
      }
      
      public function set webID(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_9063 = param1;
         }
      }
      
      public function get groupID() : String
      {
         return _SafeStr_8854;
      }
      
      public function set groupID(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8854 = param1;
         }
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function set groupName(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _groupName = param1;
         }
      }
      
      public function get groupStatus() : int
      {
         return _groupStatus;
      }
      
      public function set groupStatus(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _groupStatus = param1;
         }
      }
      
      public function get subType() : String
      {
         return _SafeStr_7909;
      }
      
      public function set subType(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_7909 = param1;
         }
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function set ownerId(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_5889 = param1;
         }
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function set ownerName(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _ownerName = param1;
         }
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_8950;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8950 = param1;
         }
      }
      
      public function get hasSaddle() : Boolean
      {
         return _SafeStr_9106;
      }
      
      public function set hasSaddle(param1:Boolean) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_9106 = param1;
         }
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_8830;
      }
      
      public function set isRiding(param1:Boolean) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8830 = param1;
         }
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_8845;
      }
      
      public function set canBreed(param1:Boolean) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8845 = param1;
         }
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_9210;
      }
      
      public function set canHarvest(param1:Boolean) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_9210 = param1;
         }
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_8875;
      }
      
      public function set canRevive(param1:Boolean) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8875 = param1;
         }
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
      
      public function set hasBreedingPermission(param1:Boolean) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8927 = param1;
         }
      }
      
      public function get petLevel() : int
      {
         return _SafeStr_9123;
      }
      
      public function set petLevel(param1:int) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_9123 = param1;
         }
      }
      
      public function get petPosture() : String
      {
         return _SafeStr_9367;
      }
      
      public function set petPosture(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_9367 = param1;
         }
      }
      
      public function get botSkills() : Array
      {
         return _botSkills;
      }
      
      public function set botSkills(param1:Array) : void
      {
         _botSkills = param1;
      }
      
      public function get isModerator() : Boolean
      {
         return _SafeStr_10010;
      }
      
      public function set isModerator(param1:Boolean) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_10010 = param1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2262 = "_-F2q"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4662 = "_-C2Y"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_5422 = "_-Y1J"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_5898 = "_-Cl"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7874 = "_-Y2e"
 * @identifier _SafeStr_7909 = "_-Y1W"
 * @identifier _SafeStr_8226 = "_-v1w"
 * @identifier _SafeStr_8830 = "_-V1L"
 * @identifier _SafeStr_8845 = "_-G2P"
 * @identifier _SafeStr_8854 = "_-m6"
 * @identifier _SafeStr_8875 = "_-r1c"
 * @identifier _SafeStr_8927 = "_-91P"
 * @identifier _SafeStr_8950 = "_-B0"
 * @identifier _SafeStr_9063 = "_-eZ"
 * @identifier _SafeStr_9106 = "_-L1M"
 * @identifier _SafeStr_9123 = "_-22D"
 * @identifier _SafeStr_9210 = "_-l"
 * @identifier _SafeStr_9367 = "_-dI"
 * @identifier _SafeStr_9857 = "_-a1r"
 * @identifier _SafeStr_10010 = "_-2b"
 * @identifier _SafeStr_10706 = "_-Dn"
 * @identifier _SafeStr_11230 = "_-iw"
 */
