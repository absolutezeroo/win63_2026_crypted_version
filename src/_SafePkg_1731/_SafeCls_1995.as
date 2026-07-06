package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2001;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1995 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1995(param1:Function)
      {
         super(param1,_SafeCls_2001);
      }
      
      public function getParser() : _SafeCls_2001
      {
         return _SafeStr_4545 as _SafeCls_2001;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1995 = "_-X2P"
 * @identifier _SafeCls_2001 = "_-dc"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
