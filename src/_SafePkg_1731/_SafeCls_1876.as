package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2525;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1876 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1876(param1:Function)
      {
         super(param1,_SafeCls_2525);
      }
      
      public function get guilds() : Array
      {
         return _SafeCls_2525(_SafeStr_4545).guilds;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1876 = "_-x5"
 * @identifier _SafeCls_2525 = "_-F2V"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
