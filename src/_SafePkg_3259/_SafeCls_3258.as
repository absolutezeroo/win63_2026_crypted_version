package _SafePkg_3259
{
   import _SafePkg_3055._SafeCls_3983;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3258 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3258(param1:Function)
      {
         super(param1,_SafeCls_3983);
      }
      
      public function getParser() : _SafeCls_3983
      {
         return this._SafeStr_4545 as _SafeCls_3983;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3258 = "_-K2V"
 * @identifier _SafeCls_3983 = "_-8L"
 * @identifier _SafePkg_3055 = "_-G1W"
 * @identifier _SafePkg_3259 = "_-72q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
