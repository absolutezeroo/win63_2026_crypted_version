package _SafePkg_2329
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2328 implements IMessageParser
   {
      
      private var _SafeStr_8545:int;
      
      public function _SafeCls_2328()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8545 = int(param1.readString());
         return true;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function get balance() : int
      {
         return _SafeStr_8545;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2328 = "_-rb"
 * @identifier _SafePkg_2329 = "_-pY"
 * @identifier _SafeStr_8545 = "_-Sd"
 */
