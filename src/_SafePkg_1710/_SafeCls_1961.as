package _SafePkg_1710
{
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1961
   {
      
      public static const _SafeStr_10317:int = 0;
      
      public static const _SafeStr_10381:int = 1;
      
      public static const _SafeStr_10417:int = 2;
      
      public static const _SafeStr_10447:int = 3;
      
      public static const _SafeStr_10310:int = 4;
      
      public static const _SafeStr_10546:int = 0;
      
      public static const _SafeStr_10779:int = 1;
      
      public static const _SafeStr_10935:int = 2;
      
      private var _SafeStr_6722:int;
      
      private var _name:String;
      
      private var _description:String;
      
      private var _doorMode:int;
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_9700:int;
      
      private var _SafeStr_9713:int;
      
      private var _SafeStr_5149:Array;
      
      private var _tradeMode:int;
      
      private var _SafeStr_9073:Boolean;
      
      private var _SafeStr_9093:Boolean;
      
      private var _SafeStr_9706:Boolean;
      
      private var _hideWalls:Boolean;
      
      private var _wallThickness:int;
      
      private var _floorThickness:int;
      
      private var _SafeStr_9247:Boolean = true;
      
      private var _SafeStr_9760:Boolean = true;
      
      private var _SafeStr_9212:int = 0;
      
      private var _SafeStr_9563:Boolean = true;
      
      private var _SafeStr_9795:int = 0;
      
      private var _SafeStr_8939:Boolean = false;
      
      private var _SafeStr_6728:Dictionary;
      
      private var _SafeStr_6470:Array;
      
      private var _SafeStr_8812:int;
      
      private var _SafeStr_6989:Dictionary;
      
      private var _SafeStr_6313:Array;
      
      private var _SafeStr_7435:_SafeCls_2961;
      
      private var _SafeStr_7705:_SafeCls_1709;
      
      private var _SafeStr_9216:Boolean;
      
      public function _SafeCls_1961()
      {
         super();
      }
      
      public static function getDoorModeLocalizationKey(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return "${navigator.door.mode.open}";
            case 1:
               return "${navigator.door.mode.closed}";
            case 2:
               return "${navigator.door.mode.password}";
            case 3:
               return "${navigator.door.mode.invisible}";
            case 4:
               return "${navigator.door.mode.noobs_only}";
            default:
               return "";
         }
      }
      
      public function get tradeMode() : int
      {
         return _tradeMode;
      }
      
      public function set tradeMode(param1:int) : void
      {
         _tradeMode = param1;
      }
      
      public function get allowPets() : Boolean
      {
         return _SafeStr_9073;
      }
      
      public function set allowPets(param1:Boolean) : void
      {
         _SafeStr_9073 = param1;
      }
      
      public function get allowFoodConsume() : Boolean
      {
         return _SafeStr_9093;
      }
      
      public function set allowFoodConsume(param1:Boolean) : void
      {
         _SafeStr_9093 = param1;
      }
      
      public function get allowWalkThrough() : Boolean
      {
         return _SafeStr_9706;
      }
      
      public function set allowWalkThrough(param1:Boolean) : void
      {
         _SafeStr_9706 = param1;
      }
      
      public function get hideWalls() : Boolean
      {
         return _hideWalls;
      }
      
      public function set hideWalls(param1:Boolean) : void
      {
         _hideWalls = param1;
      }
      
      public function get wallThickness() : int
      {
         return _wallThickness;
      }
      
      public function set wallThickness(param1:int) : void
      {
         _wallThickness = param1;
      }
      
      public function get floorThickness() : int
      {
         return _floorThickness;
      }
      
      public function set floorThickness(param1:int) : void
      {
         _floorThickness = param1;
      }
      
      public function get leaveOnDoorTileEnabled() : Boolean
      {
         return _SafeStr_9247;
      }
      
      public function set leaveOnDoorTileEnabled(param1:Boolean) : void
      {
         _SafeStr_9247 = param1;
      }
      
      public function get idleSleepEnabled() : Boolean
      {
         return _SafeStr_9760;
      }
      
      public function set idleSleepEnabled(param1:Boolean) : void
      {
         _SafeStr_9760 = param1;
      }
      
      public function get idleSleepTimeoutSeconds() : int
      {
         return _SafeStr_9212;
      }
      
      public function set idleSleepTimeoutSeconds(param1:int) : void
      {
         _SafeStr_9212 = param1;
      }
      
      public function get idleAutokickEnabled() : Boolean
      {
         return _SafeStr_9563;
      }
      
      public function set idleAutokickEnabled(param1:Boolean) : void
      {
         _SafeStr_9563 = param1;
      }
      
      public function get idleAutokickTimeoutSeconds() : int
      {
         return _SafeStr_9795;
      }
      
      public function set idleAutokickTimeoutSeconds(param1:int) : void
      {
         _SafeStr_9795 = param1;
      }
      
      public function get muteAllPets() : Boolean
      {
         return _SafeStr_8939;
      }
      
      public function set muteAllPets(param1:Boolean) : void
      {
         _SafeStr_8939 = param1;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function set roomId(param1:int) : void
      {
         _SafeStr_6722 = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function set description(param1:String) : void
      {
         _description = param1;
      }
      
      public function get doorMode() : int
      {
         return _doorMode;
      }
      
      public function set doorMode(param1:int) : void
      {
         _doorMode = param1;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function set categoryId(param1:int) : void
      {
         _SafeStr_7619 = param1;
      }
      
      public function get maximumVisitors() : int
      {
         return _SafeStr_9700;
      }
      
      public function set maximumVisitors(param1:int) : void
      {
         _SafeStr_9700 = param1;
      }
      
      public function get maximumVisitorsLimit() : int
      {
         return _SafeStr_9713;
      }
      
      public function set maximumVisitorsLimit(param1:int) : void
      {
         _SafeStr_9713 = param1;
      }
      
      public function get tags() : Array
      {
         return _SafeStr_5149;
      }
      
      public function set tags(param1:Array) : void
      {
         _SafeStr_5149 = param1;
      }
      
      public function setFlatController(param1:int, param2:_SafeCls_3393) : void
      {
         if(_SafeStr_6728 != null)
         {
            _SafeStr_6728[param1] = param2;
            _SafeStr_6470 = null;
            _SafeStr_8812 = param1;
         }
      }
      
      public function get roomModerationSettings() : _SafeCls_2961
      {
         return _SafeStr_7435;
      }
      
      public function set roomModerationSettings(param1:_SafeCls_2961) : void
      {
         _SafeStr_7435 = param1;
      }
      
      public function get controllersById() : Dictionary
      {
         return _SafeStr_6728;
      }
      
      public function set controllersById(param1:Dictionary) : void
      {
         _SafeStr_6728 = param1;
      }
      
      public function get controllerList() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_3393 = null;
         if(_SafeStr_6470 == null)
         {
            _SafeStr_6470 = [];
            for(var _loc1_ in _SafeStr_6728)
            {
               _loc3_ = int(_loc1_);
               _loc2_ = _SafeStr_6728[_loc3_];
               if(_loc2_ != null)
               {
                  _SafeStr_6470.push(_loc2_);
               }
            }
            _SafeStr_6470.sortOn("userName",1);
         }
         return _SafeStr_6470;
      }
      
      public function get highlightedUserId() : int
      {
         return _SafeStr_8812;
      }
      
      public function setBannedUser(param1:int, param2:_SafeCls_3247) : void
      {
         if(_SafeStr_6989 == null)
         {
            _SafeStr_6989 = new Dictionary();
         }
         else
         {
            _SafeStr_6313 = null;
         }
         _SafeStr_6989[param1] = param2;
      }
      
      public function get bannedUsersById() : Dictionary
      {
         return _SafeStr_6989;
      }
      
      public function get bannedUsersList() : Array
      {
         if(_SafeStr_6313 == null)
         {
            _SafeStr_6313 = [];
            for each(var _loc1_ in _SafeStr_6989)
            {
               _SafeStr_6313.push(_loc1_);
            }
            _SafeStr_6313.sortOn("userName",1);
         }
         return _SafeStr_6313;
      }
      
      public function get chatSettings() : _SafeCls_1709
      {
         return _SafeStr_7705;
      }
      
      public function set chatSettings(param1:_SafeCls_1709) : void
      {
         _SafeStr_7705 = param1;
      }
      
      public function get hiddenByBc() : Boolean
      {
         return _SafeStr_9216;
      }
      
      public function set hiddenByBc(param1:Boolean) : void
      {
         _SafeStr_9216 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1709 = "_-eF"
 * @identifier _SafeCls_1961 = "_-t1K"
 * @identifier _SafeCls_2961 = "_-X1F"
 * @identifier _SafeCls_3247 = "_-K2n"
 * @identifier _SafeCls_3393 = "_-u1q"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafeStr_5149 = "_-9C"
 * @identifier _SafeStr_6313 = "_-8l"
 * @identifier _SafeStr_6470 = "_-32X"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_6728 = "_-52b"
 * @identifier _SafeStr_6989 = "_-wR"
 * @identifier _SafeStr_7435 = "_-92X"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_7705 = "_-U2x"
 * @identifier _SafeStr_8812 = "_-ES"
 * @identifier _SafeStr_8939 = "_-O20"
 * @identifier _SafeStr_9073 = "_-MA"
 * @identifier _SafeStr_9093 = "_-W2H"
 * @identifier _SafeStr_9212 = "_-9E"
 * @identifier _SafeStr_9216 = "_-A1P"
 * @identifier _SafeStr_9247 = "_-Gx"
 * @identifier _SafeStr_9563 = "_-U1V"
 * @identifier _SafeStr_9700 = "_-31r"
 * @identifier _SafeStr_9706 = "_-G2T"
 * @identifier _SafeStr_9713 = "_-o3"
 * @identifier _SafeStr_9760 = "_-b1"
 * @identifier _SafeStr_9795 = "_-QL"
 * @identifier _SafeStr_10310 = "_-72e"
 * @identifier _SafeStr_10317 = "_-41E"
 * @identifier _SafeStr_10381 = "_-81v"
 * @identifier _SafeStr_10417 = "_-4E"
 * @identifier _SafeStr_10447 = "_-5Z"
 * @identifier _SafeStr_10546 = "_-QF"
 * @identifier _SafeStr_10779 = "_-E2L"
 * @identifier _SafeStr_10935 = "_-L1i"
 */
