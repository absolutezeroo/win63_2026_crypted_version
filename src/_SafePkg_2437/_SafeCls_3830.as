package _SafePkg_2437
{
   import _SafePkg_2942._SafeCls_4325;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3830 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3830(param1:Function)
      {
         super(param1,_SafeCls_4325);
      }
      
      public function getParser() : _SafeCls_4325
      {
         return _SafeStr_4545 as _SafeCls_4325;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3830 = "_-tQ"
 * @identifier _SafeCls_4325 = "_-E1g"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
