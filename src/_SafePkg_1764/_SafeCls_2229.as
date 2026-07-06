package _SafePkg_1764
{
   import _SafePkg_1755._SafeCls_2314;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2229 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2229(param1:Function)
      {
         super(param1,_SafeCls_2314);
      }
      
      public function getParser() : _SafeCls_2314
      {
         return this._SafeStr_4545 as _SafeCls_2314;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2229 = "_-Mu"
 * @identifier _SafeCls_2314 = "_-ni"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
