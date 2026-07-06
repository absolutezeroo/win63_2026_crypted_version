package _SafePkg_3177
{
   import _SafePkg_2640._SafeCls_3046;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3540 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3540(param1:Function)
      {
         super(param1,_SafeCls_3046);
      }
      
      public function getParser() : _SafeCls_3046
      {
         return this._SafeStr_4545 as _SafeCls_3046;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3046 = "_-a1X"
 * @identifier _SafeCls_3540 = "_-7Y"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_3177 = "_-EO"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
