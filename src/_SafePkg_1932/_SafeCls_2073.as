package _SafePkg_1932
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2073 implements IMessageParser
   {
      
      private var _SafeStr_5699:int;
      
      public function _SafeCls_2073()
      {
         super();
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5699 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2073 = "_-O2T"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_5699 = "_-52C"
 */
