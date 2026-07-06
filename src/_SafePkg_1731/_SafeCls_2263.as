package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_3406;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2263 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2263(param1:Function)
      {
         super(param1,_SafeCls_3406);
      }
      
      public function get data() : _SafeCls_2215
      {
         return _SafeCls_3406(_SafeStr_4545).data;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2215 = "_-Ms"
 * @identifier _SafeCls_2263 = "_-e1G"
 * @identifier _SafeCls_3406 = "_-s1v"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
