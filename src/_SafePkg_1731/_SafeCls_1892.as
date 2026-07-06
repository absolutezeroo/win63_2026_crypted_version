package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_1997;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1892 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1892(param1:Function)
      {
         super(param1,_SafeCls_1997);
      }
      
      public function get reason() : int
      {
         return _SafeCls_1997(_SafeStr_4545).reason;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1892 = "_-LP"
 * @identifier _SafeCls_1997 = "_-11G"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
