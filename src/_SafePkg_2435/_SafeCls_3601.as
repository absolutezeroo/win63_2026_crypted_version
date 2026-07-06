package _SafePkg_2435
{
   import _SafePkg_3314._SafeCls_4322;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3601 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3601(param1:Function)
      {
         super(param1,_SafeCls_4322);
      }
      
      public function getParser() : _SafeCls_4322
      {
         return _SafeStr_4545 as _SafeCls_4322;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3601 = "_-h1K"
 * @identifier _SafeCls_4322 = "_-7L"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_3314 = "_-y1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
