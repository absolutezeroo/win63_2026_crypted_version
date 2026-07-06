package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4131
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_8809:int;
      
      private var _SafeStr_9641:int;
      
      private var _SafeStr_7958:Boolean;
      
      private var _SafeStr_10025:int;
      
      private var _SafeStr_8881:int;
      
      private var _SafeStr_9390:int;
      
      private var _SafeStr_9832:int;
      
      private var _SafeStr_8841:int;
      
      private var _SafeStr_8919:String;
      
      private var _SafeStr_10052:String;
      
      private var _SafeStr_7917:int;
      
      private var _SafeStr_9852:int;
      
      private var _SafeStr_9876:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_9066:String;
      
      private var _SafeStr_10020:String = "";
      
      private var _SafeStr_9726:int = 0;
      
      public function _SafeCls_4131(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         _SafeStr_5551 = param1.readString();
         _SafeStr_8809 = param1.readInteger();
         _SafeStr_9641 = param1.readInteger();
         _SafeStr_7958 = param1.readBoolean();
         _SafeStr_10025 = param1.readInteger();
         _SafeStr_8881 = param1.readInteger();
         _SafeStr_9390 = param1.readInteger();
         _SafeStr_9832 = param1.readInteger();
         _SafeStr_8841 = param1.readInteger();
         _SafeStr_8919 = param1.readString();
         _SafeStr_10052 = param1.readString();
         _SafeStr_7917 = param1.readInteger();
         _SafeStr_9852 = param1.readInteger();
         _SafeStr_9876 = param1.readString();
         _SafeStr_9066 = param1.readString();
         if(param1.bytesAvailable)
         {
            _SafeStr_10020 = param1.readString();
            _SafeStr_9726 = param1.readInteger();
         }
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get registrationAgeInMinutes() : int
      {
         return _SafeStr_8809;
      }
      
      public function get minutesSinceLastLogin() : int
      {
         return _SafeStr_9641;
      }
      
      public function get online() : Boolean
      {
         return _SafeStr_7958;
      }
      
      public function get cfhCount() : int
      {
         return _SafeStr_10025;
      }
      
      public function get abusiveCfhCount() : int
      {
         return _SafeStr_8881;
      }
      
      public function get cautionCount() : int
      {
         return _SafeStr_9390;
      }
      
      public function get banCount() : int
      {
         return _SafeStr_9832;
      }
      
      public function get tradingLockCount() : int
      {
         return _SafeStr_8841;
      }
      
      public function get tradingExpiryDate() : String
      {
         return _SafeStr_8919;
      }
      
      public function get lastPurchaseDate() : String
      {
         return _SafeStr_10052;
      }
      
      public function get identityId() : int
      {
         return _SafeStr_7917;
      }
      
      public function get identityRelatedBanCount() : int
      {
         return _SafeStr_9852;
      }
      
      public function get primaryEmailAddress() : String
      {
         return _SafeStr_9876;
      }
      
      public function get userClassification() : String
      {
         return _SafeStr_9066;
      }
      
      public function get lastSanctionTime() : String
      {
         return _SafeStr_10020;
      }
      
      public function get sanctionAgeHours() : int
      {
         return _SafeStr_9726;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4131 = "_-Oy"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7917 = "_-V1b"
 * @identifier _SafeStr_7958 = "_-G1d"
 * @identifier _SafeStr_8809 = "_-82X"
 * @identifier _SafeStr_8841 = "_-A1n"
 * @identifier _SafeStr_8881 = "_-yq"
 * @identifier _SafeStr_8919 = "_-W28"
 * @identifier _SafeStr_9066 = "_-x1v"
 * @identifier _SafeStr_9390 = "_-a2X"
 * @identifier _SafeStr_9641 = "_-p1v"
 * @identifier _SafeStr_9726 = "_-310"
 * @identifier _SafeStr_9832 = "_-g1m"
 * @identifier _SafeStr_9852 = "_-q2"
 * @identifier _SafeStr_9876 = "_-D24"
 * @identifier _SafeStr_10020 = "_-xP"
 * @identifier _SafeStr_10025 = "_-z1T"
 * @identifier _SafeStr_10052 = "_-F2B"
 */
