package _SafePkg_1810
{
   import _SafePkg_2010._SafeCls_3576;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1809 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_3576;
      
      public function _SafeCls_1809()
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
         _SafeStr_4556 = new _SafeCls_3576(param1);
         return true;
      }
      
      public function get data() : _SafeCls_3576
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1809 = "_-yB"
 * @identifier _SafeCls_3576 = "_-z1m"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
