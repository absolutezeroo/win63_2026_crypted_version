package _SafePkg_2393
{
   import _SafePkg_2554._SafeCls_3802;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2392 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2392(param1:Function)
      {
         super(param1,_SafeCls_3802);
      }
      
      public function getParser() : _SafeCls_3802
      {
         return _SafeStr_4545 as _SafeCls_3802;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2392 = "_-e2"
 * @identifier _SafeCls_3802 = "_-F29"
 * @identifier _SafePkg_2393 = "_-D2t"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
