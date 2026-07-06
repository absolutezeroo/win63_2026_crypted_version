package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2310 implements IMessageParser
   {
      
      public static const _SafeStr_10329:int = 2;
      
      private var _SafeStr_7389:int;
      
      public function _SafeCls_2310()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7389 = param1.readInteger();
         return true;
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2310 = "_-926"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_10329 = "_-uH"
 */
