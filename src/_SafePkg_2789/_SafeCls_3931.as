package _SafePkg_2789
{
   [SecureSWF(rename="true")]
   public class _SafeCls_3931
   {
      
      private var _SafeStr_6722:int;
      
      private var _name:String;
      
      private var _description:String;
      
      private var _doorMode:int;
      
      private var _SafeStr_7762:String;
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_9700:int;
      
      private var _SafeStr_5149:Array;
      
      private var _SafeStr_8443:Array;
      
      private var _tradeMode:int;
      
      private var _SafeStr_9073:Boolean;
      
      private var _SafeStr_9093:Boolean;
      
      private var _SafeStr_9706:Boolean;
      
      private var _hideWalls:Boolean;
      
      private var _wallThickness:int;
      
      private var _floorThickness:int;
      
      private var _SafeStr_9577:int;
      
      private var _SafeStr_9967:int;
      
      private var _SafeStr_8819:int;
      
      private var _SafeStr_9604:int;
      
      private var _SafeStr_9247:Boolean = true;
      
      private var _SafeStr_9760:Boolean = true;
      
      private var _SafeStr_9212:int = 0;
      
      private var _SafeStr_9563:Boolean = true;
      
      private var _SafeStr_9795:int = 0;
      
      private var _SafeStr_8939:Boolean = false;
      
      public function _SafeCls_3931()
      {
         super();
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
      
      public function get password() : String
      {
         return _SafeStr_7762;
      }
      
      public function set password(param1:String) : void
      {
         _SafeStr_7762 = param1;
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
      
      public function get tags() : Array
      {
         return _SafeStr_5149;
      }
      
      public function set tags(param1:Array) : void
      {
         _SafeStr_5149 = param1;
      }
      
      public function get controllers() : Array
      {
         return _SafeStr_8443;
      }
      
      public function set controllers(param1:Array) : void
      {
         _SafeStr_8443 = param1;
      }
      
      public function get whoCanMute() : int
      {
         return _SafeStr_9577;
      }
      
      public function set whoCanMute(param1:int) : void
      {
         _SafeStr_9577 = param1;
      }
      
      public function get whoCanKick() : int
      {
         return _SafeStr_9967;
      }
      
      public function set whoCanKick(param1:int) : void
      {
         _SafeStr_9967 = param1;
      }
      
      public function get whoCanBan() : int
      {
         return _SafeStr_8819;
      }
      
      public function set whoCanBan(param1:int) : void
      {
         _SafeStr_8819 = param1;
      }
      
      public function get chatFloodSensitivity() : int
      {
         return _SafeStr_9604;
      }
      
      public function set chatFloodSensitivity(param1:int) : void
      {
         _SafeStr_9604 = param1;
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3931 = "_-U1o"
 * @identifier _SafePkg_2789 = "_-F1T"
 * @identifier _SafeStr_5149 = "_-9C"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_7762 = "_-J1P"
 * @identifier _SafeStr_8443 = "_-L5"
 * @identifier _SafeStr_8819 = "_-A2a"
 * @identifier _SafeStr_8939 = "_-O20"
 * @identifier _SafeStr_9073 = "_-MA"
 * @identifier _SafeStr_9093 = "_-W2H"
 * @identifier _SafeStr_9212 = "_-9E"
 * @identifier _SafeStr_9247 = "_-Gx"
 * @identifier _SafeStr_9563 = "_-U1V"
 * @identifier _SafeStr_9577 = "_-d1N"
 * @identifier _SafeStr_9604 = "_-B1e"
 * @identifier _SafeStr_9700 = "_-31r"
 * @identifier _SafeStr_9706 = "_-G2T"
 * @identifier _SafeStr_9760 = "_-b1"
 * @identifier _SafeStr_9795 = "_-QL"
 * @identifier _SafeStr_9967 = "_-51m"
 */
