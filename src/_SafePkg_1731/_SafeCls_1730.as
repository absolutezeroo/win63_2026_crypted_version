package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_3499;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1730 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1730(param1:Function)
      {
         super(param1,_SafeCls_3499);
      }
      
      public function get data() : _SafeCls_1983
      {
         return _SafeCls_3499(_SafeStr_4545).data;
      }
      
      public function get guildId() : int
      {
         return _SafeCls_3499(_SafeStr_4545).guildId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1730 = "_-2C"
 * @identifier _SafeCls_1983 = "_-q1F"
 * @identifier _SafeCls_3499 = "_-g14"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
