package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_1903;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1713 implements IMessageParser
   {
      
      private var _SafeStr_8122:_SafeCls_1903;
      
      public function _SafeCls_1713()
      {
         super();
      }
      
      public function get bundleDiscountRuleset() : _SafeCls_1903
      {
         return _SafeStr_8122;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8122 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8122 = new _SafeCls_1903(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1713 = "_-I1Z"
 * @identifier _SafeCls_1903 = "_-A16"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_8122 = "_-Y25"
 */
