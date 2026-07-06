package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2172 implements _SafeCls_47
   {
      
      private const _SafeStr_10933:int = 1;
      
      private const _SafeStr_10520:int = 2;
      
      private const _SafeStr_11494:int = 4;
      
      private const _SafeStr_11354:int = 8;
      
      private const _SafeStr_10548:int = 16;
      
      private const _SafeStr_11318:int = 32;
      
      private var _flatId:int;
      
      private var _roomName:String;
      
      private var _SafeStr_10144:Boolean;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _doorMode:int;
      
      private var _SafeStr_8154:int;
      
      private var _SafeStr_10102:int;
      
      private var _description:String;
      
      private var _tradeMode:int;
      
      private var _SafeStr_5404:int;
      
      private var _SafeStr_10122:int;
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_11654:int;
      
      private var _SafeStr_9280:int = 0;
      
      private var _groupName:String = "";
      
      private var _SafeStr_9935:String = "";
      
      private var _SafeStr_5149:Array;
      
      private var _SafeStr_8570:_SafeCls_2987;
      
      private var _SafeStr_9073:Boolean;
      
      private var _SafeStr_9307:Boolean;
      
      private var _SafeStr_9041:String = "";
      
      private var _SafeStr_8846:String = "";
      
      private var _SafeStr_10168:int = 0;
      
      private var _SafeStr_9579:Boolean;
      
      private var _SafeStr_8888:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_9654:String = null;
      
      public function _SafeCls_2172(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         _SafeStr_5149 = [];
         super();
         _flatId = param1.readInteger();
         _roomName = param1.readString();
         _SafeStr_5889 = param1.readInteger();
         _ownerName = param1.readString();
         _doorMode = param1.readInteger();
         _SafeStr_8154 = param1.readInteger();
         _SafeStr_10102 = param1.readInteger();
         _description = param1.readString();
         _tradeMode = param1.readInteger();
         _SafeStr_5404 = param1.readInteger();
         _SafeStr_10122 = param1.readInteger();
         _SafeStr_7619 = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readString();
            _SafeStr_5149.push(_loc5_);
            _loc4_++;
         }
         var _loc2_:int = param1.readInteger();
         if((_loc2_ & 1) > 0)
         {
            _SafeStr_9654 = param1.readString();
         }
         if((_loc2_ & 2) > 0)
         {
            _SafeStr_9280 = param1.readInteger();
            _groupName = param1.readString();
            _SafeStr_9935 = param1.readString();
         }
         if((_loc2_ & 4) > 0)
         {
            _SafeStr_9041 = param1.readString();
            _SafeStr_8846 = param1.readString();
            _SafeStr_10168 = param1.readInteger();
         }
         _SafeStr_10144 = (_loc2_ & 8) > 0;
         _SafeStr_9073 = (_loc2_ & 0x10) > 0;
         _SafeStr_9307 = (_loc2_ & 0x20) > 0;
         _SafeStr_8570 = new _SafeCls_2987(null);
         _SafeStr_8570.setDefaults();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         this._SafeStr_5149 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function get showOwner() : Boolean
      {
         return _SafeStr_10144;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get doorMode() : int
      {
         return _doorMode;
      }
      
      public function get userCount() : int
      {
         return _SafeStr_8154;
      }
      
      public function get maxUserCount() : int
      {
         return _SafeStr_10102;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get tradeMode() : int
      {
         return _tradeMode;
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
      
      public function get ranking() : int
      {
         return _SafeStr_10122;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function get habboGroupId() : int
      {
         return _SafeStr_9280;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function get groupBadgeCode() : String
      {
         return _SafeStr_9935;
      }
      
      public function get tags() : Array
      {
         return _SafeStr_5149;
      }
      
      public function get thumbnail() : _SafeCls_2987
      {
         return _SafeStr_8570;
      }
      
      public function get allowPets() : Boolean
      {
         return _SafeStr_9073;
      }
      
      public function get displayRoomEntryAd() : Boolean
      {
         return _SafeStr_9307;
      }
      
      public function get roomAdName() : String
      {
         return _SafeStr_9041;
      }
      
      public function get roomAdDescription() : String
      {
         return _SafeStr_8846;
      }
      
      public function get roomAdExpiresInMin() : int
      {
         return _SafeStr_10168;
      }
      
      public function get allInRoomMuted() : Boolean
      {
         return _SafeStr_9579;
      }
      
      public function get officialRoomPicRef() : String
      {
         return _SafeStr_9654;
      }
      
      public function set allInRoomMuted(param1:Boolean) : void
      {
         _SafeStr_9579 = param1;
      }
      
      public function set roomName(param1:String) : void
      {
         _roomName = param1;
      }
      
      public function get canMute() : Boolean
      {
         return _SafeStr_8888;
      }
      
      public function set canMute(param1:Boolean) : void
      {
         _SafeStr_8888 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2987 = "_-z6"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5149 = "_-9C"
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_8154 = "_-91V"
 * @identifier _SafeStr_8570 = "_-ti"
 * @identifier _SafeStr_8846 = "_-L2D"
 * @identifier _SafeStr_8888 = "_-528"
 * @identifier _SafeStr_9041 = "_-S1d"
 * @identifier _SafeStr_9073 = "_-MA"
 * @identifier _SafeStr_9280 = "_-k1T"
 * @identifier _SafeStr_9307 = "_-jy"
 * @identifier _SafeStr_9579 = "_-t1l"
 * @identifier _SafeStr_9654 = "_-Z1z"
 * @identifier _SafeStr_9935 = "_-MY"
 * @identifier _SafeStr_10102 = "_-O18"
 * @identifier _SafeStr_10122 = "_-J8"
 * @identifier _SafeStr_10144 = "_-H2x"
 * @identifier _SafeStr_10168 = "_-q1T"
 * @identifier _SafeStr_10520 = "_-J1H"
 * @identifier _SafeStr_10548 = "_-P2C"
 * @identifier _SafeStr_10933 = "_-2W"
 * @identifier _SafeStr_11318 = "_-V14"
 * @identifier _SafeStr_11354 = "_-615"
 * @identifier _SafeStr_11494 = "_-a1O"
 * @identifier _SafeStr_11654 = "_-h6"
 */
