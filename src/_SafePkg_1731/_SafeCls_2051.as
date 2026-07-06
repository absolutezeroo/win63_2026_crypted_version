package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2310;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2051 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2051(param1:Function)
      {
         super(param1,_SafeCls_2310);
      }
      
      public function get reason() : int
      {
         return _SafeCls_2310(_SafeStr_4545).reason;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2051 = "_-V1F"
 * @identifier _SafeCls_2310 = "_-926"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
