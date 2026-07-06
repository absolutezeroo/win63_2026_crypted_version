package _SafePkg_1731
{
   import _SafePkg_1891._SafeCls_4394;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2607 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2607(param1:Function)
      {
         super(param1,_SafeCls_4394);
      }
      
      public function get result() : int
      {
         return (_SafeStr_4545 as _SafeCls_4394).result;
      }
      
      public function get userId() : int
      {
         return (_SafeStr_4545 as _SafeCls_4394).ignoredUserId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2607 = "_-41B"
 * @identifier _SafeCls_4394 = "_-ln"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
