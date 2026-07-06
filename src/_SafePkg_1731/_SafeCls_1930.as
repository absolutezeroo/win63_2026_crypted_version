package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2714;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1930 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1930(param1:Function)
      {
         super(param1,_SafeCls_2714);
      }
      
      public function getParser() : _SafeCls_2714
      {
         return _SafeCls_2714(_SafeStr_4545);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1930 = "_-012"
 * @identifier _SafeCls_2714 = "_-f1E"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
