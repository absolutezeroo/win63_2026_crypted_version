package _SafePkg_2389
{
   import _SafePkg_2899._SafeCls_4056;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2566 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2566(param1:Function)
      {
         super(param1,_SafeCls_4056);
      }
      
      public function getParser() : _SafeCls_4056
      {
         return this._SafeStr_4545 as _SafeCls_4056;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2566 = "_-aX"
 * @identifier _SafeCls_4056 = "_-d1W"
 * @identifier _SafePkg_2389 = "_-92d"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
