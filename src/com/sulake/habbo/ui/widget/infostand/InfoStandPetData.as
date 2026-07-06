package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.habbo.ui.widget.events.RoomWidgetPetInfoUpdateEvent;
   import flash.display.BitmapData;
   
   public class InfoStandPetData
   {
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_9578:int;
      
      private var _SafeStr_8949:int;
      
      private var _SafeStr_8847:int;
      
      private var _SafeStr_6974:int;
      
      private var _SafeStr_8839:int;
      
      private var _SafeStr_9071:int;
      
      private var _SafeStr_9313:int;
      
      private var _SafeStr_9284:int;
      
      private var _name:String = "";
      
      private var _SafeStr_7746:int = -1;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_8937:int;
      
      private var _SafeStr_4582:BitmapData;
      
      private var _SafeStr_9325:Boolean;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_9348:Boolean;
      
      private var _SafeStr_7722:int;
      
      private var _SafeStr_5174:int;
      
      private var _SafeStr_8796:int;
      
      private var _SafeStr_8197:Array;
      
      private var _SafeStr_9092:int;
      
      private var _SafeStr_8950:int;
      
      private var _SafeStr_8927:Boolean;
      
      private var _SafeStr_9012:int;
      
      private var _SafeStr_9117:int;
      
      private var _SafeStr_9472:int;
      
      public function InfoStandPetData()
      {
         super();
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get id() : int
      {
         return _SafeStr_7746;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get race() : int
      {
         return _SafeStr_8937;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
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
      
      public function get age() : int
      {
         return _SafeStr_5174;
      }
      
      public function get breedId() : int
      {
         return _SafeStr_8796;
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
      
      public function get petRespect() : int
      {
         return _SafeStr_9284;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_8950;
      }
      
      public function get maxWellBeingSeconds() : int
      {
         return _SafeStr_9012;
      }
      
      public function get remainingWellBeingSeconds() : int
      {
         return _SafeStr_9117;
      }
      
      public function get remainingGrowingSeconds() : int
      {
         return _SafeStr_9472;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
      
      public function setData(param1:RoomWidgetPetInfoUpdateEvent) : void
      {
         _name = param1.name;
         _SafeStr_7746 = param1.id;
         _SafeStr_4778 = param1.petType;
         _SafeStr_8937 = param1.petRace;
         _SafeStr_4582 = param1.image;
         _SafeStr_9325 = param1.isOwnPet;
         _SafeStr_5889 = param1.ownerId;
         _ownerName = param1.ownerName;
         _SafeStr_9348 = param1.canRemovePet;
         _SafeStr_6012 = param1.level;
         _SafeStr_9578 = param1.levelMax;
         _SafeStr_8949 = param1.experience;
         _SafeStr_8847 = param1.experienceMax;
         _SafeStr_6974 = param1.energy;
         _SafeStr_8839 = param1.energyMax;
         _SafeStr_9071 = param1.nutrition;
         _SafeStr_9313 = param1.nutritionMax;
         _SafeStr_9284 = param1.petRespect;
         _SafeStr_7722 = param1.roomIndex;
         _SafeStr_5174 = param1.age;
         _SafeStr_8796 = param1.breedId;
         _SafeStr_8197 = param1.skillTresholds;
         _SafeStr_9092 = param1.accessRights;
         _SafeStr_9012 = param1.maxWellBeingSeconds;
         _SafeStr_9117 = param1.remainingWellBeingSeconds;
         _SafeStr_9472 = param1.remainingGrowingSeconds;
         _SafeStr_8950 = param1.rarityLevel;
         _SafeStr_8927 = param1.hasBreedingPermission;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5174 = "_-ms"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_6974 = "_-x8"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_8197 = "_-g1Y"
 * @identifier _SafeStr_8796 = "_-O10"
 * @identifier _SafeStr_8839 = "_-ea"
 * @identifier _SafeStr_8847 = "_-O1t"
 * @identifier _SafeStr_8927 = "_-91P"
 * @identifier _SafeStr_8937 = "_-Q2G"
 * @identifier _SafeStr_8949 = "_-U1D"
 * @identifier _SafeStr_8950 = "_-B0"
 * @identifier _SafeStr_9012 = "_-lf"
 * @identifier _SafeStr_9071 = "_-F2j"
 * @identifier _SafeStr_9092 = "_-i1R"
 * @identifier _SafeStr_9117 = "_-u7"
 * @identifier _SafeStr_9284 = "_-g1v"
 * @identifier _SafeStr_9313 = "_-121"
 * @identifier _SafeStr_9325 = "_-Q1l"
 * @identifier _SafeStr_9348 = "_-h1T"
 * @identifier _SafeStr_9472 = "_-RH"
 * @identifier _SafeStr_9578 = "_-wc"
 */
