package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_3787;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1904 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1904(param1:Function)
      {
         super(param1,_SafeCls_3787);
      }
      
      public function get data() : _SafeCls_2185
      {
         return _SafeCls_3787(_SafeStr_4545).data;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1904 = "_-wW"
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafeCls_3787 = "_-Xu"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
