package _SafePkg_2524
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3619 implements IMessageParser
   {
      
      private var _SafeStr_7746:int;
      
      private var _name:String;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_8797:int;
      
      private var _SafeStr_8949:int;
      
      private var _SafeStr_6974:int;
      
      private var _SafeStr_9071:int;
      
      private var _SafeStr_10137:int;
      
      private var _SafeStr_9397:int;
      
      private var _SafeStr_9562:int;
      
      private var _SafeStr_8820:int;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_5174:int;
      
      private var _SafeStr_8796:int;
      
      private var _SafeStr_8887:Boolean;
      
      private var _SafeStr_8830:Boolean;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_9012:int;
      
      private var _SafeStr_9117:int;
      
      private var _SafeStr_9472:int;
      
      private var _SafeStr_8197:Array;
      
      private var _SafeStr_9092:int;
      
      private var _SafeStr_8950:int;
      
      private var _SafeStr_8927:Boolean;
      
      public function _SafeCls_3619()
      {
         super();
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get maxLevel() : int
      {
         return _SafeStr_8797;
      }
      
      public function get experience() : int
      {
         return _SafeStr_8949;
      }
      
      public function get energy() : int
      {
         return _SafeStr_6974;
      }
      
      public function get nutrition() : int
      {
         return _SafeStr_9071;
      }
      
      public function get experienceRequiredToLevel() : int
      {
         return _SafeStr_10137;
      }
      
      public function get maxEnergy() : int
      {
         return _SafeStr_9397;
      }
      
      public function get maxNutrition() : int
      {
         return _SafeStr_9562;
      }
      
      public function get respect() : int
      {
         return _SafeStr_8820;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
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
      
      public function get skillTresholds() : Array
      {
         return _SafeStr_8197;
      }
      
      public function get accessRights() : int
      {
         return _SafeStr_9092;
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_8950;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7746 = -1;
         _SafeStr_8197 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_7746 = param1.readInteger();
         _name = param1.readString();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_8797 = param1.readInteger();
         _SafeStr_8949 = param1.readInteger();
         _SafeStr_10137 = param1.readInteger();
         _SafeStr_6974 = param1.readInteger();
         _SafeStr_9397 = param1.readInteger();
         _SafeStr_9071 = param1.readInteger();
         _SafeStr_9562 = param1.readInteger();
         _SafeStr_8820 = param1.readInteger();
         _SafeStr_5889 = param1.readInteger();
         _SafeStr_5174 = param1.readInteger();
         _ownerName = param1.readString();
         _SafeStr_8796 = param1.readInteger();
         _SafeStr_8887 = param1.readBoolean();
         _SafeStr_8830 = param1.readBoolean();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_8197.push(param1.readInteger());
            _loc2_++;
         }
         _SafeStr_8197.sort(16);
         _SafeStr_9092 = param1.readInteger();
         _SafeStr_8845 = param1.readBoolean();
         _SafeStr_9210 = param1.readBoolean();
         _SafeStr_8875 = param1.readBoolean();
         _SafeStr_8950 = param1.readInteger();
         _SafeStr_9012 = param1.readInteger();
         _SafeStr_9117 = param1.readInteger();
         _SafeStr_9472 = param1.readInteger();
         _SafeStr_8927 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3619 = "_-Yq"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_5174 = "_-ms"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_6974 = "_-x8"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_8197 = "_-g1Y"
 * @identifier _SafeStr_8796 = "_-O10"
 * @identifier _SafeStr_8797 = "_-r12"
 * @identifier _SafeStr_8820 = "_-U2O"
 * @identifier _SafeStr_8830 = "_-V1L"
 * @identifier _SafeStr_8845 = "_-G2P"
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
 * @identifier _SafeStr_9397 = "_-01r"
 * @identifier _SafeStr_9472 = "_-RH"
 * @identifier _SafeStr_9562 = "_-GE"
 * @identifier _SafeStr_10137 = "_-01C"
 */
