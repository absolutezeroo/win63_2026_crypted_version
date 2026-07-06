package _SafePkg_2430
{
   import _SafePkg_2588._SafeCls_3353;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3800 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3800(param1:Function)
      {
         super(param1,_SafeCls_3353);
      }
      
      public function getParser() : _SafeCls_3353
      {
         return this._SafeStr_4545 as _SafeCls_3353;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3353 = "_-L1E"
 * @identifier _SafeCls_3800 = "_-q1W"
 * @identifier _SafePkg_2430 = "_-g1i"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
