package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1831 implements _SafeCls_1830
   {
      
      private var _SafeStr_8607:Array;
      
      private var _SafeStr_7624:Boolean;
      
      private var _groupId:int;
      
      private var _groupName:String;
      
      private var _SafeStr_10022:String;
      
      private var _SafeStr_8901:int;
      
      private var _SafeStr_10108:int;
      
      private var _SafeStr_8862:int;
      
      private var _SafeStr_6301:Boolean;
      
      private var _SafeStr_5520:String;
      
      private var _SafeStr_7416:int;
      
      private var _SafeStr_9800:int;
      
      private var _SafeStr_8382:Array;
      
      private var _badgeCode:String;
      
      private var _SafeStr_9721:int;
      
      public function _SafeCls_1831(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super();
         _SafeStr_8607 = [];
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8607.push(new _SafeCls_3030(param1.readInteger(),param1.readString(),param1.readBoolean()));
            _loc3_++;
         }
         _SafeStr_7624 = param1.readBoolean();
         _groupId = param1.readInteger();
         _groupName = param1.readString();
         _SafeStr_10022 = param1.readString();
         _SafeStr_8901 = param1.readInteger();
         _SafeStr_10108 = param1.readInteger();
         _SafeStr_8862 = param1.readInteger();
         _SafeStr_7416 = param1.readInteger();
         _SafeStr_9800 = param1.readInteger();
         _SafeStr_6301 = param1.readBoolean();
         _SafeStr_5520 = param1.readString();
         _SafeStr_8382 = [];
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8382.push(new _SafeCls_2551(param1));
            _loc3_++;
         }
         _badgeCode = param1.readString();
         _SafeStr_9721 = param1.readInteger();
      }
      
      public function get ownedRooms() : Array
      {
         return _SafeStr_8607;
      }
      
      public function get exists() : Boolean
      {
         return true;
      }
      
      public function get isOwner() : Boolean
      {
         return _SafeStr_7624;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function get groupDesc() : String
      {
         return _SafeStr_10022;
      }
      
      public function get baseRoomId() : int
      {
         return _SafeStr_8901;
      }
      
      public function get primaryColorId() : int
      {
         return _SafeStr_10108;
      }
      
      public function get secondaryColorId() : int
      {
         return _SafeStr_8862;
      }
      
      public function get badgeSettings() : Array
      {
         return _SafeStr_8382;
      }
      
      public function get locked() : Boolean
      {
         return _SafeStr_6301;
      }
      
      public function get url() : String
      {
         return _SafeStr_5520;
      }
      
      public function get guildType() : int
      {
         return _SafeStr_7416;
      }
      
      public function get guildRightsLevel() : int
      {
         return _SafeStr_9800;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get membershipCount() : int
      {
         return _SafeStr_9721;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1830 = "_-U1d"
 * @identifier _SafeCls_1831 = "_-iV"
 * @identifier _SafeCls_2551 = "_-s1m"
 * @identifier _SafeCls_3030 = "_-f1b"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_5520 = "_-57"
 * @identifier _SafeStr_6301 = "_-d1C"
 * @identifier _SafeStr_7416 = "_-v5"
 * @identifier _SafeStr_7624 = "_-b22"
 * @identifier _SafeStr_8382 = "_-62C"
 * @identifier _SafeStr_8607 = "_-I1"
 * @identifier _SafeStr_8862 = "_-O1w"
 * @identifier _SafeStr_8901 = "_-t11"
 * @identifier _SafeStr_9721 = "_-B1W"
 * @identifier _SafeStr_9800 = "_-t1N"
 * @identifier _SafeStr_10022 = "_-Wx"
 * @identifier _SafeStr_10108 = "_-OU"
 */
