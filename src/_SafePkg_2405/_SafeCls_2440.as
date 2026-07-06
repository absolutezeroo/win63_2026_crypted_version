package _SafePkg_2405
{
   import _SafePkg_2514._SafeCls_4222;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2440 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2440(param1:Function)
      {
         super(param1,_SafeCls_4222);
      }
      
      public function getParser() : _SafeCls_4222
      {
         return this._SafeStr_4545 as _SafeCls_4222;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2440 = "_-D10"
 * @identifier _SafeCls_4222 = "_-S4"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
