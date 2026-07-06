package _SafePkg_4082
{
   import _SafePkg_1920._SafeCls_2626;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4081 implements IMessageParser
   {
      
      private var _SafeStr_8081:_SafeCls_2626;
      
      private var _SafeStr_8989:_SafeCls_4487;
      
      public function _SafeCls_4081()
      {
         super();
         _SafeStr_8989 = new _SafeCls_4487();
      }
      
      public function get habbicon() : _SafeCls_2626
      {
         return _SafeStr_8081;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8081 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8081 = _SafeStr_8989.parse(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_4081 = "_-Eo"
 * @identifier _SafeCls_4487 = "_-I25"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_8081 = "_-Mg"
 * @identifier _SafeStr_8989 = "_-S1h"
 */
