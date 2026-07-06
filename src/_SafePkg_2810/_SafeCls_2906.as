package _SafePkg_2810
{
   import _SafePkg_2470._SafeCls_2469;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2906 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2906(param1:Function)
      {
         super(param1,_SafeCls_2469);
      }
      
      public function getParser() : _SafeCls_2469
      {
         return this._SafeStr_4545 as _SafeCls_2469;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2469 = "_-r1i"
 * @identifier _SafeCls_2906 = "_-s14"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafePkg_2810 = "_-4K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
