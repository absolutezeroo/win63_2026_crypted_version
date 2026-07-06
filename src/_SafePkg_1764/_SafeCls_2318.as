package _SafePkg_1764
{
   import _SafePkg_1755._SafeCls_2237;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2318 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2318(param1:Function)
      {
         super(param1,_SafeCls_2237);
      }
      
      public function getParser() : _SafeCls_2237
      {
         return this._SafeStr_4545 as _SafeCls_2237;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2237 = "_-829"
 * @identifier _SafeCls_2318 = "_-X1l"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
