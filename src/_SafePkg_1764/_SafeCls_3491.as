package _SafePkg_1764
{
   import _SafePkg_1755._SafeCls_3059;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3491 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3491(param1:Function)
      {
         super(param1,_SafeCls_3059);
      }
      
      public function getParser() : _SafeCls_3059
      {
         return _SafeStr_4545 as _SafeCls_3059;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3059 = "_-8H"
 * @identifier _SafeCls_3491 = "_-i1f"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
