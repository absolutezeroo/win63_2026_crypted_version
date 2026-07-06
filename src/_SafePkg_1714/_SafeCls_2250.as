package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_1923;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2250 implements IMessageParser
   {
      
      private var _SafeStr_7963:_SafeCls_1923;
      
      public function _SafeCls_2250()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7963 = new _SafeCls_1923(param1);
         return true;
      }
      
      public function get offerData() : _SafeCls_1923
      {
         return _SafeStr_7963;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1923 = "_-pQ"
 * @identifier _SafeCls_2250 = "_-J1F"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_7963 = "_-gH"
 */
