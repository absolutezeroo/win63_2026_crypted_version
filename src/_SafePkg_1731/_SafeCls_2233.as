package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_2779;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2233 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2233(param1:Function)
      {
         super(param1,_SafeCls_2779);
      }
      
      public function get data() : _SafeCls_2096
      {
         return _SafeCls_2779(_SafeStr_4545).data;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2096 = "_-D20"
 * @identifier _SafeCls_2233 = "_-sz"
 * @identifier _SafeCls_2779 = "_-B1g"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
