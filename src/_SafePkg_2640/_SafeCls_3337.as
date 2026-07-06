package _SafePkg_2640
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3337 implements IMessageParser
   {
      
      private var _SafeStr_7395:_SafeCls_3374;
      
      public function _SafeCls_3337()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7395 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7395 = new _SafeCls_3374(param1);
         return true;
      }
      
      public function get logs() : _SafeCls_3374
      {
         return _SafeStr_7395;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3337 = "_-hw"
 * @identifier _SafeCls_3374 = "_-c1v"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_7395 = "_-z1b"
 */
