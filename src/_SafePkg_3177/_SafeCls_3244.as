package _SafePkg_3177
{
   import _SafePkg_2640._SafeCls_3727;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3244 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3244(param1:Function)
      {
         super(param1,_SafeCls_3727);
      }
      
      public function getParser() : _SafeCls_3727
      {
         return this._SafeStr_4545 as _SafeCls_3727;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3244 = "_-or"
 * @identifier _SafeCls_3727 = "_-A28"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_3177 = "_-EO"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
