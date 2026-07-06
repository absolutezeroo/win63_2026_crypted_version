package com.sulake.habbo.session
{
   public class PetInfo implements IPetInfo
   {
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_9578:int;
      
      private var _SafeStr_8949:int;
      
      private var _SafeStr_8847:int;
      
      private var _SafeStr_6974:int;
      
      private var _SafeStr_8839:int;
      
      private var _SafeStr_9071:int;
      
      private var _SafeStr_9313:int;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_8820:int;
      
      private var _SafeStr_5174:int;
      
      private var _SafeStr_8796:int;
      
      private var _SafeStr_8887:Boolean;
      
      private var _SafeStr_8830:Boolean;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_8197:Array;
      
      private var _SafeStr_9092:int;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_9012:int;
      
      private var _SafeStr_9117:int;
      
      private var _SafeStr_9472:int;
      
      private var _SafeStr_8950:int;
      
      private var _SafeStr_8927:Boolean;
      
      private var _SafeStr_10377:int = 7;
      
      public function PetInfo()
      {
         super();
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get levelMax() : int
      {
         return _SafeStr_9578;
      }
      
      public function get experience() : int
      {
         return _SafeStr_8949;
      }
      
      public function get experienceMax() : int
      {
         return _SafeStr_8847;
      }
      
      public function get energy() : int
      {
         return _SafeStr_6974;
      }
      
      public function get energyMax() : int
      {
         return _SafeStr_8839;
      }
      
      public function get nutrition() : int
      {
         return _SafeStr_9071;
      }
      
      public function get nutritionMax() : int
      {
         return _SafeStr_9313;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get respect() : int
      {
         return _SafeStr_8820;
      }
      
      public function get age() : int
      {
         return _SafeStr_5174;
      }
      
      public function get breedId() : int
      {
         return _SafeStr_8796;
      }
      
      public function get hasFreeSaddle() : Boolean
      {
         return _SafeStr_8887;
      }
      
      public function get isRiding() : Boolean
      {
         return _SafeStr_8830;
      }
      
      public function get skillTresholds() : Array
      {
         return _SafeStr_8197;
      }
      
      public function get accessRights() : int
      {
         return _SafeStr_9092;
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_8845;
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_9210;
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_8875;
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_8950;
      }
      
      public function set petId(param1:int) : void
      {
         _SafeStr_7746 = param1;
      }
      
      public function set level(param1:int) : void
      {
         _SafeStr_6012 = param1;
      }
      
      public function set levelMax(param1:int) : void
      {
         _SafeStr_9578 = param1;
      }
      
      public function set experience(param1:int) : void
      {
         _SafeStr_8949 = param1;
      }
      
      public function set experienceMax(param1:int) : void
      {
         _SafeStr_8847 = param1;
      }
      
      public function set energy(param1:int) : void
      {
         _SafeStr_6974 = param1;
      }
      
      public function set energyMax(param1:int) : void
      {
         _SafeStr_8839 = param1;
      }
      
      public function set nutrition(param1:int) : void
      {
         _SafeStr_9071 = param1;
      }
      
      public function set nutritionMax(param1:int) : void
      {
         _SafeStr_9313 = param1;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_5889 = param1;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function set respect(param1:int) : void
      {
         _SafeStr_8820 = param1;
      }
      
      public function set age(param1:int) : void
      {
         _SafeStr_5174 = param1;
      }
      
      public function set breedId(param1:int) : void
      {
         _SafeStr_8796 = param1;
      }
      
      public function set hasFreeSaddle(param1:Boolean) : void
      {
         _SafeStr_8887 = param1;
      }
      
      public function set isRiding(param1:Boolean) : void
      {
         _SafeStr_8830 = param1;
      }
      
      public function set skillTresholds(param1:Array) : void
      {
         _SafeStr_8197 = param1;
      }
      
      public function set accessRights(param1:int) : void
      {
         _SafeStr_9092 = param1;
      }
      
      public function set canBreed(param1:Boolean) : void
      {
         _SafeStr_8845 = param1;
      }
      
      public function set canHarvest(param1:Boolean) : void
      {
         _SafeStr_9210 = param1;
      }
      
      public function set canRevive(param1:Boolean) : void
      {
         _SafeStr_8875 = param1;
      }
      
      public function get maxWellBeingSeconds() : int
      {
         return _SafeStr_9012;
      }
      
      public function set maxWellBeingSeconds(param1:int) : void
      {
         _SafeStr_9012 = param1;
      }
      
      public function get remainingWellBeingSeconds() : int
      {
         return _SafeStr_9117;
      }
      
      public function set remainingWellBeingSeconds(param1:int) : void
      {
         _SafeStr_9117 = param1;
      }
      
      public function get remainingGrowingSeconds() : int
      {
         return _SafeStr_9472;
      }
      
      public function set remainingGrowingSeconds(param1:int) : void
      {
         _SafeStr_9472 = param1;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         _SafeStr_8950 = param1;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
      
      public function set hasBreedingPermission(param1:Boolean) : void
      {
         _SafeStr_8927 = param1;
      }
      
      public function get adultLevel() : int
      {
         return _SafeStr_10377;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5174 = "_-ms"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_6974 = "_-x8"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_8197 = "_-g1Y"
 * @identifier _SafeStr_8796 = "_-O10"
 * @identifier _SafeStr_8820 = "_-U2O"
 * @identifier _SafeStr_8830 = "_-V1L"
 * @identifier _SafeStr_8839 = "_-ea"
 * @identifier _SafeStr_8845 = "_-G2P"
 * @identifier _SafeStr_8847 = "_-O1t"
 * @identifier _SafeStr_8875 = "_-r1c"
 * @identifier _SafeStr_8887 = "_-n0"
 * @identifier _SafeStr_8927 = "_-91P"
 * @identifier _SafeStr_8949 = "_-U1D"
 * @identifier _SafeStr_8950 = "_-B0"
 * @identifier _SafeStr_9012 = "_-lf"
 * @identifier _SafeStr_9071 = "_-F2j"
 * @identifier _SafeStr_9092 = "_-i1R"
 * @identifier _SafeStr_9117 = "_-u7"
 * @identifier _SafeStr_9210 = "_-l"
 * @identifier _SafeStr_9313 = "_-121"
 * @identifier _SafeStr_9472 = "_-RH"
 * @identifier _SafeStr_9578 = "_-wc"
 * @identifier _SafeStr_10377 = "_-1M"
 */
