package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_4125;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3930 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3930(param1:Function)
      {
         super(param1,_SafeCls_4125);
      }
      
      public function get userId() : int
      {
         return (_SafeStr_4545 as _SafeCls_4125).userId;
      }
      
      public function get respectTotal() : int
      {
         return (_SafeStr_4545 as _SafeCls_4125).respectTotal;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3930 = "_-Z2s"
 * @identifier _SafeCls_4125 = "_-V2J"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
