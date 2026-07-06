package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4434 implements IMessageParser
   {
      
      private var _SafeStr_10009:String;
      
      private var _SafeStr_10158:String;
      
      public function _SafeCls_4434()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_10009 = param1.readString();
         _SafeStr_10158 = param1.readString();
         return true;
      }
      
      public function get encryptedPrime() : String
      {
         return _SafeStr_10009;
      }
      
      public function get encryptedGenerator() : String
      {
         return _SafeStr_10158;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4434 = "_-no"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_10009 = "_-M8"
 * @identifier _SafeStr_10158 = "_-hf"
 */
