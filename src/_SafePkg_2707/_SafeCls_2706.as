package _SafePkg_2707
{
   import _SafePkg_3317._SafeCls_3336;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2706 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2706(param1:Function)
      {
         super(param1,_SafeCls_3336);
      }
      
      public function getParser() : _SafeCls_3336
      {
         return _SafeStr_4545 as _SafeCls_3336;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2706 = "_-a1M"
 * @identifier _SafeCls_3336 = "_-32a"
 * @identifier _SafePkg_2707 = "_-wv"
 * @identifier _SafePkg_3317 = "_-N2E"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
