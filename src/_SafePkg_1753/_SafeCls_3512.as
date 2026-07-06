package _SafePkg_1753
{
   import _SafePkg_1992._SafeCls_1991;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3512 implements _SafeCls_1991
   {
      
      private var _name:String;
      
      private var _SafeStr_9078:int;
      
      private var _SafeStr_10245:int;
      
      private var _SafeStr_8866:Boolean;
      
      private var _SafeStr_9404:String = "";
      
      private var _SafeStr_9932:String = "";
      
      public function _SafeCls_3512(param1:IMessageDataWrapper)
      {
         super();
         _name = param1.readString();
         _SafeStr_9078 = param1.readInteger();
         _SafeStr_10245 = param1.readInteger();
         _SafeStr_8866 = param1.readBoolean();
         if(param1.bytesAvailable)
         {
            _SafeStr_9404 = param1.readString();
         }
         if(param1.bytesAvailable)
         {
            _SafeStr_9932 = param1.readString();
         }
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get sanctionLengthInHours() : int
      {
         return _SafeStr_9078;
      }
      
      public function get avatarOnly() : Boolean
      {
         return _SafeStr_8866;
      }
      
      public function get tradeLockInfo() : String
      {
         return _SafeStr_9404;
      }
      
      public function get machineBanInfo() : String
      {
         return _SafeStr_9932;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1991 = "_-5n"
 * @identifier _SafeCls_3512 = "_-VD"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_8866 = "_-I2f"
 * @identifier _SafeStr_9078 = "_-413"
 * @identifier _SafeStr_9404 = "_-sx"
 * @identifier _SafeStr_9932 = "_-y1X"
 * @identifier _SafeStr_10245 = "_-R2Z"
 */
