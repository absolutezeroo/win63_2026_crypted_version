package _SafePkg_3177
{
   import _SafePkg_2640._SafeCls_2639;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3176 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3176(param1:Function)
      {
         super(param1,_SafeCls_2639);
      }
      
      public function getParser() : _SafeCls_2639
      {
         return this._SafeStr_4545 as _SafeCls_2639;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2639 = "_-52f"
 * @identifier _SafeCls_3176 = "_-y16"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_3177 = "_-EO"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
