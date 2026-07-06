package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2053 implements _SafeCls_1830
   {
      
      private var _SafeStr_9221:int;
      
      private var _SafeStr_8607:Array;
      
      private var _SafeStr_8382:Array;
      
      public function _SafeCls_2053(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super();
         _SafeStr_9221 = param1.readInteger();
         _SafeStr_8607 = [];
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8607.push(new _SafeCls_3030(param1.readInteger(),param1.readString(),param1.readBoolean()));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _SafeStr_8382 = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8382.push(new _SafeCls_2551(param1));
            _loc3_++;
         }
      }
      
      public function get costInCredits() : int
      {
         return _SafeStr_9221;
      }
      
      public function get ownedRooms() : Array
      {
         return _SafeStr_8607;
      }
      
      public function get exists() : Boolean
      {
         return false;
      }
      
      public function get isOwner() : Boolean
      {
         return true;
      }
      
      public function get groupId() : int
      {
         return 0;
      }
      
      public function get groupName() : String
      {
         return "";
      }
      
      public function get groupDesc() : String
      {
         return "";
      }
      
      public function get baseRoomId() : int
      {
         return 0;
      }
      
      public function get primaryColorId() : int
      {
         return 0;
      }
      
      public function get secondaryColorId() : int
      {
         return 0;
      }
      
      public function get badgeSettings() : Array
      {
         return _SafeStr_8382;
      }
      
      public function get locked() : Boolean
      {
         return false;
      }
      
      public function get url() : String
      {
         return "";
      }
      
      public function get guildType() : int
      {
         return 0;
      }
      
      public function get guildRightsLevel() : int
      {
         return 0;
      }
      
      public function get badgeCode() : String
      {
         return "";
      }
      
      public function get membershipCount() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1830 = "_-U1d"
 * @identifier _SafeCls_2053 = "_-kJ"
 * @identifier _SafeCls_2551 = "_-s1m"
 * @identifier _SafeCls_3030 = "_-f1b"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_8382 = "_-62C"
 * @identifier _SafeStr_8607 = "_-I1"
 * @identifier _SafeStr_9221 = "_-O2j"
 */
