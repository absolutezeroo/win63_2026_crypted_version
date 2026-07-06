package _SafePkg_2546
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4291 implements IMessageParser
   {
      
      private var _SafeStr_8333:int;
      
      public function _SafeCls_4291()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8333 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8333 = param1.readInteger();
         return true;
      }
      
      public function get silverFee() : int
      {
         return _SafeStr_8333;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4291 = "_-n1B"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafeStr_8333 = "_-F1U"
 */
