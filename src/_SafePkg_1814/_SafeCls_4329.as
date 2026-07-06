package _SafePkg_1814
{
   import _SafePkg_1845._SafeCls_2107;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4329 implements IMessageParser
   {
      
      private var _SafeStr_7559:_SafeCls_2107;
      
      public function _SafeCls_4329()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7559 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7559 = new _SafeCls_2107(param1);
         return true;
      }
      
      public function get searchResult() : _SafeCls_2107
      {
         return _SafeStr_7559;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2107 = "_-22j"
 * @identifier _SafeCls_4329 = "_-21n"
 * @identifier _SafePkg_1814 = "_-N2n"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_7559 = "_-R2z"
 */
