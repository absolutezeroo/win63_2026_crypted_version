package _SafePkg_2973
{
   import _SafePkg_2953._SafeCls_3957;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3432 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3432(param1:Function)
      {
         super(param1,_SafeCls_3957);
      }
      
      public function getParser() : _SafeCls_3957
      {
         return _SafeStr_4545 as _SafeCls_3957;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3432 = "_-i7"
 * @identifier _SafeCls_3957 = "_-1L"
 * @identifier _SafePkg_2953 = "_-Yk"
 * @identifier _SafePkg_2973 = "_-C26"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
