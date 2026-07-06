package _SafePkg_3660
{
   import _SafePkg_4148._SafeCls_4233;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3680 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3680(param1:Function)
      {
         super(param1,_SafeCls_4233);
      }
      
      public function getParser() : _SafeCls_4233
      {
         return _SafeStr_4545 as _SafeCls_4233;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3680 = "_-7X"
 * @identifier _SafeCls_4233 = "_-N1V"
 * @identifier _SafePkg_3660 = "_-71K"
 * @identifier _SafePkg_4148 = "_-am"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
