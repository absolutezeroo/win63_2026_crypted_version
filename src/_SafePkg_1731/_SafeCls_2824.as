package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_4298;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2824 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2824(param1:Function)
      {
         super(param1,_SafeCls_4298);
      }
      
      public function get badges() : _SafeCls_481
      {
         return (_SafeStr_4545 as _SafeCls_4298).badges;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2824 = "_-Y1"
 * @identifier _SafeCls_4298 = "_-Rn"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
