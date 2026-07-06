package _SafePkg_2430
{
   import _SafePkg_2588._SafeCls_2587;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2429 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2429(param1:Function)
      {
         super(param1,_SafeCls_2587);
      }
      
      public function getParser() : _SafeCls_2587
      {
         return this._SafeStr_4545 as _SafeCls_2587;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2429 = "_-Dw"
 * @identifier _SafeCls_2587 = "_-5s"
 * @identifier _SafePkg_2430 = "_-g1i"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
