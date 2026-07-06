package _SafePkg_2493
{
   import _SafePkg_4074._SafeCls_4429;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2492 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2492(param1:Function)
      {
         super(param1,_SafeCls_4429);
      }
      
      public function getParser() : _SafeCls_4429
      {
         return this._SafeStr_4545 as _SafeCls_4429;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2492 = "_-B2M"
 * @identifier _SafeCls_4429 = "_-j6"
 * @identifier _SafePkg_2493 = "_-H2B"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
