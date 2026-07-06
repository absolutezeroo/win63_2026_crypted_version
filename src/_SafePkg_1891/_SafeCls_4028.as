package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4028 implements IMessageParser
   {
      
      public static const _SafeStr_10884:int = 0;
      
      private var _SafeStr_5699:int;
      
      public function _SafeCls_4028()
      {
         super();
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
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4028 = "_-N2Q"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_10884 = "_-h14"
 */
