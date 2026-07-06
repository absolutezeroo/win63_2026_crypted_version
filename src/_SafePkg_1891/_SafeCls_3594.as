package _SafePkg_1891
{
   import _SafePkg_1731._SafeCls_2053;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3594 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_2053;
      
      public function _SafeCls_3594()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_2053(param1);
         return true;
      }
      
      public function get data() : _SafeCls_2053
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2053 = "_-kJ"
 * @identifier _SafeCls_3594 = "_-72W"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
