package _SafePkg_1764
{
   import _SafePkg_1755._SafeCls_3534;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1958 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1958(param1:Function)
      {
         super(param1,_SafeCls_3534);
      }
      
      public function getParser() : _SafeCls_3534
      {
         return _SafeStr_4545 as _SafeCls_3534;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1958 = "_-Z2a"
 * @identifier _SafeCls_3534 = "_-6n"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
