package _SafePkg_2640
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3046 implements IMessageParser
   {
      
      private var _SafeStr_8053:int;
      
      public function _SafeCls_3046()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8053 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8053 = param1.readInteger();
         return true;
      }
      
      public function get transactionFailureTypeId() : int
      {
         return _SafeStr_8053;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3046 = "_-a1X"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_8053 = "_-G1Y"
 */
