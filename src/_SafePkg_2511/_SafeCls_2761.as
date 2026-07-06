package _SafePkg_2511
{
   import _SafePkg_2401._SafeCls_2400;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2761 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2761(param1:Function)
      {
         super(param1,_SafeCls_2400);
      }
      
      public function getParser() : _SafeCls_2400
      {
         return _SafeStr_4545 as _SafeCls_2400;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2400 = "_-3e"
 * @identifier _SafeCls_2761 = "_-d1v"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafePkg_2511 = "_-31w"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
