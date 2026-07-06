package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetPetInfoUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_INFO:String = "RWPIUE_PET_INFO";
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_9578:int;
      
      private var _SafeStr_8949:int;
      
      private var _SafeStr_8847:int;
      
      private var _SafeStr_6974:int;
      
      private var _SafeStr_8839:int;
      
      private var _SafeStr_9071:int;
      
      private var _SafeStr_9313:int;
      
      private var _SafeStr_5665:int;
      
      private var _SafeStr_9284:int;
      
      private var _SafeStr_5174:int;
      
      private var _name:String;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4582:BitmapData;
      
      private var _SafeStr_9031:int;
      
      private var _SafeStr_9519:int;
      
      private var _SafeStr_9325:Boolean;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_9348:Boolean;
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_8796:int;
      
      private var _SafeStr_8887:Boolean;
      
      private var _SafeStr_8830:Boolean;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_8197:Array;
      
      private var _SafeStr_9092:int;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_8950:int;
      
      private var _SafeStr_9012:int;
      
      private var _SafeStr_9117:int;
      
      private var _SafeStr_9472:int;
      
      private var _SafeStr_8927:Boolean;
      
      public function RoomWidgetPetInfoUpdateEvent(param1:int, param2:int, param3:String, param4:int, param5:BitmapData, param6:Boolean, param7:int, param8:String, param9:int, param10:int, param11:Boolean = false, param12:Boolean = false)
      {
         super("RWPIUE_PET_INFO",param11,param12);
         _SafeStr_9031 = param1;
         _SafeStr_9519 = param2;
         _name = param3;
         _SafeStr_4872 = param4;
         _SafeStr_4582 = param5;
         _SafeStr_9325 = param6;
         _SafeStr_5889 = param7;
         _ownerName = param8;
         _SafeStr_7722 = param9;
         _SafeStr_8796 = param10;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get petType() : int
      {
         return _SafeStr_9031;
      }
      
      public function get petRace() : int
      {
         return _SafeStr_9519;
      }
      
      public function get isOwnPet() : Boolean
      {
         return _SafeStr_9325;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get canRemovePet() : Boolean
      {
         return _SafeStr_9348;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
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
      
      public function get skillTresholds() : Array
      {
         return _SafeStr_8197;
      }
      
      public function get accessRights() : int
      {
         return _SafeStr_9092;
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
      
      public function get petRespectLeft() : int
      {
         return _SafeStr_5665;
      }
      
      public function get petRespect() : int
      {
         return _SafeStr_9284;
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
      
      public function set petRespectLeft(param1:int) : void
      {
         _SafeStr_5665 = param1;
      }
      
      public function set canRemovePet(param1:Boolean) : void
      {
         _SafeStr_9348 = param1;
      }
      
      public function set petRespect(param1:int) : void
      {
         _SafeStr_9284 = param1;
      }
      
      public function set age(param1:int) : void
      {
         _SafeStr_5174 = param1;
      }
      
      public function set hasFreeSaddle(param1:Boolean) : void
      {
         _SafeStr_8887 = param1;
      }
      
      public function set isRiding(param1:Boolean) : void
      {
         _SafeStr_8830 = param1;
      }
      
      public function set canBreed(param1:Boolean) : void
      {
         _SafeStr_8845 = param1;
      }
      
      public function set skillTresholds(param1:Array) : void
      {
         _SafeStr_8197 = param1;
      }
      
      public function set accessRights(param1:int) : void
      {
         _SafeStr_9092 = param1;
      }
      
      public function set canHarvest(param1:Boolean) : void
      {
         _SafeStr_9210 = param1;
      }
      
      public function set canRevive(param1:Boolean) : void
      {
         _SafeStr_8875 = param1;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         _SafeStr_8950 = param1;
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
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
      
      public function set hasBreedingPermission(param1:Boolean) : void
      {
         _SafeStr_8927 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5174 = "_-ms"
 * @identifier _SafeStr_5665 = "_-a2E"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_6974 = "_-x8"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_8197 = "_-g1Y"
 * @identifier _SafeStr_8796 = "_-O10"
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
 * @identifier _SafeStr_9031 = "_-72z"
 * @identifier _SafeStr_9071 = "_-F2j"
 * @identifier _SafeStr_9092 = "_-i1R"
 * @identifier _SafeStr_9117 = "_-u7"
 * @identifier _SafeStr_9210 = "_-l"
 * @identifier _SafeStr_9284 = "_-g1v"
 * @identifier _SafeStr_9313 = "_-121"
 * @identifier _SafeStr_9325 = "_-Q1l"
 * @identifier _SafeStr_9348 = "_-h1T"
 * @identifier _SafeStr_9472 = "_-RH"
 * @identifier _SafeStr_9519 = "_-U1"
 * @identifier _SafeStr_9578 = "_-wc"
 */
