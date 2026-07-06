package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_3518;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3151 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_3518;
      
      public function _SafeCls_3151()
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
         _SafeStr_4556 = new _SafeCls_3518().parse(param1);
         return true;
      }
      
      public function get data() : _SafeCls_3518
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3151 = "_-C1x"
 * @identifier _SafeCls_3518 = "_-Y1z"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
