package _SafePkg_2437
{
   import _SafePkg_2942._SafeCls_3942;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3767 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3767(param1:Function)
      {
         super(param1,_SafeCls_3942);
      }
      
      public function getParser() : _SafeCls_3942
      {
         return _SafeStr_4545 as _SafeCls_3942;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3767 = "_-xR"
 * @identifier _SafeCls_3942 = "_-112"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
