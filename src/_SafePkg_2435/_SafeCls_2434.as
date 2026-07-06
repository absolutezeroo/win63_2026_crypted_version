package _SafePkg_2435
{
   import _SafePkg_3314._SafeCls_4063;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2434 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2434(param1:Function)
      {
         super(param1,_SafeCls_4063);
      }
      
      public function getParser() : _SafeCls_4063
      {
         return _SafeStr_4545 as _SafeCls_4063;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2434 = "_-H1w"
 * @identifier _SafeCls_4063 = "_-V1K"
 * @identifier _SafePkg_2435 = "_-z1Q"
 * @identifier _SafePkg_3314 = "_-y1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
