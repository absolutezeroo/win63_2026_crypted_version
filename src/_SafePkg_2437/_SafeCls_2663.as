package _SafePkg_2437
{
   import _SafePkg_2942._SafeCls_3704;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2663 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2663(param1:Function)
      {
         super(param1,_SafeCls_3704);
      }
      
      public function getParser() : _SafeCls_3704
      {
         return _SafeStr_4545 as _SafeCls_3704;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2663 = "_-j1D"
 * @identifier _SafeCls_3704 = "_-31I"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
