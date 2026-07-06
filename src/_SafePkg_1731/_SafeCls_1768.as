package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2837;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1768 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1768(param1:Function)
      {
         super(param1,_SafeCls_2837);
      }
      
      public function get reason() : int
      {
         return _SafeCls_2837(_SafeStr_4545).reason;
      }
      
      public function get guildId() : int
      {
         return _SafeCls_2837(_SafeStr_4545).guildId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1768 = "_-dS"
 * @identifier _SafeCls_2837 = "_-dG"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
