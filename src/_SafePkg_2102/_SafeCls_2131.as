package _SafePkg_2102
{
   import _SafePkg_2184._SafeCls_2309;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2131 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2131(param1:Function)
      {
         super(param1,_SafeCls_2309);
      }
      
      public function getParser() : _SafeCls_2309
      {
         return _SafeStr_4545 as _SafeCls_2309;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2131 = "_-A1W"
 * @identifier _SafeCls_2309 = "_-B1L"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
