package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3131 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_2230;
      
      public function _SafeCls_3131()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_4556 != null)
         {
            _SafeStr_4556.dispose();
            _SafeStr_4556 = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_2230(param1);
         return true;
      }
      
      public function get data() : _SafeCls_2230
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2230 = "_-YN"
 * @identifier _SafeCls_3131 = "_-A1Q"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
