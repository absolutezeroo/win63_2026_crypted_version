package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2884 implements IMessageParser
   {
      
      private var _SafeStr_4743:int;
      
      private var _SafeStr_7389:String;
      
      private var _SafeStr_8116:int;
      
      private var _SafeStr_7610:String;
      
      public function _SafeCls_2884()
      {
         super();
      }
      
      public function get target() : int
      {
         return _SafeStr_4743;
      }
      
      public function get reason() : String
      {
         return _SafeStr_7389;
      }
      
      public function get banExpirySeconds() : Number
      {
         return _SafeStr_8116;
      }
      
      public function get localizedReason() : String
      {
         return _SafeStr_7610;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4743 = -1;
         _SafeStr_7389 = "";
         _SafeStr_8116 = -1;
         _SafeStr_7610 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4743 = param1.readShort();
         _SafeStr_7389 = param1.readString();
         _SafeStr_8116 = param1.readInteger();
         _SafeStr_7610 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2884 = "_-i1z"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_7610 = "_-Ca"
 * @identifier _SafeStr_8116 = "_-S1S"
 */
