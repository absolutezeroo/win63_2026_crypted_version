package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1994 implements IMessageParser
   {
      
      private var _SafeStr_9358:String;
      
      private var _SafeStr_9116:Boolean;
      
      private var _SafeStr_9337:Boolean;
      
      public function _SafeCls_1994()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9358 = param1.readString();
         _SafeStr_9116 = param1.readBoolean();
         _SafeStr_9337 = param1.readBoolean();
         return true;
      }
      
      public function get email() : String
      {
         return _SafeStr_9358;
      }
      
      public function get isVerified() : Boolean
      {
         return _SafeStr_9116;
      }
      
      public function get allowChange() : Boolean
      {
         return _SafeStr_9337;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1994 = "_-o1M"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_9116 = "_-42C"
 * @identifier _SafeStr_9337 = "_-Q2a"
 * @identifier _SafeStr_9358 = "_-S15"
 */
