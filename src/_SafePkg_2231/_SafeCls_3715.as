package _SafePkg_2231
{
   import _SafePkg_1992._SafeCls_4395;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3715 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_4395;
      
      public function _SafeCls_3715()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_4395(param1);
         return true;
      }
      
      public function get data() : _SafeCls_4395
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3715 = "_-J2j"
 * @identifier _SafeCls_4395 = "_-H5"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
