package _SafePkg_2810
{
   import _SafePkg_2470._SafeCls_2745;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3961 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3961(param1:Function)
      {
         super(param1,_SafeCls_2745);
      }
      
      public function getParser() : _SafeCls_2745
      {
         return _SafeCls_2745(this._SafeStr_4545);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2745 = "_-H4"
 * @identifier _SafeCls_3961 = "_-N2A"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafePkg_2810 = "_-4K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
