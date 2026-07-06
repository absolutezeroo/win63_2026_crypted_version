package _SafePkg_2435
{
   import _SafePkg_3314._SafeCls_3313;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2536 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2536(param1:Function)
      {
         super(param1,_SafeCls_3313);
      }
      
      public function getParser() : _SafeCls_3313
      {
         return _SafeStr_4545 as _SafeCls_3313;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2536 = "_-Ou"
 * @identifier _SafeCls_3313 = "_-mh"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_3314 = "_-y1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
