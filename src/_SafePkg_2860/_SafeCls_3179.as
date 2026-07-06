package _SafePkg_2860
{
   import _SafePkg_2992._SafeCls_3213;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3179 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3179(param1:Function)
      {
         super(param1,_SafeCls_3213);
      }
      
      public function getParser() : _SafeCls_3213
      {
         return _SafeStr_4545 as _SafeCls_3213;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3179 = "_-e1M"
 * @identifier _SafeCls_3213 = "_-81r"
 * @identifier _SafePkg_2860 = "_-918"
 * @identifier _SafePkg_2992 = "_-pM"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
