package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_3614;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3853 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3853(param1:Function)
      {
         super(param1,_SafeCls_3614);
      }
      
      public function getParser() : _SafeCls_3614
      {
         return this._SafeStr_4545 as _SafeCls_3614;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3614 = "_-4B"
 * @identifier _SafeCls_3853 = "_-ph"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
