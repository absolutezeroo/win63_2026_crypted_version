package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_2396;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2517 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2517(param1:Function)
      {
         super(param1,_SafeCls_2396);
      }
      
      public function getParser() : _SafeCls_2396
      {
         return this._SafeStr_4545 as _SafeCls_2396;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2396 = "_-L19"
 * @identifier _SafeCls_2517 = "_-dK"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
