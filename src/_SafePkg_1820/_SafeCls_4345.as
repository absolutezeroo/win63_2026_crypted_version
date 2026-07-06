package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4345 implements IMessageParser
   {
      
      private var _SafeStr_9865:String;
      
      private var _SafeStr_9878:Boolean = false;
      
      public function _SafeCls_4345()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9865 = param1.readString();
         if(param1.bytesAvailable)
         {
            _SafeStr_9878 = param1.readBoolean();
         }
         return true;
      }
      
      public function get encryptedPublicKey() : String
      {
         return _SafeStr_9865;
      }
      
      public function get serverClientEncryption() : Boolean
      {
         return _SafeStr_9878;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4345 = "_-M2j"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_9865 = "_-11z"
 * @identifier _SafeStr_9878 = "_-W1R"
 */
