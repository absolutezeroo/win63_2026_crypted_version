package _SafePkg_2405
{
   import _SafePkg_2514._SafeCls_2620;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2404 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2404(param1:Function)
      {
         super(param1,_SafeCls_2620);
      }
      
      public function getParser() : _SafeCls_2620
      {
         return this._SafeStr_4545 as _SafeCls_2620;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2404 = "_-QQ"
 * @identifier _SafeCls_2620 = "_-f1R"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
