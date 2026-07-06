package _SafePkg_1735
{
   import _SafePkg_2524._SafeCls_3013;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1734 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1734(param1:Function)
      {
         super(param1,_SafeCls_3013);
      }
      
      public function getParser() : _SafeCls_3013
      {
         return _SafeStr_4545 as _SafeCls_3013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1734 = "_-K1i"
 * @identifier _SafeCls_3013 = "_-e1T"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
